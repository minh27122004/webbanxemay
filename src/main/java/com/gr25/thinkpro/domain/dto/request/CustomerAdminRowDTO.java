package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class CustomerAdminRowDTO {
    private Long customerId;
    private String email;
    private String name;
    private String phone;
    private String roleName;
    private String roleLabel;
    private LocalDateTime createdDate;
    private LocalDateTime lastModifiedDate;
    private LocalDateTime lastOrderDate;
    private String createdDateLabel;
    private String lastOrderDateLabel;
    private boolean deleted;
    private Long orderCount;
    private Long totalSpent;
    private String statusKey;
    private String statusLabel;
    private String statusClass;
}
