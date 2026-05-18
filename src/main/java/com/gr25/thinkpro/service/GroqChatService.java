package com.gr25.thinkpro.service;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.gr25.thinkpro.config.GroqChatProperties;
import com.gr25.thinkpro.domain.entity.Category;
import com.gr25.thinkpro.domain.entity.Product;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.text.NumberFormat;
import java.time.Duration;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@Slf4j
@RequiredArgsConstructor
public class GroqChatService {
    private static final NumberFormat VND_FORMATTER = NumberFormat.getCurrencyInstance(Locale.forLanguageTag("vi-VN"));

    private final ObjectMapper objectMapper;
    private final GroqChatProperties properties;
    private final HttpClient httpClient = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(10))
            .build();

    public Optional<String> answer(String userMessage, List<Product> products, List<Category> categories) {
        if (!properties.isEnabled() || !StringUtils.hasText(properties.getApiKey())) {
            return Optional.empty();
        }

        GroqChatRequest payload = new GroqChatRequest(
                properties.getModel(),
                List.of(
                        new GroqMessage("system", buildSystemPrompt(products, categories)),
                        new GroqMessage("user", userMessage)
                ),
                properties.getTemperature());

        try {
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(normalizeBaseUrl(properties.getBaseUrl()) + "/chat/completions"))
                    .timeout(Duration.ofSeconds(properties.getTimeoutSeconds()))
                    .header("Content-Type", "application/json")
                    .header("Authorization", "Bearer " + properties.getApiKey())
                    .POST(HttpRequest.BodyPublishers.ofString(objectMapper.writeValueAsString(payload), StandardCharsets.UTF_8))
                    .build();

            HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            if (response.statusCode() < 200 || response.statusCode() >= 300) {
                log.warn("Groq request failed with status {}", response.statusCode());
                return Optional.empty();
            }

            GroqChatResponse groqResponse = objectMapper.readValue(response.body(), GroqChatResponse.class);
            return groqResponse.firstContent();
        } catch (IOException | InterruptedException ex) {
            if (ex instanceof InterruptedException) {
                Thread.currentThread().interrupt();
            }
            log.warn("Groq request failed: {}", ex.getMessage());
            return Optional.empty();
        }
    }

    private String buildSystemPrompt(List<Product> products, List<Category> categories) {
        String categoryContext = categories.stream()
                .map(Category::getName)
                .filter(StringUtils::hasText)
                .distinct()
                .sorted()
                .collect(Collectors.joining(", "));

        String productContext = products.stream()
                .filter(product -> StringUtils.hasText(product.getName()))
                .sorted((left, right) -> Long.compare(left.getFinalPrice(), right.getFinalPrice()))
                .limit(properties.getMaxProductsInPrompt())
                .map(this::summarizeProduct)
                .collect(Collectors.joining("\n"));

        return """
                Bạn là trợ lý tư vấn bán xe máy cho showroom.
                Luôn trả lời bằng tiếng Việt, ngắn gọn, rõ ràng và hữu ích.
                Ưu tiên dùng dữ liệu catalog được cung cấp bên dưới khi tư vấn sản phẩm.
                Không bịa ra tồn kho, chính sách bảo hành, phí giao hàng hoặc thông số kỹ thuật nếu ngữ cảnh không có.
                Nếu thiếu dữ liệu, hãy nói rõ giới hạn và hướng người dùng xem trang chi tiết sản phẩm hoặc lọc theo danh mục/ngân sách.
                Nếu người dùng hỏi ngoài phạm vi mua sắm, vẫn trả lời ngắn gọn và lịch sự.

                Danh mục hiện có: %s

                Một số sản phẩm tiêu biểu:
                %s
                """.formatted(
                StringUtils.hasText(categoryContext) ? categoryContext : "Chưa có danh mục khả dụng",
                StringUtils.hasText(productContext) ? productContext : "- Chưa có dữ liệu sản phẩm"
        );
    }

    private String summarizeProduct(Product product) {
        String categoryName = product.getCategory() != null && StringUtils.hasText(product.getCategory().getName())
                ? product.getCategory().getName()
                : "Chưa phân loại";

        String description = sanitizeText(product.getDescription());
        if (description.length() > 160) {
            description = description.substring(0, 157) + "...";
        }

        return "- %s | danh mục: %s | giá: %s | mô tả: %s".formatted(
                product.getName(),
                categoryName,
                VND_FORMATTER.format(product.getFinalPrice()),
                description
        );
    }

    private String sanitizeText(String value) {
        if (!StringUtils.hasText(value)) {
            return "Chưa có mô tả.";
        }
        return value.replaceAll("\\s+", " ").trim();
    }

    private String normalizeBaseUrl(String baseUrl) {
        return baseUrl.endsWith("/") ? baseUrl.substring(0, baseUrl.length() - 1) : baseUrl;
    }

    private record GroqChatRequest(String model, List<GroqMessage> messages, double temperature) {
    }

    private record GroqMessage(String role, String content) {
    }

    @JsonIgnoreProperties(ignoreUnknown = true)
    private record GroqChatResponse(List<GroqChoice> choices) {
        private Optional<String> firstContent() {
            if (choices == null || choices.isEmpty()) {
                return Optional.empty();
            }

            GroqChoice firstChoice = choices.get(0);
            if (firstChoice == null || firstChoice.message() == null || !StringUtils.hasText(firstChoice.message().content())) {
                return Optional.empty();
            }

            return Optional.of(firstChoice.message().content().trim());
        }
    }

    @JsonIgnoreProperties(ignoreUnknown = true)
    private record GroqChoice(GroqMessageResponse message) {
    }

    @JsonIgnoreProperties(ignoreUnknown = true)
    private record GroqMessageResponse(String content) {
    }
}
