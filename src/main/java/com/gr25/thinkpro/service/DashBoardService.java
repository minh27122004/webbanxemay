package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.dto.request.CategoryMarketShareDTO;
import com.gr25.thinkpro.domain.dto.request.DashboardSnapshotDTO;
import com.gr25.thinkpro.domain.dto.request.CustomerSegmentDTO;
import com.gr25.thinkpro.domain.dto.request.MonthlyOrderInsightDTO;
import com.gr25.thinkpro.domain.dto.request.OrderStatusInsightDTO;
import com.gr25.thinkpro.domain.dto.request.PaymentMethodInsightDTO;
import com.gr25.thinkpro.domain.dto.request.RevenueDTO;
import com.gr25.thinkpro.domain.dto.request.ProductDTO;

import java.time.LocalDate;
import java.util.List;

public interface DashBoardService {
    int getTotalProduct();
    int getTotalBill();
    int getTotalCustomer();
    Long getTotalRevenue();

    List<RevenueDTO> getDailyRevenue(LocalDate startDate, LocalDate endDate);
    List<RevenueDTO> getMonthlyRevenue(String year);
    List<CategoryMarketShareDTO> getPieChartData();
    List<ProductDTO> getProductsWithSales(String orderBy);
    List<OrderStatusInsightDTO> getOrderStatusInsights();
    List<PaymentMethodInsightDTO> getPaymentMethodInsights();
    List<CustomerSegmentDTO> getCustomerSegments(int months);
    List<MonthlyOrderInsightDTO> getMonthlyOrderInsights(int months);
    DashboardSnapshotDTO getDashboardSnapshot(int months);

}
