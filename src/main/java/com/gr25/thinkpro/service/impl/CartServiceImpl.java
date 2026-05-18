package com.gr25.thinkpro.service.impl;

import com.gr25.thinkpro.domain.entity.Cart;
import com.gr25.thinkpro.domain.entity.CartDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.repository.CartDetailRepository;
import com.gr25.thinkpro.repository.CartRepository;
import com.gr25.thinkpro.repository.CustomerRepository;
import com.gr25.thinkpro.repository.ProductRepository;
import com.gr25.thinkpro.service.CartService;
import com.gr25.thinkpro.service.InventoryMutationService;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class CartServiceImpl implements CartService {
    private final CartRepository cartRepository;
    private final CartDetailRepository cartDetailRepository;
    private final CustomerRepository customerRepository;
    private final ProductRepository productRepository;
    private final InventoryMutationService inventoryMutationService;

    public void handleAddProductToCart(String email, long productId, HttpSession session, long quantity) {
        if (quantity <= 0) {
            throw new RuntimeException("ERROR_CART");
        }

        Customer user = customerRepository.findByEmail(email);
        if (user != null) {
            // check user đã có Cart chưa ? nếu chưa -> tạo mới
            Cart cart = cartRepository.findByCustomer(user);

            if (cart == null) {
                // tạo mới cart
                Cart otherCart = new Cart();
                otherCart.setCustomer(user);
                otherCart.setSum(0);

                cart = cartRepository.save(otherCart);
            }

            // save cart_detail
            // tìm product by id

            Optional<Product> productOptional = productRepository.findById(productId);
            if (productOptional.isPresent()) {
                Product realProduct = productOptional.get();
                long availableQty = inventoryMutationService.getAvailableQuantity(realProduct);

                // check sản phẩm đã từng được thêm vào giỏ hàng trước đây chưa ?
                CartDetail oldDetail = cartDetailRepository.findByCartAndProduct(cart, realProduct);
                //
                if (oldDetail == null) {
                    CartDetail cd = new CartDetail();
                    cd.setCart(cart);
                    cd.setProduct(realProduct);

                    if(quantity <= availableQty) {
                        cd.setQuantity(quantity);
                    } else {
                        throw new RuntimeException("ERROR_CART");
                    }

                    cd.setCreatedDate(LocalDateTime.now());
                    cd.setLastModifiedDate(LocalDateTime.now());
                    cartDetailRepository.save(cd);

                    // update cart (sum);
                    int s = cart.getSum() + 1;
                    cart.setSum(s);
                    cartRepository.save(cart);
                    session.setAttribute("sum", s);
                } else {

                    long newQuantity = oldDetail.getQuantity() + quantity;
                    if(newQuantity <= availableQty) {
                        oldDetail.setQuantity(newQuantity);
                    }
                    else {
                        throw new RuntimeException("ERROR_CART");
                    }

                    cartDetailRepository.save(oldDetail);
                }

            }

        }
    }

    public Cart fetchByUser(Customer user, HttpSession session) {
        Cart cart = cartRepository.findByCustomer(user);
        session.setAttribute("sum", cart == null ? 0 : cart.getCartDetails().size());
        return cart;
    }

    public void handleRemoveCartDetail(String email, long cartDetailId, HttpSession session) {
        Customer user = customerRepository.findByEmail(email);
        if (user == null) {
            throw new RuntimeException("Authentication required");
        }
        Optional<CartDetail> cartDetailOptional = cartDetailRepository.findById(cartDetailId);
        if (cartDetailOptional.isPresent()) {
            CartDetail cartDetail = cartDetailOptional.get();

            Cart currentCart = cartDetail.getCart();
            if (currentCart == null || currentCart.getCustomer() == null
                    || currentCart.getCustomer().getCustomerId() != user.getCustomerId()) {
                throw new RuntimeException("Cart item does not belong to current user");
            }
            // delete cart-detail
            cartDetailRepository.deleteById(cartDetailId);

            // update cart
            if (currentCart.getSum() > 1) {
                // update current cart
                int s = currentCart.getSum() - 1;
                currentCart.setSum(s);
                session.setAttribute("sum", s);
                cartRepository.save(currentCart);
            } else {
                // delete cart (sum = 1)
                cartRepository.deleteById(currentCart.getCartId());
                session.setAttribute("sum", 0);
            }
        }
    }

    @Override
    public int getCartSum(String email, HttpSession session) {
        Customer user = customerRepository.findByEmail(email);
        Cart cart = cartRepository.findByCustomer(user);
        int sum = cart == null ? 0 : cart.getCartDetails().size();
        session.setAttribute("sum", sum);
        return sum;
    }
}
