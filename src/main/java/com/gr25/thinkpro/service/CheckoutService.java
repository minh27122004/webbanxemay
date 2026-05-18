package com.gr25.thinkpro.service;


import com.gr25.thinkpro.domain.dto.request.BillInfo;
import com.gr25.thinkpro.domain.dto.momo.MomoPaymentResult;
import com.gr25.thinkpro.domain.dto.request.PaymentInfo;
import com.gr25.thinkpro.domain.entity.Bill;

import com.gr25.thinkpro.domain.entity.CartDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import jakarta.servlet.http.HttpSession;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Transactional
public interface CheckoutService {
    Bill handlePlaceOrder(Customer currentUser, HttpSession session, String receiverName, String receiverAddress, String receiverPhone, String paymentMethod);

    void handleUpdateCartBeforeCheckout(List<CartDetail> cartDetails);


    List<BillInfo> fetchOrderByUser(Customer currentUser);

    void cancelBill(Customer currentUser, long orderId);

    PaymentInfo getPaymentInfo();

    void saveMomoPaymentRequest(long billId, String momoOrderId, String momoRequestId, String momoPayUrl);

    void handleMomoPaymentResult(MomoPaymentResult result);

    void markMomoPaymentFailed(long billId, String resultCode, String message);
}
