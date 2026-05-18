package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import org.springframework.data.repository.query.Param;

@org.springframework.stereotype.Repository
public interface InventoryAdminRepository extends Repository<Product, Long> {

    @Query(value = """
        SELECT
            s.inventory_stock_id,
            s.warehouse_id,
            w.warehouse_code,
            w.warehouse_name,
            p.product_id,
            COALESCE(p.sku, ''),
            p.name,
            COALESCE(c.name, ''),
            COALESCE(img.thumbnail_url, ''),
            s.on_hand_qty,
            s.reserved_qty,
            s.available_qty,
            s.low_stock_threshold,
            s.reorder_point,
            s.is_allow_backorder
        FROM inventory_stock s
        JOIN warehouses w ON s.warehouse_id = w.warehouse_id
        JOIN products p ON s.product_id = p.product_id
        LEFT JOIN categories c ON p.category_id = c.category_id
        LEFT JOIN (
            SELECT product_id, MIN(url) AS thumbnail_url
            FROM images
            GROUP BY product_id
        ) img ON p.product_id = img.product_id
        WHERE p.is_deleted = 0
          AND (
              :keyword IS NULL OR TRIM(:keyword) = ''
              OR LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(p.sku, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(c.name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(w.warehouse_name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
          )
          AND (:warehouseId IS NULL OR s.warehouse_id = :warehouseId)
          AND (
              :stockStatus IS NULL OR TRIM(:stockStatus) = ''
              OR (:stockStatus = 'LOW' AND s.available_qty <= s.low_stock_threshold AND s.available_qty > 0)
              OR (:stockStatus = 'OUT' AND s.available_qty = 0)
              OR (:stockStatus = 'NEGATIVE' AND s.available_qty < 0)
              OR (:stockStatus = 'HEALTHY' AND s.available_qty > s.low_stock_threshold)
          )
        ORDER BY
            CASE
                WHEN s.available_qty < 0 THEN 0
                WHEN s.available_qty = 0 THEN 1
                WHEN s.available_qty <= s.low_stock_threshold THEN 2
                ELSE 3
            END,
            s.available_qty ASC,
            p.name ASC
    """,
            countQuery = """
        SELECT COUNT(*)
        FROM inventory_stock s
        JOIN warehouses w ON s.warehouse_id = w.warehouse_id
        JOIN products p ON s.product_id = p.product_id
        LEFT JOIN categories c ON p.category_id = c.category_id
        WHERE p.is_deleted = 0
          AND (
              :keyword IS NULL OR TRIM(:keyword) = ''
              OR LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(p.sku, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(c.name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(w.warehouse_name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
          )
          AND (:warehouseId IS NULL OR s.warehouse_id = :warehouseId)
          AND (
              :stockStatus IS NULL OR TRIM(:stockStatus) = ''
              OR (:stockStatus = 'LOW' AND s.available_qty <= s.low_stock_threshold AND s.available_qty > 0)
              OR (:stockStatus = 'OUT' AND s.available_qty = 0)
              OR (:stockStatus = 'NEGATIVE' AND s.available_qty < 0)
              OR (:stockStatus = 'HEALTHY' AND s.available_qty > s.low_stock_threshold)
          )
    """,
            nativeQuery = true)
    Page<Object[]> searchInventoryStocks(@Param("keyword") String keyword,
                                         @Param("stockStatus") String stockStatus,
                                         @Param("warehouseId") Long warehouseId,
                                         Pageable pageable);

    @Query(value = "SELECT COUNT(*) FROM inventory_stock", nativeQuery = true)
    Long countTrackedItems();

    @Query(value = "SELECT COALESCE(SUM(on_hand_qty), 0) FROM inventory_stock", nativeQuery = true)
    Long sumOnHandUnits();

    @Query(value = "SELECT COALESCE(SUM(available_qty), 0) FROM inventory_stock", nativeQuery = true)
    Long sumAvailableUnits();

    @Query(value = "SELECT COALESCE(SUM(reserved_qty), 0) FROM inventory_stock", nativeQuery = true)
    Long sumReservedUnits();

    @Query(value = "SELECT COUNT(*) FROM inventory_stock WHERE available_qty <= reorder_point", nativeQuery = true)
    Long countReorderNeededItems();
}
