package com.gr25.thinkpro.controller.client;


import com.gr25.thinkpro.domain.dto.request.ProductCriteriaDto;
import com.gr25.thinkpro.domain.dto.request.RegisterRequestDto;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.repository.CustomerRepository;
import com.gr25.thinkpro.repository.RoleRepository;
import com.gr25.thinkpro.domain.entity.Category;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.service.CategoryService;
import com.gr25.thinkpro.service.ContentManagementService;
import com.gr25.thinkpro.service.CustomerService;
import com.gr25.thinkpro.service.ProductService;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Async;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.Optional;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Objects;
import java.util.Random;

@Controller
@RequiredArgsConstructor
public class HomePageController {
    private final CustomerService customerService;
    private final PasswordEncoder passwordEncoder;

    private final ProductService productService;

    private final CategoryService categoryService;

    private final ContentManagementService contentManagementService;


    @GetMapping("/login")
    public String getLoginPage(Model model) {
        return "client/auth/login";
    }

    @GetMapping("/session-expired")
    public String getSessionExpiredPage(Model model) {
        return "redirect:/login";
    }

    @GetMapping("/register")
    public String getRegisterPage(Model model) {
        model.addAttribute("registerUser", new RegisterRequestDto());
        return "client/auth/register";
    }

    @PostMapping("/register")
    public String handleRegister(Model model, @ModelAttribute("registerUser") @Valid RegisterRequestDto registerRequestDto, BindingResult bindingResult) {
        if (!registerRequestDto.getPassword().equals(registerRequestDto.getRePassword())) {
            bindingResult.rejectValue("rePassword", "error.registerRequestDto", "Mật khẩu không khớp");
        } else if (customerService.existByEmail(registerRequestDto.getEmail())) {
            bindingResult.rejectValue("email", "error.registerRequestDto", "Email đã được sử dụng");
        } else if (customerService.existByEmail(registerRequestDto.getEmail())) {
            bindingResult.rejectValue("phone", "error.registerRequestDto", "Số điện thoại đã được sử dụng");
        }

        if (bindingResult.hasErrors()) {
            return "client/auth/register";
        }
        customerService.registerCustomer(registerRequestDto);
        return "redirect:/login";
    }

    @GetMapping("/")
    public String getHomePage(Model model) {
        PageRequest featuredPageRequest = PageRequest.of(0, 6, Sort.by("createdDate").descending());
        Page<Product> featuredPage = productService.findProduct(new ProductCriteriaDto(), featuredPageRequest);
        List<Category> categories = categoryService.findAll();

        model.addAttribute("featuredProducts", featuredPage.getContent());
        model.addAttribute("featuredTotal", featuredPage.getTotalElements());
        model.addAttribute("categories", categories);
        model.addAttribute("homeHeroBanners", contentManagementService.getActiveBanners("HOME_HERO"));
        model.addAttribute("homeMiddleBanners", contentManagementService.getActiveBanners("HOME_MIDDLE"));
        model.addAttribute("homeFooterBanners", contentManagementService.getActiveBanners("HOME_FOOTER"));
        contentManagementService.getLandingPage().ifPresent(landingPage -> {
            model.addAttribute("landingPage", landingPage);
            model.addAttribute("landingFaqItems", contentManagementService.getActiveFaqsForPage(landingPage.getContentPageId()));
        });
        return "client/homepage/home";
    }

    @GetMapping("/contact")
    public String getContactPage() {
        return "client/contact/index";
    }


    @GetMapping("/forget")
    public String getForgetPassword(Model model) {
        model.addAttribute("registerUser", new RegisterRequestDto());
        return "client/auth/forget";
    }





    @PostMapping("/forget")
    public String handleForgetPassword(Model model, @ModelAttribute("registerUser") @Valid RegisterRequestDto registerRequestDto, BindingResult bindingResult
    , RedirectAttributes redirectAttributes, HttpServletRequest request ) {

        if(!customerService.existByEmail(registerRequestDto.getEmail())) {
            bindingResult.rejectValue("email", "error.registerRequestDto", "Email không tồn tại");
        }
        if(bindingResult.hasErrors()) {
            return "client/auth/forget";
        }

        Random random = new Random();
        int code = 100000 + random.nextInt(900000);
        String verificationCode = String.valueOf(code);

        customerService.sendEmailWithVerificationCode(registerRequestDto.getEmail(), verificationCode);

        request.getSession().setAttribute("verificationCode", verificationCode);
        request.getSession().setAttribute("email", registerRequestDto.getEmail());
        redirectAttributes.addFlashAttribute("registerUser", new RegisterRequestDto());
        return "redirect:/forget/confirmed";
    }

    @GetMapping("/forget/confirmed")
    public String getForgetPasswordConfirm(Model model) {
        model.addAttribute("registerUser", new RegisterRequestDto());

        return "client/auth/confirmed";
    }

    @PostMapping("/forget/confirmed")
    public String handleConfirmCode(Model model, @ModelAttribute("registerUser") @Valid RegisterRequestDto registerRequestDto,
                                    RedirectAttributes redirectAttributes,HttpServletRequest request ) {
        String code = (String) request.getSession().getAttribute("verificationCode");
        if (registerRequestDto.getConfirmCode() != null && registerRequestDto.getConfirmCode().equals(code)) {
            return "redirect:/forget/confirmed/updatepass";
        }

        model.addAttribute("error", "Mã xác nhận không chính xác!");
        return "client/auth/confirmed";

    }

    @GetMapping ("/forget/confirmed/updatepass")
    public String getForgetPasswordUpdate(Model model) {
        model.addAttribute("registerUser", new RegisterRequestDto());
        return "client/auth/updatepass";
    }

    @PostMapping("/forget/confirmed/updatepass")
    public String ForgetPasswordUpdate(Model model, @ModelAttribute("registerUser") @Valid RegisterRequestDto registerRequestDto,
                                       BindingResult bindingResult, HttpServletRequest request, RedirectAttributes redirectAttributes ) {

        if(!Objects.equals(registerRequestDto.getPassword(), registerRequestDto.getRePassword())){
            bindingResult.rejectValue("rePassword", "error.registerRequestDto","Mật khẩu xác thực không khớp");
        }
        if(bindingResult.hasErrors()) {
            return "client/auth/updatepass";
        }
        String email = (String) request.getSession().getAttribute("email");
        Customer customer = this.customerService.getCustomerByEmail(email);
        customer.setPassword(this.passwordEncoder.encode(registerRequestDto.getPassword()));
        this.customerService.saveCustomer(customer);
        redirectAttributes.addFlashAttribute("success","thành công");
        return "redirect:/login";
    }
}
