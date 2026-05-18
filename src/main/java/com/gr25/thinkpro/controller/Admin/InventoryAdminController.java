package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.dto.request.InventoryStockRowDTO;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.service.InventoryAdminService;
import com.gr25.thinkpro.service.CustomerService;
import com.gr25.thinkpro.service.InventoryFlowAdminService;
import com.gr25.thinkpro.service.InventoryMutationService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class InventoryAdminController {
    private static final int INVENTORY_PAGE_SIZE = 10;

    private final InventoryAdminService inventoryAdminService;
    private final InventoryMutationService inventoryMutationService;
    private final InventoryFlowAdminService inventoryFlowAdminService;
    private final CustomerService customerService;

    @GetMapping("/admin/inventory")
    public String getInventoryPage(Model model,
                                   @RequestParam("page") Optional<String> pageOptional,
                                   @RequestParam(value = "keyword", required = false) String keyword,
                                   @RequestParam(value = "status", required = false) String status,
                                   @RequestParam(value = "warehouseId", required = false) Long warehouseId) {
        int page = 1;
        try {
            if (pageOptional.isPresent()) {
                page = Integer.parseInt(pageOptional.get());
            }
        } catch (Exception ignored) {
        }
        page = Math.max(page, 1);

        Pageable pageable = PageRequest.of(page - 1, INVENTORY_PAGE_SIZE);
        Page<InventoryStockRowDTO> inventoryPage = inventoryAdminService.searchInventoryStocks(keyword, status, warehouseId, pageable);

        model.addAttribute("inventoryItems", inventoryPage.getContent());
        model.addAttribute("inventorySummary", inventoryAdminService.getInventorySummary());
        model.addAttribute("warehouses", inventoryFlowAdminService.getWarehouseOptions());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", inventoryPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        model.addAttribute("status", status == null ? "" : status.trim());
        model.addAttribute("warehouseId", warehouseId);
        return "admin/inventory/show";
    }

    @PostMapping("/admin/inventory/{inventoryStockId}/adjust")
    public String adjustInventoryStock(@PathVariable long inventoryStockId,
                                       @RequestParam("changeOnHand") long changeOnHand,
                                       @RequestParam("note") String note,
                                       Authentication authentication,
                                       RedirectAttributes redirectAttributes) {
        try {
            inventoryMutationService.adjustStock(
                    inventoryStockId,
                    changeOnHand,
                    note,
                    resolveCurrentCustomer(authentication));
            redirectAttributes.addFlashAttribute("successMessage", "Đã ghi nhận điều chỉnh tồn kho.");
        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return "redirect:/admin/inventory";
    }

    private Customer resolveCurrentCustomer(Authentication authentication) {
        if (authentication == null || authentication.getName() == null) {
            return null;
        }
        return customerService.getCustomerByEmail(authentication.getName());
    }
}
