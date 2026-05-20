package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.Product;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.jdbc.core.JdbcTemplate;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class InventoryMutationServiceTest {
    @Mock
    private JdbcTemplate jdbcTemplate;

    @InjectMocks
    private InventoryMutationService inventoryMutationService;

    @Test
    void adjustStockRejectsZeroChangeBeforeTouchingDatabase() {
        assertThrows(IllegalArgumentException.class,
                () -> inventoryMutationService.adjustStock(1L, 0L, "Kiem ke", null));

        verifyNoInteractions(jdbcTemplate);
    }

    @Test
    void adjustStockRequiresReasonBeforeTouchingDatabase() {
        assertThrows(IllegalArgumentException.class,
                () -> inventoryMutationService.adjustStock(1L, 3L, " ", null));

        verifyNoInteractions(jdbcTemplate);
    }

    @Test
    void getAvailableQuantityFallsBackToProductQuantityWhenInventoryRowIsMissing() {
        Product product = product(3L, 25L, true);
        when(jdbcTemplate.queryForObject(anyString(), eq(Long.class), eq(25L), eq(3L))).thenReturn(25L);

        long availableQuantity = inventoryMutationService.getAvailableQuantity(product);

        assertEquals(25L, availableQuantity);
    }

    @Test
    void getAvailableQuantityUsesProductQuantityWhenInventoryTrackingIsDisabled() {
        Product product = product(3L, 25L, false);

        long availableQuantity = inventoryMutationService.getAvailableQuantity(product);

        assertEquals(25L, availableQuantity);
        verifyNoInteractions(jdbcTemplate);
    }

    private Product product(long id, long quantity, boolean trackInventory) {
        Product product = new Product();
        product.setProductId(id);
        product.setQuantity(quantity);
        product.setTrackInventory(trackInventory);
        return product;
    }
}
