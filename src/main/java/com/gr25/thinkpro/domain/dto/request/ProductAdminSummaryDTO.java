package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class ProductAdminSummaryDTO {
    private Long activeProducts;
    private Long discountedProducts;
    private Long lowStockProducts;
    private Long outOfStockProducts;
    private Long trackedProducts;
}
