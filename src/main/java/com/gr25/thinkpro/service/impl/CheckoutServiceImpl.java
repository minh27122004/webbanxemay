package com.gr25.thinkpro.service.impl;

import com.gr25.thinkpro.domain.BillStatus;
import com.gr25.thinkpro.domain.dto.momo.MomoPaymentResult;
import com.gr25.thinkpro.domain.dto.request.BillInfo;
import com.gr25.thinkpro.domain.dto.request.PaymentInfo;
import com.gr25.thinkpro.domain.dto.request.PaymentInfoResponse;
import com.gr25.thinkpro.domain.entity.*;
import com.gr25.thinkpro.repository.*;
import com.gr25.thinkpro.service.CheckoutService;
import com.gr25.thinkpro.service.InventoryMutationService;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CheckoutServiceImpl implements CheckoutService {
    private final CartRepository cartRepository;
    private final CartDetailRepository cartDetailRepository;
    private final BillRepository billRepository;
    private final BillDetailRepository billDetailRepository;
    private final InventoryMutationService inventoryMutationService;

    public void handleUpdateCartBeforeCheckout(List<CartDetail> cartDetails) {
        for (CartDetail cartDetail : cartDetails) {
            Optional<CartDetail> cdOptional = cartDetailRepository.findById(cartDetail.getId());
            if (cdOptional.isPresent()) {
                CartDetail currentCartDetail = cdOptional.get();
                Product product = currentCartDetail.getProduct();
                if (inventoryMutationService.getAvailableQuantity(product) < cartDetail.getQuantity()) {
                    throw new RuntimeException("ERROR_CHECKOUT");
                }
                currentCartDetail.setQuantity(cartDetail.getQuantity());
                cartDetailRepository.save(currentCartDetail);
            }
        }
    }


    @Override
    public List<BillInfo> fetchOrderByUser(Customer currentUser) {
        List<Bill> bills = billRepository.findByCustomer(currentUser);
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
        List<BillInfo> billInfos = new ArrayList<>();
        bills.forEach(bill -> {
            BillInfo billInfo = new BillInfo();
            billInfo.setBillDetails(bill.getBillDetails());
            billInfo.setCreatedDate(bill.getCreatedDate().format(formatter));
            billInfo.setBillId(bill.getBillId());
            billInfo.setFeeShip(bill.getFeeShip());
            billInfo.setCustomer(bill.getCustomer());
            billInfo.setTotal(bill.getTotal());
            billInfo.setPaymentMethod(bill.getPaymentMethod());
            billInfo.setStatus(bill.getStatus());
            billInfo.setReceiverName(bill.getReceiverName());
            billInfo.setReceiverPhone(bill.getReceiverPhone());
            billInfo.setReceiverAddress(bill.getReceiverAddress());
            billInfos.add(billInfo);
        });
        Collections.reverse(billInfos);
        return billInfos;
    }

    @Override
    @Transactional
    public void cancelBill(Customer currentUser, long orderId) {
        if (currentUser == null) {
            throw new IllegalArgumentException("Authentication required");
        }
        Bill bill = billRepository.findById(orderId).orElseThrow(() -> new RuntimeException("Bill not found"));
        if (bill.getCustomer() == null || bill.getCustomer().getCustomerId() != currentUser.getCustomerId()) {
            throw new IllegalArgumentException("Order does not belong to current user");
        }
        if (bill.getStatus() == BillStatus.CANCELLED) {
            return;
        }
        if (!shouldRestoreInventory(bill.getStatus())) {
            throw new IllegalStateException("Order cannot be cancelled from status " + bill.getStatus());
        }
        inventoryMutationService.releaseBillReservation(bill);
        bill.setStatus(BillStatus.CANCELLED);
        billRepository.save(bill);
    }

    @Override
    public PaymentInfo getPaymentInfo() {
        PaymentInfo paymentInfo = new PaymentInfo();
        paymentInfo.setAccountName("AN TAM HOME");
        paymentInfo.setBankId("ACB");
        paymentInfo.setAccountNo("6836811");
        paymentInfo.setDescription("KHACH HANG AN TAM HOME CHUYEN KHOAN");
        return paymentInfo;
    }


    @Transactional
    public Bill handlePlaceOrder(
            Customer user, HttpSession session,
            String receiverName, String receiverAddress, String receiverPhone, String paymentMethod) {

        // step 1: get cart by user
        Cart cart = cartRepository.findByCustomer(user);
        if (cart == null || cart.getCartDetails() == null || cart.getCartDetails().isEmpty()) {
            throw new RuntimeException("Cart is empty");
        }

        List<CartDetail> cartDetails = cart.getCartDetails();

        // create order
        Bill order = new Bill();
        order.setCustomer(user);
        order.setReceiverName(receiverName);
        order.setReceiverAddress(receiverAddress);
        order.setReceiverPhone(receiverPhone);
        order.setPaymentMethod(paymentMethod);
        order.setFeeShip(30000L);
        order.setCreatedDate(LocalDateTime.now());
        order.setLastModifiedDate(LocalDateTime.now());
        order.setStatus("MOMO".equalsIgnoreCase(paymentMethod) ? BillStatus.PAYMENT_PENDING : BillStatus.WAITING);

        long sum = 30000;
        for (CartDetail cd : cartDetails) {
            sum += getEffectivePrice(cd.getProduct()) * cd.getQuantity();
        }
        order.setTotal(sum);
        order = billRepository.save(order);

        // create orderDetail
        for (CartDetail cd : cartDetails) {
            BillDetail orderDetail = new BillDetail();
            Product product = cd.getProduct();
            orderDetail.setBill(order);
            orderDetail.setProduct(cd.getProduct());
            orderDetail.setPrice(getEffectivePrice(cd.getProduct()));
            orderDetail.setQuantity(cd.getQuantity());
            orderDetail.setCreatedDate(LocalDateTime.now());
            orderDetail.setLastModifiedDate(LocalDateTime.now());
            billDetailRepository.save(orderDetail);
            inventoryMutationService.reserveForOrder(product, cd.getQuantity(), order);

        }

        // step 2: delete cart_detail and cart
        for (CartDetail cd : cartDetails) {
            List<CartDetail> cartDetails1 = cartDetailRepository.findByProduct(cd.getProduct());
            long availableQty = inventoryMutationService.getAvailableQuantity(cd.getProduct());
            if (availableQty == 0) {
                cartDetailRepository.deleteAllById(cartDetails1.stream().map(CartDetail::getId).collect(Collectors.toList()));
            } else {
                cartDetails1.forEach(cartDetail -> {
                    if (cartDetail.getQuantity() > availableQty) {
                        cartDetail.setQuantity(availableQty);
                    }
                });
                cartDetailRepository.saveAll(cartDetails1);
            }
            cartDetailRepository.deleteById(cd.getId());
        }

   //     cartRepository.deleteById(cart.getCartId());

        // step 3 : update session
        session.setAttribute("sum", 0);
        return order;
    }

    @Override
    public void saveMomoPaymentRequest(long billId, String momoOrderId, String momoRequestId, String momoPayUrl) {
        Bill bill = billRepository.findById(billId).orElseThrow(() -> new RuntimeException("Bill not found"));
        bill.setMomoOrderId(momoOrderId);
        bill.setMomoRequestId(momoRequestId);
        bill.setMomoPayUrl(momoPayUrl);
        billRepository.save(bill);
    }

    @Override
    public void handleMomoPaymentResult(MomoPaymentResult result) {
        Bill bill = billRepository.findByMomoOrderId(result.getOrderId())
                .orElseThrow(() -> new RuntimeException("Bill not found"));
        validateMomoResult(bill, result);
        applyMomoResult(bill, result.getResultCode(), result.getMessage(), result.getTransId(), result.isSuccessful());
    }

    @Override
    public void markMomoPaymentFailed(long billId, String resultCode, String message) {
        Bill bill = billRepository.findById(billId).orElseThrow(() -> new RuntimeException("Bill not found"));
        applyMomoResult(bill, resultCode, message, null, false);
    }

    private void applyMomoResult(Bill bill, String resultCode, String message, String transId, boolean successful) {
        bill.setMomoResultCode(resultCode);
        bill.setMomoMessage(message);
        bill.setMomoTransId(transId);

        if (successful) {
            if (bill.getStatus() == BillStatus.PAYMENT_PENDING) {
                bill.setStatus(BillStatus.WAITING);
            }
            if (bill.getPaidAt() == null) {
                bill.setPaidAt(LocalDateTime.now());
            }
        } else if (bill.getStatus() == BillStatus.PAYMENT_PENDING) {
            inventoryMutationService.releaseBillReservation(bill);
            bill.setStatus(BillStatus.REJECTED);
        }

        billRepository.save(bill);
    }

    private void validateMomoResult(Bill bill, MomoPaymentResult result) {
        if (!Objects.equals(bill.getMomoRequestId(), result.getRequestId())) {
            throw new IllegalArgumentException("Invalid MoMo requestId");
        }

        try {
            long paidAmount = Long.parseLong(result.getAmount());
            if (paidAmount != bill.getTotal()) {
                throw new IllegalArgumentException("Invalid MoMo amount");
            }
        } catch (NumberFormatException exception) {
            throw new IllegalArgumentException("Invalid MoMo amount", exception);
        }
    }

    private boolean shouldRestoreInventory(BillStatus status) {
        return status == BillStatus.PAYMENT_PENDING
                || status == BillStatus.WAITING
                || status == BillStatus.CONFIRMED
                || status == BillStatus.PENDING;
    }

    private long getEffectivePrice(Product product) {
        return product.getFinalPrice() > 0 ? product.getFinalPrice() : product.getPrice();
    }
}
