package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class StockReceiptAdminDTO {
    private Long stockReceiptId;
    private String receiptCode;
    private String supplierName;
    private String warehouseName;
    private String receiptStatus;
    private String receiptStatusLabel;
    private String receiptStatusClass;
    private String expectedAt;
    private String confirmedAt;
    private Long totalItems;
    private Long totalQuantity;
    private String createdByName;
}
