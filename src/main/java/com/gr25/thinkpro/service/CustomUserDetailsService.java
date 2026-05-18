package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.repository.CustomerRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
public class CustomUserDetailsService implements UserDetailsService {

    private final CustomerRepository customerRepository;


    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        Customer customer = customerRepository.findByEmail(username);
        if (customer == null) {
            throw new UsernameNotFoundException("user not found");
        }
        return new User(
                customer.getEmail(),
                customer.getPassword(),
                resolveAuthorities(customer));
    }

    private List<SimpleGrantedAuthority> resolveAuthorities(Customer customer) {
        String roleName = customer.getRole().getRoleName();
        List<SimpleGrantedAuthority> authorities = new ArrayList<>();
        authorities.add(new SimpleGrantedAuthority(roleName));
        switch (roleName) {
            case "ROLE_ADMIN" -> authorities.addAll(List.of(
                    new SimpleGrantedAuthority("ADMIN_DASHBOARD"),
                    new SimpleGrantedAuthority("ADMIN_ORDER"),
                    new SimpleGrantedAuthority("ADMIN_INVENTORY"),
                    new SimpleGrantedAuthority("ADMIN_PRODUCT"),
                    new SimpleGrantedAuthority("ADMIN_CONTENT"),
                    new SimpleGrantedAuthority("ADMIN_FINANCE"),
                    new SimpleGrantedAuthority("ADMIN_CUSTOMER")
            ));
            case "ROLE_ORDER_ADMIN" -> authorities.add(new SimpleGrantedAuthority("ADMIN_ORDER"));
            case "ROLE_INVENTORY_ADMIN" -> authorities.add(new SimpleGrantedAuthority("ADMIN_INVENTORY"));
            case "ROLE_CONTENT_ADMIN" -> authorities.add(new SimpleGrantedAuthority("ADMIN_CONTENT"));
            case "ROLE_FINANCE_ADMIN" -> authorities.add(new SimpleGrantedAuthority("ADMIN_FINANCE"));
            case "ROLE_PRODUCT_ADMIN" -> authorities.add(new SimpleGrantedAuthority("ADMIN_PRODUCT"));
            case "ROLE_CUSTOMER_ADMIN" -> authorities.add(new SimpleGrantedAuthority("ADMIN_CUSTOMER"));
            default -> {
            }
        }
        return authorities;
    }

}
