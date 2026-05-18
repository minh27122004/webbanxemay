package com.gr25.thinkpro.domain.dto.request;

import com.gr25.thinkpro.domain.BillStatus;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class OrderStatusSummaryDTO {
    private BillStatus status;
    private String label;
    private String cssClass;
    private Long count;

    public String getStatusName() {
        return status == null ? "" : status.name();
    }
}
