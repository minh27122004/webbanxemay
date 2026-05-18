package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.domain.dto.request.ChangePassRequestDto;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.service.CustomerService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.text.SimpleDateFormat;
import java.util.Objects;

@Controller
@RequiredArgsConstructor
public class CustomerManageConTroller {
    private final CustomerService customerService;
    private final PasswordEncoder passwordEncoder;

    @GetMapping("/client/user")
    public String getUserManagePage(Model model) {
        Customer customer = customerService.getCurrentCustomer();
        if (customer == null) {
            return "redirect:/";
        }

        model.addAttribute("customer", customer);
        model.addAttribute("date", formatDob(customer));
        model.addAttribute("newCustomer", customer);
        return "client/usermanage/show";
    }

    @PostMapping("/client/user/update")
    public String updateUserManagePage(@ModelAttribute("newCustomer") Customer customer,
                                       RedirectAttributes redirectAttributes) {
        Customer customerToUpdate = customerService.getCurrentCustomer();
        if (customerToUpdate == null) {
            return "redirect:/";
        }

        customerToUpdate.setName(customer.getName());
        customerToUpdate.setPhone(customer.getPhone());
        customerToUpdate.setAddress(customer.getAddress());
        customerToUpdate.setDob(customer.getDob());
        customerService.saveCustomer(customerToUpdate);

        redirectAttributes.addFlashAttribute("update", "Cập nhật thông tin thành công");
        return "redirect:/client/user";
    }

    @GetMapping("/client/user/changepassword")
    public String getChangePasswordPage(Model model) {
        model.addAttribute("newPass", new ChangePassRequestDto());
        return "client/usermanage/changepassword";
    }

    @PostMapping("/client/user/changepassword")
    public String changePasswordPage(Model model,
                                     @ModelAttribute("newPass") ChangePassRequestDto newPass,
                                     RedirectAttributes redirectAttributes) {
        Customer customer = customerService.getCurrentCustomer();
        if (customer == null) {
            return "redirect:/";
        }

        if (!passwordEncoder.matches(newPass.getPassword(), String.valueOf(customer.getPassword()))) {
            model.addAttribute("errorOld", "Mật khẩu hiện tại không đúng");
            return "client/usermanage/changepassword";
        }

        if (newPass.getNewpassword().length() < 3) {
            model.addAttribute("errorNew", "Mật khẩu phải tối thiểu 3 ký tự");
            return "client/usermanage/changepassword";
        }

        if (!Objects.equals(newPass.getNewpassword(), newPass.getConfirmpassword())) {
            model.addAttribute("errorConfirm", "Mật khẩu mới không khớp");
            return "client/usermanage/changepassword";
        }

        customer.setPassword(passwordEncoder.encode(newPass.getNewpassword()));
        customerService.saveCustomer(customer);
        redirectAttributes.addFlashAttribute("update", "Đổi mật khẩu thành công");
        return "redirect:/client/user";
    }
    private String formatDob(Customer customer) {
        if (customer == null || customer.getDob() == null) {
            return "";
        }
        return new SimpleDateFormat("yyyy-MM-dd").format(customer.getDob());
    }
}
