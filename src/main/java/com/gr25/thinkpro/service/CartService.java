package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.Cart;
import com.gr25.thinkpro.domain.entity.Customer;
import jakarta.servlet.http.HttpSession;
import org.springframework.transaction.annotation.Transactional;

@Transactional
public interface CartService {
    void handleAddProductToCart(String email, long productId, HttpSession session, long quantity);

    Cart fetchByUser(Customer currentUser, HttpSession session);

    void handleRemoveCartDetail(String email, long cartDetailId, HttpSession session);

    int getCartSum(String email, HttpSession session);
}
