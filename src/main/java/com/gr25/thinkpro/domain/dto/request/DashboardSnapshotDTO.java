package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class DashboardSnapshotDTO {
    private Long averageOrderValue;
    private Long completedOrders;
    private double completionRate;
    private Long cancelledOrders;
    private double cancellationRate;
    private Long waitingOrders;
    private double waitingRate;
    private String leadingCategory;
    private double leadingCategoryShare;
    private Long leadingCategoryRevenue;
    private String leadingPaymentMethod;
    private double leadingPaymentShare;
    private Long leadingPaymentRevenue;
    private double returningCustomerRate;
    private String latestMonthLabel;
    private Long latestMonthOrders;
    private Long latestMonthRevenue;
}
