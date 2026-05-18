package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.BillStatus;
import com.gr25.thinkpro.domain.dto.request.UpdateBillRequestDto;
import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.service.OrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.util.UriUtils;

import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class OrderPageController {
    private static final int ORDER_PAGE_SIZE = 8;

    private final OrderService orderService;

    @GetMapping("/admin/order")
    public String getDashboard(Model model,
                               @RequestParam("page") Optional<String> pageOptional,
                               @RequestParam(value = "keyword", required = false) String keyword,
                               @RequestParam(value = "status", required = false) String status) {
        return renderOrderList(model, pageOptional, keyword, normalizeStatus(status),
                "/admin/order", "Quản lý đơn hàng", "Bảng đơn hàng");
    }

    @GetMapping("/admin/confirm-order")
    public String getOrdersToConfirm(Model model,
                                     @RequestParam("page") Optional<String> pageOptional,
                                     @RequestParam(value = "keyword", required = false) String keyword) {
        return renderOrderList(model, pageOptional, keyword, BillStatus.WAITING.name(),
                "/admin/confirm-order", "Xác nhận đơn hàng", "Đơn hàng chờ xác nhận");
    }

    @GetMapping("/admin/order/{billId}")
    public String detailOrderPage(@PathVariable("billId") long id, Model model) {
        Bill order = this.orderService.getBillById(id);
        if (order == null) {
            return "redirect:/admin/order";
        }
        model.addAttribute("order", order);
        model.addAttribute("statusLabels", statusLabels());
        model.addAttribute("availableStatuses", orderService.getAvailableNextStatuses(order == null ? null : order.getStatus()));
        return "admin/order/details";
    }

    @GetMapping("/admin/order/delete/{id}")
    public String getdeleteOrderPage(Model model, @PathVariable("id") long id) {
        model.addAttribute("id", id);
        model.addAttribute("newBill", new Bill());
        return "admin/order/delete";
    }

    @Transactional
    @PostMapping("/admin/order/delete")
    public String postdeleteOrderPage(Model model,
                                      @ModelAttribute("newBill") Bill order,
                                      RedirectAttributes redirectAttributes) {
        try {
            this.orderService.deleteBill(order.getBillId());
            redirectAttributes.addFlashAttribute("successMessage", "Đã hủy đơn hàng.");
        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return "redirect:/admin/order";
    }

    @GetMapping("/admin/order/update/{billId}")
    public String getUpdateOrderPage(Model model, @PathVariable long billId) {
        Optional<Bill> currentOrder = this.orderService.fetchBillById(billId);
        if (currentOrder.isEmpty()) {
            return "redirect:/admin/order";
        }
        model.addAttribute("newBill", currentOrder.get());
        return "admin/order/update";
    }

    @PostMapping("/admin/order/update")
    public String handleUpdateOrder(@ModelAttribute("newBill") Bill order,
                                    RedirectAttributes redirectAttributes) {
        try {
            this.orderService.updateBill(order);
            redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật trạng thái đơn hàng.");
        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute("errorMessage", exception.getMessage());
            return "redirect:/admin/order/update/" + order.getBillId();
        }
        return "redirect:/admin/order";
    }

    @PostMapping("/admin/order/{billId}/status")
    public String updateOrderStatusInline(@PathVariable("billId") long billId,
                                          @RequestParam("status") String status,
                                          @RequestParam(value = "redirectUrl", required = false) String redirectUrl,
                                          RedirectAttributes redirectAttributes) {
        try {
            orderService.updateBillStatus(status, billId);
            redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật trạng thái đơn #" + billId + ".");
        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute("errorMessage", exception.getMessage());
        }
        if (redirectUrl != null && (redirectUrl.startsWith("/admin/order") || redirectUrl.startsWith("/admin/confirm-order"))) {
            return "redirect:" + redirectUrl;
        }
        return "redirect:/admin/order";
    }

    @PostMapping("/admin/update-bill-status")
    @ResponseBody
    public ResponseEntity<?> updateBillStatus(@RequestBody UpdateBillRequestDto requestDto) {
        try {
            orderService.updateBillStatus(requestDto.getStatus(), requestDto.getBillId());
            return ResponseEntity.ok("Cập nhật thành công");
        } catch (IllegalArgumentException exception) {
            return ResponseEntity.badRequest().body(exception.getMessage());
        }
    }

    private String renderOrderList(Model model,
                                   Optional<String> pageOptional,
                                   String keyword,
                                   String status,
                                   String listPath,
                                   String pageTitle,
                                   String cardTitle) {
        int page = 1;
        try {
            if (pageOptional.isPresent()) {
                page = Integer.parseInt(pageOptional.get());
            }
        } catch (Exception ignored) {
        }
        page = Math.max(page, 1);

        Pageable pageable = PageRequest.of(page - 1, ORDER_PAGE_SIZE, Sort.by(Sort.Direction.DESC, "createdDate"));
        Page<Bill> ordersPage = this.orderService.searchOrders(keyword, status, pageable);
        List<Bill> orders = ordersPage.getContent();

        model.addAttribute("orders", orders);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", ordersPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        model.addAttribute("selectedStatus", status == null ? "" : status.trim());
        model.addAttribute("listPath", listPath);
        model.addAttribute("pageTitle", pageTitle);
        model.addAttribute("cardTitle", cardTitle);
        model.addAttribute("statusSummaries", orderService.getStatusSummaries());
        model.addAttribute("statusLabels", statusLabels());
        model.addAttribute("availableStatusesByOrder", orderService.getAvailableNextStatuses(orders));
        model.addAttribute("currentListUrl", buildListUrl(listPath, page, keyword, status));
        return "admin/order/show";
    }

    private String normalizeStatus(String status) {
        if (status == null || status.isBlank()) {
            return null;
        }
        try {
            return BillStatus.valueOf(status).name();
        } catch (Exception ignored) {
            return null;
        }
    }

    private Map<BillStatus, String> statusLabels() {
        Map<BillStatus, String> labels = new LinkedHashMap<>();
        Arrays.stream(BillStatus.values()).forEach(status -> labels.put(status, orderService.toStatusLabel(status)));
        return labels;
    }

    private String buildListUrl(String listPath, int page, String keyword, String status) {
        StringBuilder builder = new StringBuilder(listPath).append("?page=").append(page);
        if (keyword != null && !keyword.isBlank()) {
            builder.append("&keyword=").append(UriUtils.encodeQueryParam(keyword.trim(), StandardCharsets.UTF_8));
        }
        if (status != null && !status.isBlank() && "/admin/order".equals(listPath)) {
            builder.append("&status=").append(status.trim());
        }
        return builder.toString();
    }
}
