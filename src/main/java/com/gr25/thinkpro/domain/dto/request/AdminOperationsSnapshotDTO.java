package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class AdminOperationsSnapshotDTO {
    private Long todayRevenue;
    private Long weekRevenue;
    private Long monthRevenue;
    private Long waitingConfirmationOrders;
    private Long waitingShippingOrders;
    private Long shippingFailedOrders;
    private Long returnRequests;
    private Long lowStockProducts;
    private Long outOfStockProducts;
    private Long negativeStockProducts;
    private Long newCustomersThisMonth;
    private Long returningCustomersThisMonth;
    private Long paymentErrorCount;
    private Long openAlerts;
}
