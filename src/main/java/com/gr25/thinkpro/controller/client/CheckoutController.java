package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.domain.dto.request.FeedbackRequestDto;
import com.gr25.thinkpro.domain.dto.momo.MomoCreatePaymentResponse;
import com.gr25.thinkpro.domain.dto.momo.MomoPaymentResult;
import com.gr25.thinkpro.domain.dto.request.BillInfo;
import com.gr25.thinkpro.domain.dto.request.PaymentInfo;

import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.domain.entity.Cart;
import com.gr25.thinkpro.domain.entity.CartDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.Product;

import com.gr25.thinkpro.service.CartService;
import com.gr25.thinkpro.service.CheckoutService;
import com.gr25.thinkpro.service.CustomerService;
import com.gr25.thinkpro.service.FeedBackService;
import com.gr25.thinkpro.service.MomoPaymentService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Controller
@RequiredArgsConstructor
public class CheckoutController {
    private final CartService cartService;
    private final CheckoutService checkoutService;
    private final CustomerService customerService;
    private final FeedBackService feedBackService;
    private final MomoPaymentService momoPaymentService;

    @GetMapping("/checkout")
    public String getCheckOutPage(Model model, HttpServletRequest request, Authentication authentication) {
        Customer currentUser = resolveCurrentCustomer(authentication);
        HttpSession session = request.getSession();

        Cart cart = cartService.fetchByUser(currentUser, session);

        List<CartDetail> cartDetails = cart == null ? new ArrayList<CartDetail>() : cart.getCartDetails();

        double totalPrice = 30000;
        for (CartDetail cd : cartDetails) {
            Product product = cd.getProduct();
            totalPrice += getEffectivePrice(product) * cd.getQuantity();
        }

        model.addAttribute("cartDetails", cartDetails);
        model.addAttribute("totalPrice", totalPrice);
        model.addAttribute("cart", cart);

        return "client/cart/checkout";
    }

    private long getEffectivePrice(Product product) {
        return product.getFinalPrice() > 0 ? product.getFinalPrice() : product.getPrice();
    }
    @PostMapping("/confirm-checkout")
    public String getCheckOutPage(@ModelAttribute("cart") Cart cart) {
        List<CartDetail> cartDetails = cart == null ? new ArrayList<CartDetail>() : cart.getCartDetails();
        checkoutService.handleUpdateCartBeforeCheckout(cartDetails);
        return "redirect:/checkout";
    }

    @PostMapping("/place-order")
    public String handlePlaceOrder(
            HttpServletRequest request,
            Authentication authentication,
            @RequestParam("receiverName") String receiverName,
            @RequestParam("receiverAddress") String receiverAddress,
            @RequestParam("receiverPhone") String receiverPhone,
            @RequestParam("paymentMethod") String paymentMethod,
            RedirectAttributes redirectAttributes) {
        if ("MOMO".equalsIgnoreCase(paymentMethod) && !momoPaymentService.isConfigured()) {
            redirectAttributes.addFlashAttribute("checkoutError", "Thanh toán MoMo chưa được cấu hình. Vui lòng chọn COD hoặc chuyển khoản.");
            return "redirect:/checkout";
        }

        Customer currentUser = resolveCurrentCustomer(authentication);
        HttpSession session = request.getSession();

        Bill order = checkoutService.handlePlaceOrder(currentUser, session, receiverName, receiverAddress, receiverPhone, paymentMethod);

        if ("MOMO".equalsIgnoreCase(paymentMethod)) {
            try {
                MomoCreatePaymentResponse momoResponse = momoPaymentService.createPayment(order, request);
                checkoutService.saveMomoPaymentRequest(
                        order.getBillId(),
                        momoResponse.getOrderId(),
                        momoResponse.getRequestId(),
                        momoResponse.getPayUrl()
                );
                return "redirect:" + momoResponse.getPayUrl();
            } catch (RuntimeException exception) {
                checkoutService.markMomoPaymentFailed(order.getBillId(), "INIT_FAILED", exception.getMessage());
                redirectAttributes.addFlashAttribute("paymentError", "Không thể tạo giao dịch MoMo: " + exception.getMessage());
                return "redirect:/order-history";
            }
        }

        return "redirect:/thanks";
    }

    @GetMapping("/place-order")
    public String redirectPlaceOrderGet() {
        return "redirect:/checkout";
    }

    @GetMapping("/momo/return")
    public String handleMomoReturn(@RequestParam Map<String, String> params,
                                   RedirectAttributes redirectAttributes) {
        MomoPaymentResult result = MomoPaymentResult.fromMap(params);
        if (!momoPaymentService.isConfigured() || !momoPaymentService.isValidResultSignature(result)) {
            redirectAttributes.addFlashAttribute("paymentError", "Không xác thực được phản hồi thanh toán MoMo.");
            return "redirect:/order-history";
        }

        try {
            checkoutService.handleMomoPaymentResult(result);
        } catch (RuntimeException exception) {
            redirectAttributes.addFlashAttribute("paymentError", "Không cập nhật được giao dịch MoMo: " + exception.getMessage());
            return "redirect:/order-history";
        }
        if (result.isSuccessful()) {
            return "redirect:/thanks";
        }

        redirectAttributes.addFlashAttribute("paymentError", "Thanh toán MoMo chưa thành công: " + result.getMessage());
        return "redirect:/order-history";
    }

    @PostMapping("/momo/ipn")
    public ResponseEntity<Map<String, Object>> handleMomoIpn(@RequestBody Map<String, Object> payload) {
        MomoPaymentResult result = MomoPaymentResult.fromMap(payload);
        if (!momoPaymentService.isConfigured() || !momoPaymentService.isValidResultSignature(result)) {
            return ResponseEntity.badRequest().body(Map.of(
                    "resultCode", 97,
                    "message", "Invalid signature"
            ));
        }

        try {
            checkoutService.handleMomoPaymentResult(result);
        } catch (RuntimeException exception) {
            return ResponseEntity.badRequest().body(Map.of(
                    "resultCode", 99,
                    "message", exception.getMessage()
            ));
        }
        return ResponseEntity.ok(Map.of(
                "resultCode", 0,
                "message", "Success"
        ));
    }

    @GetMapping("/thanks")
    public String getThankYouPage(Model model) {

        return "client/cart/thanks";
    }


    @GetMapping("/order-history")
    public String getOrderHistoryPage(Model model, Authentication authentication) {
        Customer currentUser = resolveCurrentCustomer(authentication);

        List<BillInfo> orders = checkoutService.fetchOrderByUser(currentUser);
        model.addAttribute("orders", orders);

        return "client/cart/order-history";
    }

    @PostMapping("/cancel-bill/{id}")
    public String cancelOrder(@PathVariable long id, HttpServletRequest request, Authentication authentication) {
        checkoutService.cancelBill(resolveCurrentCustomer(authentication), id);

        return "redirect:/order-history";
    }

    @GetMapping("checkout/payment-info")
    public ResponseEntity<PaymentInfo> getPaymentInfo() {
        PaymentInfo paymentInfo = checkoutService.getPaymentInfo();
        return ResponseEntity.ok(paymentInfo);
    }

    @PostMapping("/api/give-feedback")
    public ResponseEntity<?> giveFeedBack(@RequestBody FeedbackRequestDto requestDto){
        feedBackService.giveFeedBack(requestDto);
        return ResponseEntity.ok("Đánh giá thành công!");
    }
    private Customer resolveCurrentCustomer(Authentication authentication) {
        if (authentication == null || !authentication.isAuthenticated()
                || "anonymousUser".equals(authentication.getName())) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Authentication required");
        }
        Customer customer = customerService.getCustomerByEmail(authentication.getName());
        if (customer == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Customer account not found");
        }
        return customer;
    }
}
