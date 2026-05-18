package com.gr25.thinkpro.service;

import com.gr25.thinkpro.config.MomoPaymentProperties;
import com.gr25.thinkpro.domain.dto.momo.MomoCreatePaymentRequest;
import com.gr25.thinkpro.domain.dto.momo.MomoCreatePaymentResponse;
import com.gr25.thinkpro.domain.dto.momo.MomoPaymentResult;
import com.gr25.thinkpro.domain.entity.Bill;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;

@Service
@RequiredArgsConstructor
public class MomoPaymentService {
    private static final String HMAC_SHA256 = "HmacSHA256";

    private final MomoPaymentProperties properties;
    private final RestClient restClient = RestClient.create();

    public boolean isConfigured() {
        return properties.isEnabled()
                && StringUtils.hasText(properties.getPartnerCode())
                && StringUtils.hasText(properties.getAccessKey())
                && StringUtils.hasText(properties.getSecretKey());
    }

    public MomoCreatePaymentResponse createPayment(Bill bill, HttpServletRequest request) {
        if (!isConfigured()) {
            throw new IllegalStateException("Chưa cấu hình payment.momo partnerCode/accessKey/secretKey");
        }

        String orderId = "TP" + bill.getBillId() + "-" + System.currentTimeMillis();
        String requestId = orderId;
        String amount = String.valueOf(bill.getTotal());
        String extraData = "";
        String orderInfo = properties.getOrderInfoPrefix() + bill.getBillId();
        String redirectUrl = resolveCallbackUrl(request, properties.getRedirectUrl(), "/momo/return");
        String ipnUrl = resolveCallbackUrl(request, properties.getIpnUrl(), "/momo/ipn");

        String rawSignature = "accessKey=" + properties.getAccessKey()
                + "&amount=" + amount
                + "&extraData=" + extraData
                + "&ipnUrl=" + ipnUrl
                + "&orderId=" + orderId
                + "&orderInfo=" + orderInfo
                + "&partnerCode=" + properties.getPartnerCode()
                + "&redirectUrl=" + redirectUrl
                + "&requestId=" + requestId
                + "&requestType=" + properties.getRequestType();

        String signature = sign(rawSignature);
        MomoCreatePaymentRequest paymentRequest = new MomoCreatePaymentRequest(
                properties.getPartnerCode(),
                properties.getAccessKey(),
                requestId,
                bill.getTotal(),
                orderId,
                orderInfo,
                redirectUrl,
                ipnUrl,
                extraData,
                properties.getRequestType(),
                signature,
                properties.getLang()
        );

        try {
            MomoCreatePaymentResponse response = restClient.post()
                    .uri(properties.getEndpoint())
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(paymentRequest)
                    .retrieve()
                    .body(MomoCreatePaymentResponse.class);

            if (response == null) {
                throw new IllegalStateException("MoMo không trả về dữ liệu thanh toán");
            }
            if (response.getResultCode() != 0) {
                throw new IllegalStateException("MoMo từ chối tạo thanh toán: " + response.getMessage());
            }
            if (!StringUtils.hasText(response.getPayUrl())) {
                throw new IllegalStateException("MoMo không trả về payUrl");
            }

            if (!StringUtils.hasText(response.getOrderId())) {
                response.setOrderId(orderId);
            }
            if (!StringUtils.hasText(response.getRequestId())) {
                response.setRequestId(requestId);
            }

            return response;
        } catch (RestClientException exception) {
            throw new IllegalStateException("Không gọi được cổng thanh toán MoMo", exception);
        }
    }

    public boolean isValidResultSignature(MomoPaymentResult result) {
        if (!properties.getPartnerCode().equals(result.getPartnerCode())) {
            return false;
        }

        String rawSignature = "accessKey=" + properties.getAccessKey()
                + "&amount=" + result.getAmount()
                + "&extraData=" + result.getExtraData()
                + "&message=" + result.getMessage()
                + "&orderId=" + result.getOrderId()
                + "&orderInfo=" + result.getOrderInfo()
                + "&orderType=" + result.getOrderType()
                + "&partnerCode=" + result.getPartnerCode()
                + "&payType=" + result.getPayType()
                + "&requestId=" + result.getRequestId()
                + "&responseTime=" + result.getResponseTime()
                + "&resultCode=" + result.getResultCode()
                + "&transId=" + result.getTransId();

        return StringUtils.hasText(result.getSignature())
                && result.getSignature().equalsIgnoreCase(sign(rawSignature));
    }

    private String resolveCallbackUrl(HttpServletRequest request, String configuredUrl, String path) {
        if (StringUtils.hasText(configuredUrl)) {
            return configuredUrl;
        }

        String scheme = firstHeader(request, "X-Forwarded-Proto", request.getScheme());
        String host = firstHeader(request, "X-Forwarded-Host", request.getServerName());
        if (!host.contains(":")) {
            int port = request.getServerPort();
            boolean defaultPort = ("http".equalsIgnoreCase(scheme) && port == 80)
                    || ("https".equalsIgnoreCase(scheme) && port == 443);
            if (!defaultPort) {
                host = host + ":" + port;
            }
        }
        return scheme + "://" + host + path;
    }

    private String firstHeader(HttpServletRequest request, String headerName, String defaultValue) {
        String value = request.getHeader(headerName);
        return StringUtils.hasText(value) ? value.split(",")[0].trim() : defaultValue;
    }

    private String sign(String rawData) {
        try {
            SecretKeySpec secretKeySpec = new SecretKeySpec(
                    properties.getSecretKey().getBytes(StandardCharsets.UTF_8),
                    HMAC_SHA256
            );
            Mac mac = Mac.getInstance(HMAC_SHA256);
            mac.init(secretKeySpec);
            byte[] rawHmac = mac.doFinal(rawData.getBytes(StandardCharsets.UTF_8));
            return toHex(rawHmac);
        } catch (NoSuchAlgorithmException | InvalidKeyException exception) {
            throw new IllegalStateException("Không thể ký dữ liệu MoMo", exception);
        }
    }

    private String toHex(byte[] bytes) {
        StringBuilder result = new StringBuilder(bytes.length * 2);
        for (byte b : bytes) {
            result.append(String.format("%02x", b));
        }
        return result.toString();
    }
}
