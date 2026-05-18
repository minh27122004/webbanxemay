package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class InventoryFlowSummaryDTO {
    private Long draftReceipts;
    private Long confirmedReceipts;
    private Long draftIssues;
    private Long confirmedIssues;
    private Long totalTransactions;
    private Long totalReservedChange;
    private Long receiptTransactions;
    private Long issueTransactions;
    private Long reserveTransactions;
    private Long releaseTransactions;
    private Long adjustedTransactions;
    private Long changedSkuToday;
    private Long abnormalTransactions;
}
