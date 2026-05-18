package com.gr25.thinkpro.controller.Admin;


import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.gr25.thinkpro.domain.dto.request.DashboardSnapshotDTO;
import com.gr25.thinkpro.domain.dto.request.RevenueDTO;
import com.gr25.thinkpro.domain.dto.request.ProductDTO;
import com.gr25.thinkpro.service.DashBoardService;
import com.gr25.thinkpro.service.ExportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.time.LocalDate;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Controller
public class DashBoardController {

    @Autowired
    private DashBoardService dashBoardService;


    @Autowired
    private ExportService exportService;

    @Autowired
    private ObjectMapper objectMapper;

    @GetMapping("/admin")
    public String getDashBoardPage(Model model) {
        int analysisMonths = 6;
        LocalDate today = LocalDate.now();
        LocalDate defaultStartDate = today.minusDays(29);
        int totalProduct = dashBoardService.getTotalProduct();
        int totalBill = dashBoardService.getTotalBill();
        int totalCustomer = dashBoardService.getTotalCustomer();
        long totalRevenue = dashBoardService.getTotalRevenue();
        DashboardSnapshotDTO dashboardSnapshot = dashBoardService.getDashboardSnapshot(analysisMonths);
        List<?> pieChartData = dashBoardService.getPieChartData();
        List<?> orderStatusData = dashBoardService.getOrderStatusInsights();
        List<?> paymentMethodData = dashBoardService.getPaymentMethodInsights();
        List<?> customerSegmentData = dashBoardService.getCustomerSegments(analysisMonths);
        List<?> monthlyOrderInsightData = dashBoardService.getMonthlyOrderInsights(analysisMonths);

        model.addAttribute("totalProduct", totalProduct);
        model.addAttribute("totalBill", totalBill);
        model.addAttribute("totalCustomer", totalCustomer);
        model.addAttribute("totalRevenue", totalRevenue);
        model.addAttribute("pieChartData", pieChartData);
        model.addAttribute("orderStatusData", orderStatusData);
        model.addAttribute("paymentMethodData", paymentMethodData);
        model.addAttribute("customerSegmentData", customerSegmentData);
        model.addAttribute("monthlyOrderInsightData", monthlyOrderInsightData);
        model.addAttribute("dashboardSnapshot", dashboardSnapshot);
        model.addAttribute("analysisMonths", analysisMonths);
        model.addAttribute("date", defaultStartDate);
        model.addAttribute("today", today);
        model.addAttribute("currentMonth", today.getMonthValue());
        model.addAttribute("currentYear", today.getYear());
        model.addAttribute("dashboardPayloadJson", createDashboardPayloadJson(
                analysisMonths,
                defaultStartDate,
                today,
                totalProduct,
                totalBill,
                totalCustomer,
                totalRevenue,
                dashboardSnapshot,
                pieChartData,
                orderStatusData,
                paymentMethodData,
                customerSegmentData,
                monthlyOrderInsightData
        ));
        return "admin/dashboard/index";
    }


    @GetMapping("/top-products")
    @ResponseBody
    public List<ProductDTO> getTopProducts(@RequestParam String orderBy) {
        if (!"ASC".equalsIgnoreCase(orderBy) && !"DESC".equalsIgnoreCase(orderBy)) {
            throw new IllegalArgumentException("Invalid orderBy value: " + orderBy);
        }
        return dashBoardService.getProductsWithSales(orderBy);
    }

    @GetMapping("/revenue")
    @ResponseBody
    public List<RevenueDTO> getRevenue(@RequestParam(required = false) String startDate, @RequestParam(required = false) String year) {
        if (startDate != null) {
            return dashBoardService.getDailyRevenue(LocalDate.parse(startDate), LocalDate.now());
        } else if (year != null) {
            return dashBoardService.getMonthlyRevenue(year);
        } else {
            throw new IllegalArgumentException("Either startDate or year must be provided");
        }
    }

    @GetMapping("/revenue2")
    @ResponseBody
    public List<RevenueDTO> getRevenue2(@RequestParam int month) {
        return dashBoardService.getDailyRevenue(LocalDate.now().withMonth(month).withDayOfMonth(1), LocalDate.now().withMonth(month).withDayOfMonth(1).plusMonths(1).minusDays(1));
    }

    @GetMapping("/admin/export")
    @ResponseBody
    public byte[] exportReport() throws Exception {
        return exportService.exportAllTimeReport();
    }

    private String createDashboardPayloadJson(int analysisMonths,
                                              LocalDate defaultStartDate,
                                              LocalDate today,
                                              int totalProduct,
                                              int totalBill,
                                              int totalCustomer,
                                              long totalRevenue,
                                              DashboardSnapshotDTO dashboardSnapshot,
                                              List<?> pieChartData,
                                              List<?> orderStatusData,
                                              List<?> paymentMethodData,
                                              List<?> customerSegmentData,
                                              List<?> monthlyOrderInsightData) {
        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("analysisMonths", analysisMonths);
        payload.put("defaultStartDate", defaultStartDate.toString());
        payload.put("today", today.toString());
        payload.put("currentMonth", today.getMonthValue());
        payload.put("currentYear", today.getYear());
        payload.put("totals", Map.of(
                "totalProduct", totalProduct,
                "totalBill", totalBill,
                "totalCustomer", totalCustomer,
                "totalRevenue", totalRevenue
        ));
        payload.put("snapshot", dashboardSnapshot);
        payload.put("marketShareData", pieChartData);
        payload.put("orderStatusData", orderStatusData);
        payload.put("paymentMethodData", paymentMethodData);
        payload.put("customerSegmentData", customerSegmentData);
        payload.put("monthlyOrderInsightData", monthlyOrderInsightData);

        try {
            return objectMapper.writeValueAsString(payload);
        } catch (JsonProcessingException exception) {
            throw new IllegalStateException("Không thể tạo dữ liệu bảng điều khiển", exception);
        }
    }

}
