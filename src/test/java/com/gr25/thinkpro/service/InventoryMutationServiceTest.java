package com.gr25.thinkpro.service;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.jdbc.core.JdbcTemplate;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.verifyNoInteractions;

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
}
