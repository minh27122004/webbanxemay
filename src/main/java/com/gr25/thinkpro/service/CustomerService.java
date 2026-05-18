package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.dto.request.CustomerAdminRowDTO;
import com.gr25.thinkpro.domain.dto.request.CustomerAdminSummaryDTO;
import com.gr25.thinkpro.domain.dto.request.RegisterRequestDto;
import com.gr25.thinkpro.domain.entity.Cart;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.Role;

import com.gr25.thinkpro.repository.CartRepository;
import com.gr25.thinkpro.repository.CustomerRepository;
import com.gr25.thinkpro.repository.RoleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Async;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Date;
import java.util.List;

@Service
@RequiredArgsConstructor
public class CustomerService {
    private static final DateTimeFormatter ADMIN_DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy");

    private final CustomerRepository customerRepository;
    private final PasswordEncoder passwordEncoder;
    private final CartRepository cartRepository;
    private final RoleRepository roleRepository;

    public Customer getCustomerByEmail(String email) {
        return customerRepository.findByEmail(email);
    }

    public Customer getCustomerByPhone(String phone) {
        return customerRepository.findByPhone(phone);
    }

    public List<Customer> getCustomers() {
        return customerRepository.findAll();
    }

    public Page<Customer> findCustomersByName(String name,Pageable page) {
        return this.customerRepository.findByNameContaining(name,page);
    }
    public Page<Customer> findCustomersByRoleId(Long id,Pageable page) {
        return this.customerRepository.findCustomerByRoleRoleId(id,page);
    }
    public Customer getCustomerByName(String name) {
        return this.customerRepository.findCustomerByName(name);
    }

    public Page<Customer> findCustomersByNameAndRoleId(String name, Long roleId, Pageable pageable) {
        return this.customerRepository.findCustomersByNameAndRoleRoleId(name,roleId,pageable);
    }

    public Page<Customer> searchCustomersForAdmin(String keyword, Pageable pageable) {
        return this.customerRepository.searchCustomersByKeywordAndRoleId(keyword, 2L, pageable);
    }

    public Page<CustomerAdminRowDTO> searchAdminCustomerRows(String keyword,
                                                             String roleName,
                                                             String status,
                                                             String purchaseStatus,
                                                             Pageable pageable) {
        return this.customerRepository.searchAdminCustomerRows(keyword, roleName, status, purchaseStatus, pageable)
                .map(this::toCustomerAdminRowDto);
    }

    public CustomerAdminSummaryDTO getAdminCustomerSummary(String roleName) {
        return new CustomerAdminSummaryDTO(
                safeLong(this.customerRepository.countAdminCustomersByRole(roleName)),
                safeLong(this.customerRepository.countActiveAdminCustomersByRole(roleName)),
                safeLong(this.customerRepository.countLockedAdminCustomersByRole(roleName)),
                safeLong(this.customerRepository.countPurchasedAdminCustomersByRole(roleName))
        );
    }

    public List<Role> getAdminRoleOptions() {
        return this.roleRepository.findAll(Sort.by(Sort.Direction.ASC, "roleId"));
    }

    public Customer getCustomerById(long id) {
        return customerRepository.findCustomerByCustomerId(id);
    }

    public void deleteCustomerById(long id) {
        Customer c= customerRepository.findCustomerByCustomerId(id);
        c.setPassword("a");
        customerRepository.save(c);
        this.customerRepository.deleteCustomer(id);

    }

    public Customer getCurrentCustomer() {

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication != null && authentication.isAuthenticated()) {
            String email = authentication.getName();
            return this.customerRepository.findByEmail(email);
        }
        else {
            return null;
        }
    }
    @Autowired
    private JavaMailSender mailSender;

    @Async
    public void sendEmailWithVerificationCode(String email, String verificationCode) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(email);
        message.setSubject("Mã xác thực của bạn");
        message.setText("Mã xác thực của bạn là: " + verificationCode);
        mailSender.send(message);
    }

    public Customer saveCustomer(Customer customer) {
        return this.customerRepository.save(customer);
    }

    public Customer createManagedCustomer(Customer customer, String rawPassword) {
        customer.setRole(roleRepository.findByRoleName("ROLE_USER"));
        customer.setCreatedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        customer.setLastModifiedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        customer.setPassword(passwordEncoder.encode(rawPassword));

        Customer savedCustomer = customerRepository.save(customer);

        Cart cart = new Cart();
        cart.setSum(0);
        cart.setCustomer(savedCustomer);
        cartRepository.save(cart);

        savedCustomer.setCart(cart);
        return customerRepository.save(savedCustomer);
    }

    public Customer updateManagedCustomer(long id, Customer customer) {
        Customer currentCustomer = customerRepository.findCustomerByCustomerId(id);
        currentCustomer.setEmail(customer.getEmail());
        currentCustomer.setName(customer.getName());
        currentCustomer.setPhone(customer.getPhone());
        currentCustomer.setAddress(customer.getAddress());
        currentCustomer.setDob(customer.getDob());
        return customerRepository.save(currentCustomer);
    }

    public boolean existByEmail(String email) {
        return customerRepository.existsByEmail(email);
    }

    public boolean existByPhone(String phone) {
        return customerRepository.existsByPhone(phone);
    }

    public void registerCustomer(RegisterRequestDto requestDto) {
        Customer customer = new Customer();
        customer.setEmail(requestDto.getEmail());
        customer.setPhone(requestDto.getPhone());
        customer.setName(requestDto.getName());
        customer.setRole(roleRepository.findByRoleName("ROLE_USER"));
        customer.setCreatedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        customer.setLastModifiedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        customer.setPassword(passwordEncoder.encode(requestDto.getPassword()));

        customerRepository.save(customer);

        Cart cart = new Cart();
        cart.setSum(0);
        cart.setCustomer(customer);

        cartRepository.save(cart);

        customer.setCart(cart);

        customerRepository.save(customer);
    }

    private CustomerAdminRowDTO toCustomerAdminRowDto(Object[] row) {
        boolean deleted = safeBoolean(row[7]);
        LocalDateTime createdDate = safeLocalDateTime(row[5]);
        LocalDateTime lastModifiedDate = safeLocalDateTime(row[6]);
        LocalDateTime lastOrderDate = safeLocalDateTime(row[10]);
        String roleName = safeString(row[4]);
        String statusKey = deleted ? "LOCKED" : "ACTIVE";
        return new CustomerAdminRowDTO(
                safeLong(row[0]),
                safeString(row[1]),
                safeString(row[2]),
                safeString(row[3]),
                roleName,
                toRoleLabel(roleName),
                createdDate,
                lastModifiedDate,
                lastOrderDate,
                formatDate(createdDate),
                formatDate(lastOrderDate),
                deleted,
                safeLong(row[8]),
                safeLong(row[9]),
                statusKey,
                toAccountStatusLabel(statusKey),
                toAccountStatusClass(statusKey)
        );
    }

    public String toRoleLabel(String roleName) {
        if (roleName == null || roleName.isBlank()) {
            return "Chưa phân quyền";
        }
        return switch (roleName) {
            case "ROLE_USER" -> "Khách hàng";
            case "ROLE_ADMIN" -> "Quản trị";
            case "ROLE_ORDER_ADMIN" -> "Quản lý đơn";
            case "ROLE_INVENTORY_ADMIN" -> "Quản lý kho";
            case "ROLE_CONTENT_ADMIN" -> "Quản lý nội dung";
            case "ROLE_FINANCE_ADMIN" -> "Tài chính";
            case "ROLE_PRODUCT_ADMIN" -> "Quản lý sản phẩm";
            case "ROLE_CUSTOMER_ADMIN" -> "Quản lý khách hàng";
            default -> roleName;
        };
    }

    public String toAccountStatusLabel(String status) {
        return "LOCKED".equals(status) ? "Bị khóa" : "Hoạt động";
    }

    public String toAccountStatusClass(String status) {
        return "LOCKED".equals(status) ? "status-danger" : "status-success";
    }

    private String formatDate(LocalDateTime value) {
        if (value == null) {
            return "-";
        }
        return ADMIN_DATE_FORMATTER.format(value);
    }

    private long safeLong(Object value) {
        return value == null ? 0L : ((Number) value).longValue();
    }

    private String safeString(Object value) {
        return value == null ? "" : value.toString();
    }

    private boolean safeBoolean(Object value) {
        if (value instanceof Boolean booleanValue) {
            return booleanValue;
        }
        if (value instanceof Number numberValue) {
            return numberValue.intValue() != 0;
        }
        return value != null && Boolean.parseBoolean(value.toString());
    }

    private LocalDateTime safeLocalDateTime(Object value) {
        if (value instanceof LocalDateTime localDateTime) {
            return localDateTime;
        }
        if (value instanceof Timestamp timestamp) {
            return timestamp.toLocalDateTime();
        }
        if (value instanceof java.sql.Date date) {
            return date.toLocalDate().atStartOfDay();
        }
        if (value instanceof Date date) {
            return LocalDateTime.ofInstant(date.toInstant(), ZoneId.systemDefault());
        }
        if (value instanceof LocalDate date) {
            return date.atStartOfDay();
        }
        return null;
    }
}
