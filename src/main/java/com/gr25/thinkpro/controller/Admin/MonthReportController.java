package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.dto.request.ProductDTO;
import com.gr25.thinkpro.service.DashBoardService;
import com.gr25.thinkpro.service.ExportService;
import com.gr25.thinkpro.service.MonthReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@Controller
@RequestMapping("/admin/month")
public class MonthReportController {

    @Autowired
    private MonthReportService monthReportService;

    @Autowired
    private DashBoardService dashBoardService;


    @Autowired
    private ExportService exportService;

    @GetMapping("/{month}/{year}")
    public String getDashBoardMonthPage(Model model, @PathVariable("month") String monthParam, @PathVariable("year") String yearParam) {
        int month;
        int year;
        try {
            month = Integer.parseInt(monthParam);
            year = Integer.parseInt(yearParam);
        } catch (NumberFormatException exception) {
            return redirectToCurrentMonth();
        }

        if (month < 1 || month > 12 || year < 2000) {
            return redirectToCurrentMonth();
        }

        model.addAttribute("totalProduct", monthReportService.getTotalProductByMonth(month, year));
        model.addAttribute("totalBill", monthReportService.getTotalBillByMonth(month, year));
        model.addAttribute("totalCustomer", monthReportService.getTotalCustomerByMonth(month, year));
        Long totalRevenue = monthReportService.getTotalRevenueByMonth(month, year);
        model.addAttribute("totalRevenue", totalRevenue != null ? totalRevenue : 0);
        model.addAttribute("pieChartData", monthReportService.getPieChartDataMonth(month, year));
        model.addAttribute("month", month);
        model.addAttribute("year", year);
        model.addAttribute("date", LocalDate.of(year, month, 1));
        System.out.println(model.getAttribute("pieChartData"));
        return "admin/dashboard/monthreport";
    }

    private String redirectToCurrentMonth() {
        LocalDate today = LocalDate.now();
        return "redirect:/admin/month/" + today.getMonthValue() + "/" + today.getYear();
    }

    @GetMapping("/top-products")
    @ResponseBody
    public List<ProductDTO> getTopProducts(@RequestParam int month, @RequestParam int year, @RequestParam(defaultValue = "DESC") String orderBy) {
        if (!"ASC".equalsIgnoreCase(orderBy) && !"DESC".equalsIgnoreCase(orderBy)) {
            throw new IllegalArgumentException("Invalid orderBy value: " + orderBy);
        }
        return monthReportService.getProductsWithSalesByMonth(month, year, orderBy);
    }


    @GetMapping("/export/{month}/{year}")
    @ResponseBody
    public byte[] exportMonthReport(@PathVariable int month, @PathVariable int year) throws Exception {
        return exportService.exportMonthReport(month, year);
    }
}
