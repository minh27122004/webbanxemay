package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class StockIssueAdminDTO {
    private Long stockIssueId;
    private String issueCode;
    private String warehouseName;
    private String issueType;
    private String issueTypeLabel;
    private String issueStatus;
    private String issueStatusLabel;
    private String issueStatusClass;
    private Long billId;
    private String confirmedAt;
    private Long totalItems;
    private Long totalQuantity;
    private String createdByName;
}
