package com.gr25.thinkpro.domain.dto.request;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class BrandAdminDTO {
    private Long brandId;
    private String name;
    private String code;
    private String logoUrl;
    private String description;
    private boolean active;
    private Long productCount;
    private String statusLabel;
    private String statusClass;
}
