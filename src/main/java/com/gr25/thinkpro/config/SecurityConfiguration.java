package com.gr25.thinkpro.config;

import com.gr25.thinkpro.service.CustomUserDetailsService;
import jakarta.servlet.DispatcherType;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;


@Configuration
@EnableMethodSecurity(securedEnabled = true)
@RequiredArgsConstructor
public class SecurityConfiguration {


    private final CustomUserDetailsService userDetailsService;
    private final CustomSuccessHandler successHandler;

    @Value("${app.security.remember-me-key}")
    private String rememberMeKey;

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public DaoAuthenticationProvider authProvider() {
        DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider();
        authProvider.setUserDetailsService(userDetailsService);
        authProvider.setPasswordEncoder(passwordEncoder());
        return authProvider;
    }

    @Bean
    SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
                .csrf(csrf -> csrf
                        .ignoringRequestMatchers(new AntPathRequestMatcher("/momo/ipn")))
                .authorizeHttpRequests(authorize -> authorize
                        .dispatcherTypeMatchers(DispatcherType.FORWARD, DispatcherType.INCLUDE)
                        .permitAll()
                        .requestMatchers("/admin/css/**", "/admin/js/**", "/admin/vendor/**",
                                "/client/**", "/css/**", "/js/**", "/images/**", "/favicon.ico")
                        .permitAll()
                        .requestMatchers("/admin/inventory", "/admin/inventory/**")
                        .hasAnyAuthority("ROLE_ADMIN", "ADMIN_INVENTORY")
                        .requestMatchers("/admin/order", "/admin/order/**", "/admin/confirm-order", "/admin/update-bill-status",
                                "/admin/operations", "/admin/operations/**")
                        .hasAnyAuthority("ROLE_ADMIN", "ADMIN_ORDER")
                        .requestMatchers("/admin/day", "/admin/day/**", "/admin/month", "/admin/month/**",
                                "/admin/export", "/top-products", "/revenue", "/revenue2", "/api/dashboard/**")
                        .hasAnyAuthority("ROLE_ADMIN", "ADMIN_FINANCE")
                        .requestMatchers("/admin/content", "/admin/content/**", "/admin/module/content")
                        .hasAnyAuthority("ROLE_ADMIN", "ADMIN_CONTENT")
                        .requestMatchers("/admin/product", "/admin/product/**", "/admin/category", "/admin/category/**",
                                "/admin/brand", "/admin/brand/**", "/admin/supplier", "/admin/supplier/**")
                        .hasAnyAuthority("ROLE_ADMIN", "ADMIN_PRODUCT", "ADMIN_INVENTORY")
                        .requestMatchers("/admin/user", "/admin/user/**")
                        .hasAnyAuthority("ROLE_ADMIN", "ADMIN_CUSTOMER")
                        .requestMatchers("/admin", "/admin/module/**", "/admin/data-jobs/**")
                        .hasAnyAuthority("ROLE_ADMIN", "ADMIN_DASHBOARD")
                        .requestMatchers("/admin/**")
                        .hasRole("ADMIN")
                        .requestMatchers("/cart", "/checkout", "/checkout/**", "/confirm-checkout", "/place-order",
                                "/thanks", "/order-history", "/cancel-bill/**", "/api/give-feedback",
                                "/api/add-product-to-cart", "/api/cart/sum", "/delete-cart-product/**",
                                "/add-product-to-cart/**", "/client/user/**")
                        .authenticated()
                        .requestMatchers("/momo/return", "/momo/ipn")
                        .permitAll()
                        .requestMatchers("/",
                                "/login", "/register", "/error/**", "/session-expired", "/home",
                                "/products", "/product/**", "/contact", "/p/**", "/page/**",
                                "/showroom", "/forget/**", "/api/chatbot/**")
                        .permitAll()
                        .anyRequest().authenticated())
                .formLogin(form -> form
                        .loginPage("/login")
                        .successHandler(successHandler)
                        .failureUrl("/login?error")
                        .permitAll())
                .logout(logout -> logout
                        .deleteCookies("JSESSIONID").invalidateHttpSession(true)
                        .logoutSuccessUrl("/"))
                .rememberMe(remember -> remember
                        .key(rememberMeKey)
                        .tokenValiditySeconds(24 * 60 * 60)
                )
                .authenticationProvider(authProvider())
                .sessionManagement(sessionManagement -> sessionManagement
                        .sessionCreationPolicy(SessionCreationPolicy.IF_REQUIRED)
                        .invalidSessionUrl("/login")
                );
        return http.build();
    }




    @Bean
    public AuthenticationSuccessHandler authenticationSuccessHandler() {
        return (request, response, authentication) -> {
            response.sendRedirect("/");
        };
    }

    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
        return config.getAuthenticationManager();
    }

}
