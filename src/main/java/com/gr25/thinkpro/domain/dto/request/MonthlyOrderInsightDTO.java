package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class MonthlyOrderInsightDTO {
    private String label;
    private Long totalOrders;
    private Long totalRevenue;
    private Long averageOrderValue;
}
