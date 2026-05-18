package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.dto.request.InventoryTransactionAdminDTO;
import com.gr25.thinkpro.domain.dto.request.StockIssueAdminDTO;
import com.gr25.thinkpro.domain.dto.request.StockReceiptAdminDTO;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.service.CustomerService;
import com.gr25.thinkpro.service.InventoryFlowAdminService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class InventoryFlowAdminController {
    private static final int PAGE_SIZE = 10;

    private final InventoryFlowAdminService inventoryFlowAdminService;
    private final CustomerService customerService;

    @GetMapping("/admin/inventory/receipts")
    public String getReceiptPage(Model model,
                                 @RequestParam("page") Optional<String> pageOptional,
                                 @RequestParam(value = "keyword", required = false) String keyword,
                                 @RequestParam(value = "status", required = false) String status) {
        int page = resolvePage(pageOptional);
        Pageable pageable = PageRequest.of(page - 1, PAGE_SIZE);
        Page<StockReceiptAdminDTO> receiptsPage = inventoryFlowAdminService.searchReceipts(keyword, status, pageable);

        model.addAttribute("receipts", receiptsPage.getContent());
        model.addAttribute("flowSummary", inventoryFlowAdminService.getInventoryFlowSummary());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", receiptsPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        model.addAttribute("status", status == null ? "" : status.trim());
        model.addAttribute("warehouses", inventoryFlowAdminService.getWarehouseOptions());
        model.addAttribute("products", inventoryFlowAdminService.getProductOptions());
        model.addAttribute("suppliers", inventoryFlowAdminService.getSupplierOptions());
        return "admin/inventory/receipts";
    }

    @PostMapping("/admin/inventory/receipts")
    public String createReceipt(@RequestParam("warehouseId") long warehouseId,
                                @RequestParam(value = "supplierId", required = false) Long supplierId,
                                @RequestParam("productId") long productId,
                                @RequestParam("quantity") long quantity,
                                @RequestParam(value = "unitCost", defaultValue = "0") long unitCost,
                                @RequestParam(value = "note", required = false) String note,
                                Authentication authentication,
                                RedirectAttributes redirectAttributes) {
        try {
            inventoryFlowAdminService.createConfirmedReceipt(
                    warehouseId,
                    supplierId,
                    productId,
                    quantity,
                    unitCost,
                    note,
                    resolveCurrentCustomer(authentication));
            redirectAttributes.addFlashAttribute("successMessage", "Đã tạo phiếu nhập và cập nhật tồn kho.");
        } catch (RuntimeException exception) {
            redirectAttributes.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return "redirect:/admin/inventory/receipts";
    }

    @GetMapping("/admin/inventory/issues")
    public String getIssuePage(Model model,
                               @RequestParam("page") Optional<String> pageOptional,
                               @RequestParam(value = "keyword", required = false) String keyword,
                               @RequestParam(value = "status", required = false) String status) {
        int page = resolvePage(pageOptional);
        Pageable pageable = PageRequest.of(page - 1, PAGE_SIZE);
        Page<StockIssueAdminDTO> issuesPage = inventoryFlowAdminService.searchIssues(keyword, status, pageable);

        model.addAttribute("issues", issuesPage.getContent());
        model.addAttribute("flowSummary", inventoryFlowAdminService.getInventoryFlowSummary());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", issuesPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        model.addAttribute("status", status == null ? "" : status.trim());
        model.addAttribute("warehouses", inventoryFlowAdminService.getWarehouseOptions());
        model.addAttribute("products", inventoryFlowAdminService.getProductOptions());
        return "admin/inventory/issues";
    }

    @PostMapping("/admin/inventory/issues")
    public String createIssue(@RequestParam("warehouseId") long warehouseId,
                              @RequestParam("productId") long productId,
                              @RequestParam("quantity") long quantity,
                              @RequestParam("issueType") String issueType,
                              @RequestParam(value = "note", required = false) String note,
                              Authentication authentication,
                              RedirectAttributes redirectAttributes) {
        try {
            inventoryFlowAdminService.createConfirmedIssue(
                    warehouseId,
                    productId,
                    quantity,
                    issueType,
                    note,
                    resolveCurrentCustomer(authentication));
            redirectAttributes.addFlashAttribute("successMessage", "Đã tạo phiếu xuất và cập nhật tồn kho.");
        } catch (RuntimeException exception) {
            redirectAttributes.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return "redirect:/admin/inventory/issues";
    }

    @GetMapping("/admin/inventory/transactions")
    public String getTransactionPage(Model model,
                                     @RequestParam("page") Optional<String> pageOptional,
                                     @RequestParam(value = "keyword", required = false) String keyword,
                                     @RequestParam(value = "type", required = false) String type,
                                     @RequestParam(value = "warehouseId", required = false) Long warehouseId,
                                     @RequestParam(value = "createdById", required = false) Long createdById,
                                     @RequestParam(value = "fromDate", required = false) String fromDate,
                                     @RequestParam(value = "toDate", required = false) String toDate) {
        int page = resolvePage(pageOptional);
        Pageable pageable = PageRequest.of(page - 1, PAGE_SIZE);
        Page<InventoryTransactionAdminDTO> transactionsPage = inventoryFlowAdminService.searchTransactions(
                keyword, type, warehouseId, createdById, fromDate, toDate, pageable);

        model.addAttribute("transactions", transactionsPage.getContent());
        model.addAttribute("flowSummary", inventoryFlowAdminService.getInventoryFlowSummary());
        model.addAttribute("warehouses", inventoryFlowAdminService.getWarehouseOptions());
        model.addAttribute("creators", inventoryFlowAdminService.getTransactionCreatorOptions());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", transactionsPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        model.addAttribute("type", type == null ? "" : type.trim());
        model.addAttribute("warehouseId", warehouseId == null ? "" : warehouseId);
        model.addAttribute("createdById", createdById == null ? "" : createdById);
        model.addAttribute("fromDate", fromDate == null ? "" : fromDate.trim());
        model.addAttribute("toDate", toDate == null ? "" : toDate.trim());
        return "admin/inventory/transactions";
    }

    private int resolvePage(Optional<String> pageOptional) {
        try {
            if (pageOptional.isPresent()) {
                return Math.max(Integer.parseInt(pageOptional.get()), 1);
            }
        } catch (Exception ignored) {
        }
        return 1;
    }

    private Customer resolveCurrentCustomer(Authentication authentication) {
        if (authentication == null || authentication.getName() == null) {
            return null;
        }
        return customerService.getCustomerByEmail(authentication.getName());
    }
}
