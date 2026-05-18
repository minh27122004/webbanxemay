package com.gr25.thinkpro.service.impl;

import com.gr25.thinkpro.domain.dto.request.CategoryMarketShareDTO;
import com.gr25.thinkpro.domain.dto.request.DashboardSnapshotDTO;
import com.gr25.thinkpro.domain.dto.request.CustomerSegmentDTO;
import com.gr25.thinkpro.domain.dto.request.MonthlyOrderInsightDTO;
import com.gr25.thinkpro.domain.dto.request.OrderStatusInsightDTO;
import com.gr25.thinkpro.domain.dto.request.PaymentMethodInsightDTO;
import com.gr25.thinkpro.domain.dto.request.RevenueDTO;
import com.gr25.thinkpro.domain.dto.request.ProductDTO;
import com.gr25.thinkpro.repository.BillRepository;
import com.gr25.thinkpro.repository.CategoryRepository;
import com.gr25.thinkpro.repository.CustomerRepository;
import com.gr25.thinkpro.repository.ProductRepository;
import com.gr25.thinkpro.service.DashBoardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

@Service
public class DashBoardServiceImpl implements DashBoardService {
    private static final DateTimeFormatter MONTH_LABEL_FORMATTER = DateTimeFormatter.ofPattern("MM/yyyy");
    private static final DateTimeFormatter MONTH_KEY_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM");

    @Autowired
    private  BillRepository billRepository;

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Override
    public int getTotalProduct() {
        return productRepository.countProducts();
    }

    @Override
    public int getTotalBill() {
        return billRepository.countBills();
    }

    @Override
    public int getTotalCustomer() {
        return customerRepository.countCustomers();
    }

    @Override
    public Long getTotalRevenue() {
        Long totalRevenue = billRepository.getTotalRevenue();
        return totalRevenue == null ? 0L : totalRevenue;
    }

    @Override
    public List<RevenueDTO> getDailyRevenue(LocalDate startDate, LocalDate endDate) {
        List<Object[]> rawResults = billRepository.getDailyRevenue(startDate.toString(), endDate.toString());

        return rawResults.stream()
                .map(record -> new RevenueDTO(
                        record[0].toString(),
                        ((Number) record[1]).longValue() // Ensure correct casting to Long
                ))
                .collect(Collectors.toList());
    }

    @Override
    public List<RevenueDTO> getMonthlyRevenue(String year) {
        List<Object[]> results = billRepository.findMonthlyRevenue(year);
        return results.stream()
                .map(row -> new RevenueDTO((String) row[0], ((Number) row[1]).longValue()))
                .toList();
    }

    @Override
    public List<CategoryMarketShareDTO> getPieChartData() {
        List<Object[]> results = categoryRepository.getCategoryRevenueAndMarketShare();
        return results.stream()
                .map(row -> new CategoryMarketShareDTO(
                        (String) row[0],  // name
                        ((Number) row[1]).longValue(),  // category_revenue
                        ((Number) row[2]).doubleValue()   // market_share
                ))
                .collect(Collectors.toList());
    }

    @Override
    public List<ProductDTO> getProductsWithSales(String orderBy) {
        String sortDirection = "ASC".equalsIgnoreCase(orderBy) ? "ASC" : "DESC";
        List<Object[]> results = productRepository.findAllProductsWithSales(sortDirection);

        return results.stream()
                .map(row -> new ProductDTO(
                        ((Number) row[0]).longValue(),  // product_id
                        (String) row[1],                  // name
                        (String) row[2],                  // category_name
                        ((Number) row[3]).longValue(),  // price
                        ((Number) row[4]).intValue()      // total_sales
                ))
                .collect(Collectors.toList());
    }

    @Override
    public List<OrderStatusInsightDTO> getOrderStatusInsights() {
        return billRepository.findOrderStatusSummary().stream()
                .map(row -> new OrderStatusInsightDTO(
                        translateStatus(row[0] != null ? row[0].toString() : "UNSPECIFIED"),
                        ((Number) row[1]).longValue(),
                        ((Number) row[2]).longValue()
                ))
                .collect(Collectors.toList());
    }

    @Override
    public List<PaymentMethodInsightDTO> getPaymentMethodInsights() {
        return billRepository.findPaymentMethodSummary().stream()
                .map(row -> new PaymentMethodInsightDTO(
                        normalizePaymentMethod(row[0] != null ? row[0].toString() : "Không xác định"),
                        ((Number) row[1]).longValue(),
                        ((Number) row[2]).longValue()
                ))
                .collect(Collectors.toList());
    }

    @Override
    public List<CustomerSegmentDTO> getCustomerSegments(int months) {
        LocalDateTime startDate = getAnalysisStartDate(months);
        Map<String, Long> activeCustomersByMonth = toLongMap(billRepository.findMonthlyActiveCustomers(startDate));
        Map<String, Long> newCustomersByMonth = toLongMap(billRepository.findMonthlyFirstTimeCustomers(startDate));

        return getRecentMonths(months).stream()
                .map(month -> {
                    String monthKey = month.format(MONTH_KEY_FORMATTER);
                    long activeCustomers = activeCustomersByMonth.getOrDefault(monthKey, 0L);
                    long newCustomers = newCustomersByMonth.getOrDefault(monthKey, 0L);
                    long returningCustomers = Math.max(activeCustomers - newCustomers, 0L);
                    return new CustomerSegmentDTO(
                            month.format(MONTH_LABEL_FORMATTER),
                            newCustomers,
                            returningCustomers
                    );
                })
                .collect(Collectors.toList());
    }

    @Override
    public List<MonthlyOrderInsightDTO> getMonthlyOrderInsights(int months) {
        LocalDateTime startDate = getAnalysisStartDate(months);
        Map<String, Object[]> monthlySummary = new LinkedHashMap<>();

        billRepository.findMonthlyOrderSummary(startDate)
                .forEach(row -> monthlySummary.put(row[0].toString(), row));

        return getRecentMonths(months).stream()
                .map(month -> {
                    String monthKey = month.format(MONTH_KEY_FORMATTER);
                    Object[] row = monthlySummary.get(monthKey);
                    long totalOrders = row == null ? 0L : ((Number) row[1]).longValue();
                    long totalRevenue = row == null ? 0L : ((Number) row[2]).longValue();
                    long averageOrderValue = totalOrders == 0 ? 0L : Math.round((double) totalRevenue / totalOrders);

                    return new MonthlyOrderInsightDTO(
                            month.format(MONTH_LABEL_FORMATTER),
                            totalOrders,
                            totalRevenue,
                            averageOrderValue
                    );
                })
                .collect(Collectors.toList());
    }

    @Override
    public DashboardSnapshotDTO getDashboardSnapshot(int months) {
        long totalRevenue = getTotalRevenue();
        long totalBills = getTotalBill();
        long averageOrderValue = totalBills == 0 ? 0L : Math.round((double) totalRevenue / totalBills);

        List<OrderStatusInsightDTO> orderStatusInsights = getOrderStatusInsights();
        long totalOrders = orderStatusInsights.stream()
                .map(OrderStatusInsightDTO::getTotalOrders)
                .filter(Objects::nonNull)
                .mapToLong(Long::longValue)
                .sum();
        long completedOrders = findOrderCount(orderStatusInsights, "Hoàn tất");
        long cancelledOrders = findOrderCount(orderStatusInsights, "Đã hủy") + findOrderCount(orderStatusInsights, "Từ chối");
        long waitingOrders = findOrderCount(orderStatusInsights, "Chờ xác nhận");

        List<PaymentMethodInsightDTO> paymentMethodInsights = getPaymentMethodInsights();
        long paymentRevenue = paymentMethodInsights.stream()
                .map(PaymentMethodInsightDTO::getTotalRevenue)
                .filter(Objects::nonNull)
                .mapToLong(Long::longValue)
                .sum();
        PaymentMethodInsightDTO dominantPayment = paymentMethodInsights.stream()
                .max((left, right) -> Long.compare(safeLong(left.getTotalRevenue()), safeLong(right.getTotalRevenue())))
                .orElse(new PaymentMethodInsightDTO("Chưa có dữ liệu", 0L, 0L));

        List<CategoryMarketShareDTO> categoryInsights = getPieChartData();
        CategoryMarketShareDTO leadingCategory = categoryInsights.stream()
                .max((left, right) -> Long.compare(safeLong(left.getCategoryRevenue()), safeLong(right.getCategoryRevenue())))
                .orElse(new CategoryMarketShareDTO("Chưa có dữ liệu", 0L, 0.0));

        List<CustomerSegmentDTO> customerSegments = getCustomerSegments(months);
        CustomerSegmentDTO latestSegment = customerSegments.isEmpty()
                ? new CustomerSegmentDTO("", 0L, 0L)
                : customerSegments.get(customerSegments.size() - 1);
        long activeCustomers = safeLong(latestSegment.getNewCustomers()) + safeLong(latestSegment.getReturningCustomers());

        List<MonthlyOrderInsightDTO> monthlyOrderInsights = getMonthlyOrderInsights(months);
        MonthlyOrderInsightDTO latestMonth = monthlyOrderInsights.isEmpty()
                ? new MonthlyOrderInsightDTO("", 0L, 0L, 0L)
                : monthlyOrderInsights.get(monthlyOrderInsights.size() - 1);

        return new DashboardSnapshotDTO(
                averageOrderValue,
                completedOrders,
                calculateRate(completedOrders, totalOrders),
                cancelledOrders,
                calculateRate(cancelledOrders, totalOrders),
                waitingOrders,
                calculateRate(waitingOrders, totalOrders),
                leadingCategory.getName(),
                leadingCategory.getMarketShare(),
                safeLong(leadingCategory.getCategoryRevenue()),
                dominantPayment.getPaymentMethod(),
                calculateRate(safeLong(dominantPayment.getTotalRevenue()), paymentRevenue),
                safeLong(dominantPayment.getTotalRevenue()),
                calculateRate(safeLong(latestSegment.getReturningCustomers()), activeCustomers),
                latestMonth.getLabel(),
                safeLong(latestMonth.getTotalOrders()),
                safeLong(latestMonth.getTotalRevenue())
        );
    }

    private Map<String, Long> toLongMap(List<Object[]> rows) {
        return rows.stream()
                .collect(Collectors.toMap(
                        row -> row[0].toString(),
                        row -> ((Number) row[1]).longValue(),
                        (left, right) -> right,
                        LinkedHashMap::new
                ));
    }

    private long findOrderCount(List<OrderStatusInsightDTO> insights, String statusLabel) {
        return insights.stream()
                .filter(item -> statusLabel.equals(item.getStatus()))
                .map(OrderStatusInsightDTO::getTotalOrders)
                .filter(Objects::nonNull)
                .mapToLong(Long::longValue)
                .findFirst()
                .orElse(0L);
    }

    private long safeLong(Long value) {
        return value == null ? 0L : value;
    }

    private double calculateRate(long part, long total) {
        if (total <= 0) {
            return 0.0;
        }
        return (double) part * 100.0 / total;
    }

    private LocalDateTime getAnalysisStartDate(int months) {
        return YearMonth.now()
                .minusMonths(Math.max(months - 1, 0))
                .atDay(1)
                .atStartOfDay();
    }

    private List<YearMonth> getRecentMonths(int months) {
        YearMonth currentMonth = YearMonth.now();
        return IntStream.range(0, months)
                .mapToObj(index -> currentMonth.minusMonths(months - 1L - index))
                .toList();
    }

    private String translateStatus(String rawStatus) {
        return switch (rawStatus.toUpperCase(Locale.ROOT)) {
            case "PAYMENT_PENDING" -> "Chờ thanh toán";
            case "WAITING" -> "Chờ xác nhận";
            case "CONFIRMED" -> "Đã xác nhận";
            case "PENDING" -> "Đang xử lý";
            case "COMPLETED" -> "Hoàn tất";
            case "CANCELLED" -> "Đã hủy";
            case "REJECTED" -> "Từ chối";
            default -> "Không xác định";
        };
    }

    private String normalizePaymentMethod(String rawPaymentMethod) {
        String normalized = rawPaymentMethod.trim().toUpperCase(Locale.ROOT);
        return switch (normalized) {
            case "COD" -> "COD";
            case "MOMO" -> "MoMo";
            case "BANK" -> "Chuyển khoản";
            case "KHONG XAC DINH", "KHÔNG XÁC ĐỊNH" -> "Không xác định";
            default -> rawPaymentMethod;
        };
    }
}
