package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class InventorySummaryDTO {
    private Long trackedItems;
    private Long availableUnits;
    private Long reservedUnits;
    private Long lowStockItems;
    private Long outOfStockItems;
    private Long negativeStockItems;
    private Long reorderNeededItems;
    private Long onHandUnits;
}
