package com.gr25.thinkpro.service.impl;

import com.gr25.thinkpro.domain.entity.Cart;
import com.gr25.thinkpro.domain.entity.CartDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.repository.CartDetailRepository;
import com.gr25.thinkpro.repository.CartRepository;
import com.gr25.thinkpro.repository.CustomerRepository;
import com.gr25.thinkpro.repository.ProductRepository;
import com.gr25.thinkpro.service.InventoryMutationService;
import jakarta.servlet.http.HttpSession;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class CartServiceImplTest {
    @Mock
    private CartRepository cartRepository;
    @Mock
    private CartDetailRepository cartDetailRepository;
    @Mock
    private CustomerRepository customerRepository;
    @Mock
    private ProductRepository productRepository;
    @Mock
    private InventoryMutationService inventoryMutationService;
    @Mock
    private HttpSession session;

    @InjectMocks
    private CartServiceImpl cartService;

    @Test
    void handleRemoveCartDetailRejectsItemsOwnedByAnotherCustomer() {
        Customer currentUser = customer(1L, "user@example.com");
        Customer owner = customer(2L, "owner@example.com");
        Cart cart = new Cart();
        cart.setCartId(7L);
        cart.setCustomer(owner);
        CartDetail cartDetail = new CartDetail();
        cartDetail.setId(99L);
        cartDetail.setCart(cart);

        when(customerRepository.findByEmail("user@example.com")).thenReturn(currentUser);
        when(cartDetailRepository.findById(99L)).thenReturn(Optional.of(cartDetail));

        assertThrows(RuntimeException.class,
                () -> cartService.handleRemoveCartDetail("user@example.com", 99L, session));

        verify(cartDetailRepository, never()).deleteById(99L);
        verify(cartRepository, never()).deleteById(7L);
    }

    private Customer customer(long id, String email) {
        Customer customer = new Customer();
        customer.setCustomerId(id);
        customer.setEmail(email);
        return customer;
    }
}
