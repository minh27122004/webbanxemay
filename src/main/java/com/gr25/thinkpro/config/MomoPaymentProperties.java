package com.gr25.thinkpro.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;

@Getter
@Setter
@ConfigurationProperties(prefix = "payment.momo")
public class MomoPaymentProperties {
    private boolean enabled = true;
    private String endpoint = "https://test-payment.momo.vn/v2/gateway/api/create";
    private String partnerCode = "";
    private String accessKey = "";
    private String secretKey = "";
    private String redirectUrl = "";
    private String ipnUrl = "";
    private String requestType = "captureWallet";
    private String lang = "vi";
    private String orderInfoPrefix = "Thanh toán đơn hàng #";
}
