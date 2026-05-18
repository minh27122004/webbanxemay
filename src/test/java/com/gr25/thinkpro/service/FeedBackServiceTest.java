package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.BillStatus;
import com.gr25.thinkpro.domain.dto.request.FeedbackRequestDto;
import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.domain.entity.BillDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.FeedBack;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.repository.BillDetailRepository;
import com.gr25.thinkpro.repository.FeedBackRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class FeedBackServiceTest {
    @Mock
    private FeedBackRepository feedBackRepository;
    @Mock
    private BillDetailRepository billDetailRepository;
    @Mock
    private CustomerService customerService;

    @InjectMocks
    private FeedBackService feedBackService;

    @Test
    void giveFeedBackRejectsBillDetailOwnedByAnotherCustomer() {
        Customer currentUser = customer(1L, "Current User");
        BillDetail billDetail = billDetail(customer(2L, "Other User"), BillStatus.COMPLETED);

        when(customerService.getCurrentCustomer()).thenReturn(currentUser);
        when(billDetailRepository.findById(5L)).thenReturn(Optional.of(billDetail));

        assertThrows(IllegalArgumentException.class,
                () -> feedBackService.giveFeedBack(new FeedbackRequestDto(5L, "Ổn", 5)));

        verify(feedBackRepository, never()).save(org.mockito.ArgumentMatchers.any());
        verify(billDetailRepository, never()).save(org.mockito.ArgumentMatchers.any());
    }

    @Test
    void giveFeedBackRejectsUncompletedOrders() {
        Customer currentUser = customer(1L, "Current User");
        BillDetail billDetail = billDetail(currentUser, BillStatus.WAITING);

        when(customerService.getCurrentCustomer()).thenReturn(currentUser);
        when(billDetailRepository.findById(5L)).thenReturn(Optional.of(billDetail));

        assertThrows(IllegalArgumentException.class,
                () -> feedBackService.giveFeedBack(new FeedbackRequestDto(5L, "Ổn", 5)));

        verify(feedBackRepository, never()).save(org.mockito.ArgumentMatchers.any());
    }

    @Test
    void giveFeedBackCreatesFeedbackForCompletedOwnedOrder() {
        Customer currentUser = customer(1L, "Current User");
        BillDetail billDetail = billDetail(currentUser, BillStatus.COMPLETED);

        when(customerService.getCurrentCustomer()).thenReturn(currentUser);
        when(billDetailRepository.findById(5L)).thenReturn(Optional.of(billDetail));

        feedBackService.giveFeedBack(new FeedbackRequestDto(5L, "  Dùng tốt  ", 4));

        ArgumentCaptor<FeedBack> feedbackCaptor = ArgumentCaptor.forClass(FeedBack.class);
        verify(feedBackRepository).save(feedbackCaptor.capture());
        assertEquals("Dùng tốt", feedbackCaptor.getValue().getContent());
        assertEquals(4, feedbackCaptor.getValue().getRate());
        assertEquals("Current User", feedbackCaptor.getValue().getCreateBy());
        assertTrue(billDetail.isFeedback());
        verify(billDetailRepository).save(billDetail);
    }

    private BillDetail billDetail(Customer customer, BillStatus status) {
        Product product = new Product();
        product.setProductId(12L);
        Bill bill = new Bill();
        bill.setBillId(3L);
        bill.setCustomer(customer);
        bill.setStatus(status);
        BillDetail billDetail = new BillDetail();
        billDetail.setId(5L);
        billDetail.setBill(bill);
        billDetail.setProduct(product);
        return billDetail;
    }

    private Customer customer(long id, String name) {
        Customer customer = new Customer();
        customer.setCustomerId(id);
        customer.setName(name);
        return customer;
    }
}
