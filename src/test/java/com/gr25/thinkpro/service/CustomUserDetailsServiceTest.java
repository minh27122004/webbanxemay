package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.Role;
import com.gr25.thinkpro.repository.CustomerRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UsernameNotFoundException;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class CustomUserDetailsServiceTest {
    @Mock
    private CustomerRepository customerRepository;

    @InjectMocks
    private CustomUserDetailsService customUserDetailsService;

    @Test
    void loadUserByUsernameAddsModuleAuthoritiesForAdmin() {
        Customer admin = customer("admin@gmail.com", "ROLE_ADMIN");
        when(customerRepository.findByEmail("admin@gmail.com")).thenReturn(admin);

        UserDetails userDetails = customUserDetailsService.loadUserByUsername("admin@gmail.com");

        assertTrue(hasAuthority(userDetails, "ROLE_ADMIN"));
        assertTrue(hasAuthority(userDetails, "ADMIN_ORDER"));
        assertTrue(hasAuthority(userDetails, "ADMIN_INVENTORY"));
        assertTrue(hasAuthority(userDetails, "ADMIN_CONTENT"));
        assertTrue(hasAuthority(userDetails, "ADMIN_FINANCE"));
    }

    @Test
    void loadUserByUsernameAddsOnlyMatchingModuleForInventoryAdmin() {
        Customer inventoryAdmin = customer("stock@gmail.com", "ROLE_INVENTORY_ADMIN");
        when(customerRepository.findByEmail("stock@gmail.com")).thenReturn(inventoryAdmin);

        UserDetails userDetails = customUserDetailsService.loadUserByUsername("stock@gmail.com");

        assertTrue(hasAuthority(userDetails, "ROLE_INVENTORY_ADMIN"));
        assertTrue(hasAuthority(userDetails, "ADMIN_INVENTORY"));
    }

    @Test
    void loadUserByUsernameRejectsMissingUser() {
        when(customerRepository.findByEmail("missing@gmail.com")).thenReturn(null);

        assertThrows(UsernameNotFoundException.class,
                () -> customUserDetailsService.loadUserByUsername("missing@gmail.com"));
    }

    private Customer customer(String email, String roleName) {
        Role role = new Role();
        role.setRoleName(roleName);
        Customer customer = new Customer();
        customer.setEmail(email);
        customer.setPassword("encoded-password");
        customer.setRole(role);
        return customer;
    }

    private boolean hasAuthority(UserDetails userDetails, String authority) {
        return userDetails.getAuthorities().stream()
                .anyMatch(grantedAuthority -> authority.equals(grantedAuthority.getAuthority()));
    }
}
