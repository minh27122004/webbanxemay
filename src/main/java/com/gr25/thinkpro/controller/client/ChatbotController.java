package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.domain.entity.Category;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.service.CategoryService;
import com.gr25.thinkpro.service.GroqChatService;
import com.gr25.thinkpro.service.ProductService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.text.NumberFormat;
import java.text.Normalizer;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/chatbot")
@RequiredArgsConstructor
public class ChatbotController {
    private static final Pattern MILLION_PRICE_PATTERN = Pattern.compile("(\\d+)\\s*(trieu|tr|m)\\b");
    private static final NumberFormat VND_FORMATTER = NumberFormat.getCurrencyInstance(Locale.forLanguageTag("vi-VN"));
    private static final String EMPTY_MESSAGE_ANSWER = "Vui lòng nhập nhu cầu, khoảng giá hoặc tên sản phẩm để nhận gợi ý nhanh.";
    private static final String DEFAULT_FALLBACK_ANSWER = "Nhu cầu chưa đủ rõ. Vui lòng nhập tên sản phẩm, danh mục hoặc ngân sách, ví dụ: dưới 15 triệu.";

    private final ProductService productService;
    private final CategoryService categoryService;
    private final GroqChatService groqChatService;

    @GetMapping("/query")
    public ResponseEntity<Map<String, String>> query(
            @RequestParam(name = "message", defaultValue = "") String message,
            @RequestParam(name = "provider", defaultValue = "auto") String provider) {
        return ResponseEntity.ok(Map.of("answer", answer(message, provider)));
    }

    private String answer(String message, String provider) {
        String normalizedMessage = normalize(message);
        if (normalizedMessage.isBlank()) {
            return EMPTY_MESSAGE_ANSWER;
        }

        List<Product> products = productService.getProducts();
        List<Category> categories = categoryService.findAll();
        String providerMode = normalizeProvider(provider);

        if ("groq".equals(providerMode)) {
            return groqChatService.answer(message, products, categories)
                    .orElseGet(() -> Optional.ofNullable(localAnswer(normalizedMessage, products, categories))
                            .orElse(DEFAULT_FALLBACK_ANSWER));
        }

        String localAnswer = localAnswer(normalizedMessage, products, categories);
        if (localAnswer != null) {
            return localAnswer;
        }

        if ("auto".equals(providerMode)) {
            return groqChatService.answer(message, products, categories)
                    .orElse(DEFAULT_FALLBACK_ANSWER);
        }

        return DEFAULT_FALLBACK_ANSWER;
    }

    private String localAnswer(String normalizedMessage, List<Product> products, List<Category> categories) {
        if (containsAny(normalizedMessage, "xin chao", "hello", "hi", "chao ban")) {
            return "Tôi có thể gợi ý mẫu xe theo nhu cầu di chuyển, ngân sách hoặc tên xe bạn đang quan tâm.";
        }

        if (containsAny(normalizedMessage, "bao hanh", "warranty")) {
            return "Sản phẩm có thông tin bảo hành rõ ràng. Nên kiểm tra thời hạn bảo hành trên trang chi tiết sản phẩm hoặc liên hệ shop trước khi đặt hàng.";
        }

        if (containsAny(normalizedMessage, "giao", "lap", "van chuyen", "ship", "nhan hang")) {
            return "Shop sẽ xác nhận phí vận chuyển và thời gian giao hàng trước khi chốt đơn. Khu vực nhận hàng giúp cửa hàng báo lịch chính xác hơn.";
        }

        Optional<Product> matchedProduct = products.stream()
                .filter(product -> containsProductName(normalizedMessage, product))
                .min(Comparator.comparingLong(Product::getFinalPrice));
        if (matchedProduct.isPresent()) {
            return describeProduct(matchedProduct.get());
        }

        Optional<Category> matchedCategory = categories.stream()
                .filter(category -> normalize(category.getName()).contains(normalizedMessage)
                        || normalizedMessage.contains(normalize(category.getName())))
                .findFirst();
        if (matchedCategory.isPresent()) {
            return suggestProducts(filterProductsByCategory(products, matchedCategory.get().getName()),
                    "Một vài sản phẩm trong danh mục " + matchedCategory.get().getName() + ": ");
        }

        Optional<Long> budget = extractMillionBudget(normalizedMessage);
        if (budget.isPresent() || containsAny(normalizedMessage, "gia", "ngan sach", "re", "duoi", "tren")) {
            return answerBudgetQuestion(normalizedMessage, products, budget);
        }

        if (containsAny(normalizedMessage, "danh muc", "loai", "category")) {
            return "Danh mục hiện có: " + categories.stream()
                    .map(Category::getName)
                    .collect(Collectors.joining(", ")) + ".";
        }

        return null;
    }

    private String normalizeProvider(String provider) {
        String normalizedProvider = normalize(provider);
        if ("groq".equals(normalizedProvider)) {
            return "groq";
        }
        if ("local".equals(normalizedProvider)) {
            return "local";
        }
        return "auto";
    }

    private boolean containsProductName(String normalizedMessage, Product product) {
        String productName = normalize(product.getName());
        if (productName.isBlank()) {
            return false;
        }
        return productName.contains(normalizedMessage) || normalizedMessage.contains(productName)
                || List.of(productName.split("\\s+")).stream()
                .filter(this::isProductKeyword)
                .anyMatch(normalizedMessage::contains);
    }

    private boolean isProductKeyword(String keyword) {
        return keyword.length() >= 2 && !keyword.matches("\\d+");
    }

    private List<Product> filterProductsByCategory(List<Product> products, String categoryName) {
        String normalizedCategoryName = normalize(categoryName);
        return products.stream()
                .filter(product -> product.getCategory() != null
                        && normalize(product.getCategory().getName()).equals(normalizedCategoryName))
                .sorted(Comparator.comparingLong(Product::getFinalPrice))
                .limit(3)
                .toList();
    }

    private String answerBudgetQuestion(String normalizedMessage, List<Product> products, Optional<Long> budget) {
        List<Product> suggestions = products.stream()
                .sorted(Comparator.comparingLong(Product::getFinalPrice))
                .filter(product -> matchesBudget(normalizedMessage, budget, product))
                .limit(3)
                .toList();

        if (!suggestions.isEmpty()) {
            return suggestProducts(suggestions, "Gợi ý phù hợp ngân sách: ");
        }

        return "Các khoảng giá thường dùng để lọc nhanh: dưới 10 triệu, 10 - 15 triệu, 15 - 20 triệu hoặc trên 20 triệu.";
    }

    private boolean matchesBudget(String normalizedMessage, Optional<Long> budget, Product product) {
        if (budget.isEmpty()) {
            return true;
        }

        long finalPrice = product.getFinalPrice();
        long budgetValue = budget.get();
        if (containsAny(normalizedMessage, "tren", "hon")) {
            return finalPrice >= budgetValue;
        }
        return finalPrice <= budgetValue;
    }

    private Optional<Long> extractMillionBudget(String normalizedMessage) {
        Matcher matcher = MILLION_PRICE_PATTERN.matcher(normalizedMessage);
        if (!matcher.find()) {
            return Optional.empty();
        }
        return Optional.of(Long.parseLong(matcher.group(1)) * 1_000_000L);
    }

    private String describeProduct(Product product) {
        return product.getName() + " hiện có giá " + formatPrice(product.getFinalPrice())
                + ", giá gốc " + formatPrice(product.getPrice())
                + ". Trang chi tiết sản phẩm có thêm mô tả và đánh giá.";
    }

    private String suggestProducts(List<Product> products, String prefix) {
        if (products.isEmpty()) {
            return "Chưa tìm thấy sản phẩm phù hợp. Nên đổi danh mục hoặc khoảng giá khác.";
        }

        return prefix + products.stream()
                .map(product -> product.getName() + " (" + formatPrice(product.getFinalPrice()) + ")")
                .collect(Collectors.joining("; ")) + ".";
    }

    private String formatPrice(long price) {
        return VND_FORMATTER.format(price);
    }

    private boolean containsAny(String value, String... keywords) {
        for (String keyword : keywords) {
            if (!keyword.isBlank() && value.contains(keyword)) {
                return true;
            }
        }
        return false;
    }

    private String normalize(String value) {
        if (value == null) {
            return "";
        }

        String normalized = Normalizer.normalize(value, Normalizer.Form.NFD)
                .replaceAll("\\p{InCombiningDiacriticalMarks}+", "")
                .toLowerCase(Locale.ROOT)
                .replace('đ', 'd');
        return normalized.replaceAll("[^a-z0-9\\s]", " ")
                .replaceAll("\\s+", " ")
                .trim();
    }
}
