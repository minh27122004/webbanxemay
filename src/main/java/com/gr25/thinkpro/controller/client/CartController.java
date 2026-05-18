package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.domain.dto.request.CartRequestDto;
import com.gr25.thinkpro.domain.entity.Cart;
import com.gr25.thinkpro.domain.entity.CartDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.service.CartService;
import com.gr25.thinkpro.service.CustomerService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.server.ResponseStatusException;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequiredArgsConstructor
public class CartController {
    private final CartService cartService;
    private final CustomerService customerService;

    @PostMapping("/api/add-product-to-cart")
    public ResponseEntity<?> addProductToCart(
            @RequestBody() CartRequestDto cartRequest,
            HttpServletRequest request,
            Authentication authentication) {

        try{
            HttpSession session = request.getSession();
            String email = resolveCurrentCustomer(authentication).getEmail();
            cartService.handleAddProductToCart(email, cartRequest.getProductId(), session,
                    cartRequest.getQuantity());

            int sum = (int) session.getAttribute("sum");

            return ResponseEntity.ok().body(sum);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }
    }

    @GetMapping("/cart")
    public String getCartPage(Model model, HttpServletRequest request, Authentication authentication) {
        HttpSession session = request.getSession();
        Customer currentUser = resolveCurrentCustomer(authentication);

        Cart cart = cartService.fetchByUser(currentUser, session);

        List<CartDetail> cartDetails = cart == null ? new ArrayList<CartDetail>() : cart.getCartDetails();

        double totalPrice = 0;
        for (CartDetail cd : cartDetails) {
            Product product = cd.getProduct();
            totalPrice += getEffectivePrice(product) * cd.getQuantity();
        }

        model.addAttribute("cartDetails", cartDetails);
        model.addAttribute("totalPrice", totalPrice);

        model.addAttribute("cart", cart);

        return "client/cart/show";
    }

    private long getEffectivePrice(Product product) {
        return product.getFinalPrice() > 0 ? product.getFinalPrice() : product.getPrice();
    }
    @PostMapping("/delete-cart-product/{id}")
    public String deleteCartDetail(@PathVariable long id, HttpServletRequest request, Authentication authentication) {
        HttpSession session = request.getSession();
        cartService.handleRemoveCartDetail(resolveCurrentCustomer(authentication).getEmail(), id, session);
        return "redirect:/cart";
    }

    @PostMapping("/add-product-to-cart/{id}")
    public String addProductToCart(@PathVariable long id, HttpServletRequest request, Authentication authentication) {
        HttpSession session = request.getSession();

        long productId = id;
        String email = resolveCurrentCustomer(authentication).getEmail();

        cartService.handleAddProductToCart(email, productId, session, 1);

        return "redirect:/cart";
    }

    @GetMapping("api/cart/sum")
    public ResponseEntity<Integer> getCartSum(HttpServletRequest request, Authentication authentication) {
        HttpSession session = request.getSession();
        String email = resolveCurrentCustomer(authentication).getEmail();
        int sum = cartService.getCartSum(email, session);
        return ResponseEntity.ok().body(sum);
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
