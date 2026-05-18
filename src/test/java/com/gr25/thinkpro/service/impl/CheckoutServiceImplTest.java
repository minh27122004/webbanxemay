package com.gr25.thinkpro.service.impl;

import com.gr25.thinkpro.domain.BillStatus;
import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.repository.BillDetailRepository;
import com.gr25.thinkpro.repository.BillRepository;
import com.gr25.thinkpro.repository.CartDetailRepository;
import com.gr25.thinkpro.repository.CartRepository;
import com.gr25.thinkpro.service.InventoryMutationService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class CheckoutServiceImplTest {
    @Mock
    private CartRepository cartRepository;
    @Mock
    private CartDetailRepository cartDetailRepository;
    @Mock
    private BillRepository billRepository;
    @Mock
    private BillDetailRepository billDetailRepository;
    @Mock
    private InventoryMutationService inventoryMutationService;

    @InjectMocks
    private CheckoutServiceImpl checkoutService;

    @Test
    void cancelBillRejectsOrdersOwnedByAnotherCustomer() {
        Customer currentUser = customer(1L);
        Bill bill = bill(10L, customer(2L), BillStatus.WAITING);
        when(billRepository.findById(10L)).thenReturn(Optional.of(bill));

        assertThrows(IllegalArgumentException.class, () -> checkoutService.cancelBill(currentUser, 10L));

        verifyNoInteractions(inventoryMutationService);
        verify(billRepository, never()).save(bill);
    }

    @Test
    void cancelBillReleasesReservationForOwnedOrder() {
        Customer currentUser = customer(1L);
        Bill bill = bill(10L, currentUser, BillStatus.WAITING);
        when(billRepository.findById(10L)).thenReturn(Optional.of(bill));

        checkoutService.cancelBill(currentUser, 10L);

        assertEquals(BillStatus.CANCELLED, bill.getStatus());
        verify(inventoryMutationService).releaseBillReservation(bill);
        verify(billRepository).save(bill);
    }

    private Customer customer(long id) {
        Customer customer = new Customer();
        customer.setCustomerId(id);
        return customer;
    }

    private Bill bill(long id, Customer customer, BillStatus status) {
        Bill bill = new Bill();
        bill.setBillId(id);
        bill.setCustomer(customer);
        bill.setStatus(status);
        return bill;
    }
}
