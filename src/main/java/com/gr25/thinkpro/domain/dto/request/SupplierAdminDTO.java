package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class SupplierAdminDTO {
    private Long supplierId;
    private String supplierCode;
    private String supplierName;
    private String contactName;
    private String phone;
    private String email;
    private boolean active;
    private Long productCount;
    private String statusLabel;
    private String statusClass;
}
