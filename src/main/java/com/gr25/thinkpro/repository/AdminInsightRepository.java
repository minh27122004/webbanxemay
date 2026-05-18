package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Bill;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;

@org.springframework.stereotype.Repository
public interface AdminInsightRepository extends Repository<Bill, Long> {

    @Query(value = """
        SELECT COUNT(*)
        FROM inventory_stock
        WHERE available_qty <= low_stock_threshold
          AND available_qty > 0
    """, nativeQuery = true)
    Long countLowStockProducts();

    @Query(value = "SELECT COUNT(*) FROM inventory_stock WHERE available_qty = 0", nativeQuery = true)
    Long countOutOfStockProducts();

    @Query(value = "SELECT COUNT(*) FROM inventory_stock WHERE available_qty < 0", nativeQuery = true)
    Long countNegativeStockProducts();
}
