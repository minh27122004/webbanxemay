package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.dto.request.ProductAdminRowDTO;
import com.gr25.thinkpro.domain.dto.request.ProductAdminSummaryDTO;
import com.gr25.thinkpro.domain.dto.request.ProductCriteriaDto;
import com.gr25.thinkpro.domain.entity.Category;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.repository.ProductRepository;
import jakarta.persistence.criteria.Join;
import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.Predicate;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ProductService {

    private final ProductRepository productRepository;

    public Page<Product> findProduct(ProductCriteriaDto productCriteriaDto, Pageable pageable) {
        return productRepository.findAll((root, query, criteriaBuilder) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (productCriteriaDto.getName() != null && !productCriteriaDto.getName().trim().isEmpty()) {
                predicates.add(criteriaBuilder.like(root.get("name"), "%" + productCriteriaDto.getName() + "%"));
            }

            long min = 0;
            long max = 0;
            if (productCriteriaDto.getPrice() != null && !productCriteriaDto.getPrice().trim().isEmpty()) {
                switch (productCriteriaDto.getPrice()) {
                    case "duoi-30-trieu" -> {
                        min = 1;
                        max = 30000000;
                    }
                    case "30-50-trieu" -> {
                        min = 30000000;
                        max = 50000000;
                    }
                    case "50-80-trieu" -> {
                        min = 50000000;
                        max = 80000000;
                    }
                    case "tren-80-trieu" -> {
                        min = 80000000;
                        max = 300000000;
                    }
                    default -> {
                    }
                }
                predicates.add(criteriaBuilder.between(root.get("finalPrice"), min, max));
            }

            if (productCriteriaDto.getCategory() != null && !productCriteriaDto.getCategory().trim().isEmpty()) {
                Join<Object, Object> joinCategory = root.join("category", JoinType.INNER);
                predicates.add(criteriaBuilder.equal(joinCategory.get("name"), productCriteriaDto.getCategory()));
            }

            if (productCriteriaDto.getStock() != null && !productCriteriaDto.getStock().trim().isEmpty()) {
                switch (productCriteriaDto.getStock()) {
                    case "in-stock" -> predicates.add(criteriaBuilder.greaterThan(root.get("quantity"), 0));
                    case "out-of-stock" -> predicates.add(criteriaBuilder.lessThanOrEqualTo(root.get("quantity"), 0));
                    default -> {
                    }
                }
            }

            predicates.add(criteriaBuilder.equal(root.get("isDeleted"), Boolean.FALSE));
            return criteriaBuilder.and(predicates.toArray(new Predicate[0]));
        }, pageable);
    }

    public Page<Product> searchAdminProducts(String keyword, Pageable pageable) {
        return productRepository.findAll((root, query, criteriaBuilder) -> {
            List<Predicate> predicates = new ArrayList<>();
            predicates.add(criteriaBuilder.equal(root.get("isDeleted"), Boolean.FALSE));

            if (keyword != null && !keyword.trim().isEmpty()) {
                String keywordPattern = "%" + keyword.trim().toLowerCase() + "%";
                Join<Product, Category> categoryJoin = root.join("category", JoinType.LEFT);
                List<Predicate> searchPredicates = new ArrayList<>();
                searchPredicates.add(criteriaBuilder.like(criteriaBuilder.lower(root.get("name")), keywordPattern));
                searchPredicates.add(criteriaBuilder.like(criteriaBuilder.lower(categoryJoin.get("name")), keywordPattern));

                try {
                    long productId = Long.parseLong(keyword.trim());
                    searchPredicates.add(criteriaBuilder.equal(root.get("productId"), productId));
                } catch (NumberFormatException ignored) {
                }

                predicates.add(criteriaBuilder.or(searchPredicates.toArray(new Predicate[0])));
            }

            query.distinct(true);
            return criteriaBuilder.and(predicates.toArray(new Predicate[0]));
        }, pageable);
    }

    public Page<ProductAdminRowDTO> searchAdminProductRows(String keyword,
                                                           Long categoryId,
                                                           String stockStatus,
                                                           String saleStatus,
                                                           Pageable pageable) {
        return productRepository.searchAdminProductRows(keyword, categoryId, stockStatus, saleStatus, pageable)
                .map(this::toProductAdminRowDto);
    }

    public ProductAdminSummaryDTO getAdminProductSummary() {
        return new ProductAdminSummaryDTO(
                safeLong(productRepository.countActiveProducts()),
                safeLong(productRepository.countDiscountedProducts()),
                safeLong(productRepository.countLowStockProductRows()),
                safeLong(productRepository.countOutOfStockProductRows()),
                safeLong(productRepository.countTrackedProductRows())
        );
    }

    public Product findProductById(Long id) {
        return productRepository.findByProductId(id).orElse(null);
    }

    public List<Product> getProducts() {
        return productRepository.findAllActive();
    }

    public List<Product> getVisibleProductsSortedByPrice() {
        return productRepository.findAllActive().stream()
                .sorted(Comparator.comparingLong(this::resolveEffectivePrice))
                .toList();
    }

    public long resolveEffectivePrice(Product product) {
        return product.getFinalPrice() > 0 ? product.getFinalPrice() : product.getPrice();
    }

    public long calculateFinalPrice(long price, double discountPercent) {
        double normalizedDiscount = Math.max(0, Math.min(discountPercent, 100));
        return Math.round(price * (100 - normalizedDiscount) / 100.0);
    }

    public void applyFinalPrice(Product product) {
        product.setFinalPrice(calculateFinalPrice(product.getPrice(), product.getDiscount()));
    }

    public Product getProductById(long id) {
        return productRepository.findProductByProductId(id);
    }

    public void rqProduct(Product product, RedirectAttributes redirectAttributes) {
        if (product.getName() == null || product.getName().isBlank()) {
            redirectAttributes.addFlashAttribute("errorName", "Tên không được để trống");
        }
        if (product.getQuantity() < 0) {
            redirectAttributes.addFlashAttribute("errorQuantity", "Số lượng sản phẩm không được âm");
        }
        if (product.getPrice() <= 0) {
            redirectAttributes.addFlashAttribute("errorPrice", "Giá sản phẩm phải lớn hơn 0");
        }
        if (product.getDiscount() < 0 || product.getDiscount() > 100) {
            redirectAttributes.addFlashAttribute("errorDiscount", "Giảm giá phải nằm trong khoảng 0-100%");
        }
    }

    public boolean existsProductByName(String name) {
        return productRepository.existsByName(name);
    }

    public Product saveProduct(Product product) {
        return productRepository.save(product);
    }

    public void deleteProduct(long id) {
        productRepository.deleteProduct(id);
    }

    @Transactional
    public void bulkHideProducts(Collection<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            return;
        }
        productRepository.softDeleteProducts(ids);
    }

    public Optional<Product> fetchProductById(long id) {
        return productRepository.findById(id);
    }

    @Transactional
    public void updateProduct(Product product) {
        Product existingProduct = productRepository.findById(product.getProductId())
                .orElseThrow(() -> new RuntimeException("Product not found"));

        existingProduct.setName(product.getName());
        existingProduct.setQuantity(product.getQuantity());
        existingProduct.setDescription(product.getDescription());
        existingProduct.setPrice(product.getPrice());
        existingProduct.setDiscount(product.getDiscount());
        applyFinalPrice(existingProduct);

        productRepository.save(existingProduct);
    }

    private ProductAdminRowDTO toProductAdminRowDto(Object[] row) {
        long availableQty = safeLong(row[7]);
        long onHandQty = safeLong(row[8]);
        long reservedQty = safeLong(row[9]);
        long lowStockThreshold = safeLong(row[10]);
        boolean inventoryBacked = safeBoolean(row[11]);
        double discount = safeDouble(row[5]);
        String stockStatus = resolveAdminStockStatus(availableQty, lowStockThreshold);
        return new ProductAdminRowDTO(
                safeLong(row[0]),
                safeString(row[1]),
                safeString(row[2]),
                safeString(row[3]),
                safeLong(row[4]),
                discount,
                safeLong(row[6]),
                availableQty,
                onHandQty,
                reservedQty,
                lowStockThreshold,
                inventoryBacked,
                safeString(row[12]),
                safeLong(row[13]),
                safeLocalDateTime(row[14]),
                safeLocalDateTime(row[15]),
                safeBoolean(row[16]),
                stockStatus,
                toStockStatusLabel(stockStatus),
                toStockStatusClass(stockStatus),
                discount > 0 ? "Đang giảm" : "Giá gốc",
                discount > 0 ? "status-info" : "status-success"
        );
    }

    private String resolveAdminStockStatus(long availableQty, long lowStockThreshold) {
        if (availableQty <= 0) {
            return "OUT";
        }
        if (availableQty <= lowStockThreshold) {
            return "LOW";
        }
        return "IN_STOCK";
    }

    private String toStockStatusLabel(String stockStatus) {
        return switch (stockStatus) {
            case "OUT" -> "Hết hàng";
            case "LOW" -> "Sắp hết";
            default -> "Đang bán";
        };
    }

    private String toStockStatusClass(String stockStatus) {
        return switch (stockStatus) {
            case "OUT" -> "status-dark";
            case "LOW" -> "status-warning";
            default -> "status-success";
        };
    }

    private long safeLong(Object value) {
        return value == null ? 0L : ((Number) value).longValue();
    }

    private double safeDouble(Object value) {
        return value == null ? 0D : ((Number) value).doubleValue();
    }

    private String safeString(Object value) {
        return value == null ? "" : value.toString();
    }

    private boolean safeBoolean(Object value) {
        if (value instanceof Boolean booleanValue) {
            return booleanValue;
        }
        if (value instanceof Number numberValue) {
            return numberValue.intValue() != 0;
        }
        return value != null && Boolean.parseBoolean(value.toString());
    }

    private LocalDateTime safeLocalDateTime(Object value) {
        if (value instanceof LocalDateTime localDateTime) {
            return localDateTime;
        }
        if (value instanceof Timestamp timestamp) {
            return timestamp.toLocalDateTime();
        }
        return null;
    }
}
