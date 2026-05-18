package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.dto.request.CustomerAdminRowDTO;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.Role;
import com.gr25.thinkpro.service.CustomerService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.util.UriUtils;

import java.text.SimpleDateFormat;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class AdminPageController {
    private static final int USER_PAGE_SIZE = 10;

    private final CustomerService customerService;

    @GetMapping("/admin/user")
    public String getAdminUserPage(Model model,
                                   @RequestParam("page") Optional<String> page,
                                   @RequestParam(value = "keyword", required = false) String keyword,
                                   @RequestParam(value = "status", required = false) String status,
                                   @RequestParam(value = "role", required = false) String role,
                                   @RequestParam(value = "purchaseStatus", required = false) String purchaseStatus) {
        int pageNum = 1;

        try {
            if (page.isPresent()) {
                pageNum = Integer.parseInt(page.get());
            }
        } catch (Exception ignored) {
        }
        pageNum = Math.max(pageNum, 1);

        String selectedStatus = status == null ? "ACTIVE" : status.trim();
        String selectedRole = role == null ? "ROLE_USER" : role.trim();
        String selectedPurchaseStatus = purchaseStatus == null ? "" : purchaseStatus.trim();

        Pageable pageable = PageRequest.of(pageNum - 1, USER_PAGE_SIZE);
        Page<CustomerAdminRowDTO> customerPage = this.customerService.searchAdminCustomerRows(
                keyword,
                selectedRole,
                selectedStatus,
                selectedPurchaseStatus,
                pageable);
        List<CustomerAdminRowDTO> users = customerPage.getContent();
        List<Role> roles = this.customerService.getAdminRoleOptions();

        model.addAttribute("users", users);
        model.addAttribute("currentPage", pageNum);
        model.addAttribute("totalPages", customerPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        model.addAttribute("status", selectedStatus);
        model.addAttribute("role", selectedRole);
        model.addAttribute("purchaseStatus", selectedPurchaseStatus);
        model.addAttribute("roles", roles);
        model.addAttribute("roleLabels", roleLabels(roles));
        model.addAttribute("statusLabels", statusLabels());
        model.addAttribute("purchaseStatusLabels", purchaseStatusLabels());
        model.addAttribute("customerSummary", this.customerService.getAdminCustomerSummary(selectedRole));
        return "admin/user/show";
    }

    @PostMapping("/admin/user")
    public String searchCustomerPage(@ModelAttribute("newUser") Customer customer) {
        String keyword = customer.getName() == null ? "" : customer.getName().trim();
        return "redirect:/admin/user?keyword=" + UriUtils.encodeQueryParam(keyword, StandardCharsets.UTF_8);
    }

    @GetMapping("/admin/user/create")
    public String getCreateAdminUserPage(Model model) {
        model.addAttribute("newUser", new Customer());
        model.addAttribute("dateOfBirth", "");
        return "admin/user/create";
    }

    @PostMapping("/admin/user/create")
    public String createAdminUserPage(Model model,
                                      @ModelAttribute("newUser") Customer customer,
                                      @RequestParam("password") String password) {
        boolean hasError = validateCustomerForm(model, customer, password, null);
        if (hasError) {
            model.addAttribute("dateOfBirth", formatDob(customer));
            return "admin/user/create";
        }

        this.customerService.createManagedCustomer(customer, password);
        return "redirect:/admin/user";
    }

    @GetMapping("/admin/user/{Id}")
    public String getAdminUserViewPage(Model model, @PathVariable("Id") Long id) {
        Customer customer = this.customerService.getCustomerById(id);
        model.addAttribute("userview", customer);
        model.addAttribute("dateOfBirth", formatDob(customer));
        return "admin/user/detail";
    }

    @GetMapping("/admin/user/update/{Id}")
    public String getUpdateAdminUserPage(Model model, @PathVariable("Id") Long id) {
        Customer customer = this.customerService.getCustomerById(id);
        model.addAttribute("newUser", customer);
        model.addAttribute("dateOfBirth", formatDob(customer));
        return "admin/user/update";
    }

    @PostMapping("/admin/user/update/{Id}")
    public String updateAdminUserPage(Model model,
                                      @PathVariable("Id") Long id,
                                      @ModelAttribute("newUser") Customer customer) {
        boolean hasError = validateCustomerForm(model, customer, null, id);
        if (hasError) {
            model.addAttribute("dateOfBirth", formatDob(customer));
            return "admin/user/update";
        }

        this.customerService.updateManagedCustomer(id, customer);
        return "redirect:/admin/user";
    }

    @GetMapping("/admin/user/delete/{Id}")
    public String getDeleteAdminUserPage(Model model, @PathVariable("Id") Long id) {
        Customer customer = this.customerService.getCustomerById(id);
        model.addAttribute("cus", customer);
        model.addAttribute("newUser", new Customer());
        return "admin/user/delete";
    }

    @PostMapping("/admin/user/delete")
    @Transactional
    public String deleteAdminUserPage(Model model, @ModelAttribute("newUser") Customer customer) {
        this.customerService.deleteCustomerById(customer.getCustomerId());
        return "redirect:/admin/user";
    }

    private boolean validateCustomerForm(Model model, Customer customer, String password, Long currentCustomerId) {
        boolean hasError = false;
        String email = customer.getEmail() == null ? "" : customer.getEmail().trim();
        String name = customer.getName() == null ? "" : customer.getName().trim();
        String phone = customer.getPhone() == null ? "" : customer.getPhone().trim();

        customer.setEmail(email);
        customer.setName(name);
        customer.setPhone(phone);

        if (email.isEmpty()) {
            model.addAttribute("errorEmail", "Email không được để trống");
            hasError = true;
        } else {
            Customer existingCustomer = this.customerService.getCustomerByEmail(email);
            if (existingCustomer != null
                    && (currentCustomerId == null || existingCustomer.getCustomerId() != currentCustomerId)) {
                model.addAttribute("errorEmail", "Email đã tồn tại");
                hasError = true;
            }
        }

        if (name.isEmpty()) {
            model.addAttribute("errorName", "Tên khách hàng không được để trống");
            hasError = true;
        }

        if (!phone.isEmpty()) {
            Customer existingByPhone = this.customerService.getCustomerByPhone(phone);
            if (existingByPhone != null
                    && (currentCustomerId == null || existingByPhone.getCustomerId() != currentCustomerId)) {
                model.addAttribute("errorPhone", "Số điện thoại đã tồn tại");
                hasError = true;
            }
        }

        if (currentCustomerId == null && (password == null || password.trim().length() < 3)) {
            model.addAttribute("errorPassword", "Mật khẩu phải có ít nhất 3 ký tự");
            hasError = true;
        }

        return hasError;
    }

    private String formatDob(Customer customer) {
        if (customer == null || customer.getDob() == null) {
            return "";
        }
        return new SimpleDateFormat("yyyy-MM-dd").format(customer.getDob());
    }

    private Map<String, String> roleLabels(List<Role> roles) {
        Map<String, String> labels = new LinkedHashMap<>();
        roles.forEach(role -> labels.put(role.getRoleName(), customerService.toRoleLabel(role.getRoleName())));
        return labels;
    }

    private Map<String, String> statusLabels() {
        Map<String, String> labels = new LinkedHashMap<>();
        labels.put("ACTIVE", customerService.toAccountStatusLabel("ACTIVE"));
        labels.put("LOCKED", customerService.toAccountStatusLabel("LOCKED"));
        return labels;
    }

    private Map<String, String> purchaseStatusLabels() {
        Map<String, String> labels = new LinkedHashMap<>();
        labels.put("HAS_ORDERS", "Khách đã mua hàng");
        labels.put("NO_ORDERS", "Khách chưa mua hàng");
        return labels;
    }
}
