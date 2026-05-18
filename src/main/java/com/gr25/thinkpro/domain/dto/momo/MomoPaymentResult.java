package com.gr25.thinkpro.domain.dto.momo;

import lombok.Getter;
import lombok.Setter;

import java.util.Map;

@Getter
@Setter
public class MomoPaymentResult {
    private String partnerCode;
    private String orderId;
    private String requestId;
    private String amount;
    private String orderInfo;
    private String orderType;
    private String transId;
    private String resultCode;
    private String message;
    private String payType;
    private String responseTime;
    private String extraData;
    private String signature;

    public static MomoPaymentResult fromMap(Map<String, ?> values) {
        MomoPaymentResult result = new MomoPaymentResult();
        result.setPartnerCode(asString(values.get("partnerCode")));
        result.setOrderId(asString(values.get("orderId")));
        result.setRequestId(asString(values.get("requestId")));
        result.setAmount(asString(values.get("amount")));
        result.setOrderInfo(asString(values.get("orderInfo")));
        result.setOrderType(asString(values.get("orderType")));
        result.setTransId(asString(values.get("transId")));
        result.setResultCode(asString(values.get("resultCode")));
        result.setMessage(asString(values.get("message")));
        result.setPayType(asString(values.get("payType")));
        result.setResponseTime(asString(values.get("responseTime")));
        result.setExtraData(asString(values.get("extraData")));
        result.setSignature(asString(values.get("signature")));
        return result;
    }

    public boolean isSuccessful() {
        return "0".equals(resultCode);
    }

    private static String asString(Object value) {
        return value == null ? "" : String.valueOf(value);
    }
}
