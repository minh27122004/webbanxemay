package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class FinanceExampleDto {
    private final long productId;
    private final String productName;
    private final long finalPrice;
    private final int downPaymentRate;
    private final long downPaymentAmount;
    private final int termMonths;
    private final long monthlyPaymentAmount;
}
