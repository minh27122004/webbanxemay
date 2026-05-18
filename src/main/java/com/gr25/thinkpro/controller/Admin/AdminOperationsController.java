package com.gr25.thinkpro.controller.Admin;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class AdminOperationsController {

    @GetMapping({
            "/admin/operations",
            "/admin/operations/shipments",
            "/admin/operations/returns",
            "/admin/operations/payments"
    })
    public String redirectOperationsToOrders() {
        return "redirect:/admin/order";
    }

    @PostMapping({
            "/admin/operations/shipments/{shipmentId}/status",
            "/admin/operations/returns/{returnRequestId}/status",
            "/admin/operations/payments/{paymentTransactionId}/status"
    })
    public String redirectOperationUpdatesToOrders(RedirectAttributes redirectAttributes) {
        redirectAttributes.addFlashAttribute("errorMessage", "Phần vận hành nâng cao đã được gỡ. Vui lòng xử lý đơn tại danh sách đơn hàng.");
        return "redirect:/admin/order";
    }
}
