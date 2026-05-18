package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class InventoryTransactionAdminDTO {
    private Long inventoryTransactionId;
    private String createdDate;
    private String createdTime;
    private String warehouseName;
    private Long productId;
    private String productName;
    private String sku;
    private String transactionType;
    private String transactionTypeLabel;
    private String transactionTypeClass;
    private String referenceType;
    private Long referenceId;
    private Long beforeOnHand;
    private Long changeOnHand;
    private Long afterOnHand;
    private Long beforeReserved;
    private Long changeReserved;
    private Long afterReserved;
    private String note;
    private String createdByName;
}
