package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class ProductAdminRowDTO {
    private Long productId;
    private String sku;
    private String name;
    private String categoryName;
    private Long price;
    private Double discount;
    private Long finalPrice;
    private Long quantity;
    private Long onHandQty;
    private Long reservedQty;
    private Long lowStockThreshold;
    private boolean inventoryBacked;
    private String thumbnailUrl;
    private Long totalSales;
    private LocalDateTime createdDate;
    private LocalDateTime lastModifiedDate;
    private boolean trackInventory;
    private String stockStatus;
    private String stockStatusLabel;
    private String stockStatusClass;
    private String saleStatusLabel;
    private String saleStatusClass;
}
