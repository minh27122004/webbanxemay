package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class InventoryStockRowDTO {
    private Long inventoryStockId;
    private Long warehouseId;
    private String warehouseCode;
    private String warehouseName;
    private Long productId;
    private String sku;
    private String productName;
    private String categoryName;
    private String thumbnailUrl;
    private Long onHandQty;
    private Long reservedQty;
    private Long availableQty;
    private Long lowStockThreshold;
    private Long reorderPoint;
    private boolean allowBackorder;
    private String stockStatus;
    private String stockStatusLabel;
    private String stockStatusClass;
}
