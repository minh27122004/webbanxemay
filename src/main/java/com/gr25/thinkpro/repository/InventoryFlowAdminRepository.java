package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Bill;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import org.springframework.data.repository.query.Param;

@org.springframework.stereotype.Repository
public interface InventoryFlowAdminRepository extends Repository<Bill, Long> {

    @Query(value = """
        SELECT
            r.stock_receipt_id,
            r.receipt_code,
            COALESCE(s.supplier_name, 'Chưa gán nhà cung cấp'),
            w.warehouse_name,
            r.receipt_status,
            DATE_FORMAT(r.expected_at, '%Y-%m-%d %H:%i'),
            DATE_FORMAT(r.confirmed_at, '%Y-%m-%d %H:%i'),
            COUNT(ri.stock_receipt_item_id) AS total_items,
            COALESCE(SUM(ri.quantity), 0) AS total_quantity,
            COALESCE(c.name, 'Hệ thống')
        FROM stock_receipts r
        JOIN warehouses w ON r.warehouse_id = w.warehouse_id
        LEFT JOIN suppliers s ON r.supplier_id = s.supplier_id
        LEFT JOIN customers c ON r.created_by = c.customer_id
        LEFT JOIN stock_receipt_item ri ON r.stock_receipt_id = ri.stock_receipt_id
        WHERE (
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(r.receipt_code) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.supplier_name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(w.warehouse_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
        )
        AND (
            :status IS NULL OR TRIM(:status) = ''
            OR r.receipt_status = :status
        )
        GROUP BY
            r.stock_receipt_id, r.receipt_code, s.supplier_name, w.warehouse_name,
            r.receipt_status, r.expected_at, r.confirmed_at, c.name
        ORDER BY r.created_date DESC
    """,
            countQuery = """
        SELECT COUNT(*)
        FROM stock_receipts r
        JOIN warehouses w ON r.warehouse_id = w.warehouse_id
        LEFT JOIN suppliers s ON r.supplier_id = s.supplier_id
        WHERE (
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(r.receipt_code) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.supplier_name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(w.warehouse_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
        )
        AND (
            :status IS NULL OR TRIM(:status) = ''
            OR r.receipt_status = :status
        )
    """,
            nativeQuery = true)
    Page<Object[]> searchReceipts(@Param("keyword") String keyword,
                                  @Param("status") String status,
                                  Pageable pageable);

    @Query(value = """
        SELECT
            i.stock_issue_id,
            i.issue_code,
            w.warehouse_name,
            i.issue_type,
            i.issue_status,
            i.bill_id,
            DATE_FORMAT(i.confirmed_at, '%Y-%m-%d %H:%i'),
            COUNT(ii.stock_issue_item_id) AS total_items,
            COALESCE(SUM(ii.quantity), 0) AS total_quantity,
            COALESCE(c.name, 'Hệ thống')
        FROM stock_issues i
        JOIN warehouses w ON i.warehouse_id = w.warehouse_id
        LEFT JOIN customers c ON i.created_by = c.customer_id
        LEFT JOIN stock_issue_item ii ON i.stock_issue_id = ii.stock_issue_id
        WHERE (
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(i.issue_code) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(w.warehouse_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR CAST(COALESCE(i.bill_id, 0) AS CHAR) LIKE CONCAT('%', :keyword, '%')
        )
        AND (
            :status IS NULL OR TRIM(:status) = ''
            OR i.issue_status = :status
        )
        GROUP BY
            i.stock_issue_id, i.issue_code, w.warehouse_name, i.issue_type,
            i.issue_status, i.bill_id, i.confirmed_at, c.name
        ORDER BY i.created_date DESC
    """,
            countQuery = """
        SELECT COUNT(*)
        FROM stock_issues i
        JOIN warehouses w ON i.warehouse_id = w.warehouse_id
        WHERE (
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(i.issue_code) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(w.warehouse_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR CAST(COALESCE(i.bill_id, 0) AS CHAR) LIKE CONCAT('%', :keyword, '%')
        )
        AND (
            :status IS NULL OR TRIM(:status) = ''
            OR i.issue_status = :status
        )
    """,
            nativeQuery = true)
    Page<Object[]> searchIssues(@Param("keyword") String keyword,
                                @Param("status") String status,
                                Pageable pageable);

    @Query(value = """
        SELECT
            t.inventory_transaction_id,
            DATE_FORMAT(t.created_date, '%d/%m/%Y'),
            DATE_FORMAT(t.created_date, '%H:%i'),
            w.warehouse_name,
            p.product_id,
            p.name,
            COALESCE(p.sku, ''),
            t.transaction_type,
            COALESCE(t.reference_type, ''),
            t.reference_id,
            t.before_on_hand,
            t.change_on_hand,
            t.after_on_hand,
            t.before_reserved,
            t.change_reserved,
            t.after_reserved,
            COALESCE(t.note, ''),
            COALESCE(c.name, 'Hệ thống')
        FROM inventory_transactions t
        JOIN warehouses w ON t.warehouse_id = w.warehouse_id
        JOIN products p ON t.product_id = p.product_id
        LEFT JOIN customers c ON t.created_by = c.customer_id
        WHERE (
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(p.sku, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(w.warehouse_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(t.reference_type, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR CAST(COALESCE(t.reference_id, 0) AS CHAR) LIKE CONCAT('%', :keyword, '%')
            OR LOWER(COALESCE(c.name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
        )
        AND (
            :transactionType IS NULL OR TRIM(:transactionType) = ''
            OR t.transaction_type = :transactionType
        )
        AND (:warehouseId IS NULL OR t.warehouse_id = :warehouseId)
        AND (:createdById IS NULL OR t.created_by = :createdById)
        AND (
            :fromDate IS NULL OR TRIM(:fromDate) = ''
            OR DATE(t.created_date) >= :fromDate
        )
        AND (
            :toDate IS NULL OR TRIM(:toDate) = ''
            OR DATE(t.created_date) <= :toDate
        )
        ORDER BY t.created_date DESC
    """,
            countQuery = """
        SELECT COUNT(*)
        FROM inventory_transactions t
        JOIN warehouses w ON t.warehouse_id = w.warehouse_id
        JOIN products p ON t.product_id = p.product_id
        WHERE (
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(p.sku, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(w.warehouse_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(t.reference_type, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR CAST(COALESCE(t.reference_id, 0) AS CHAR) LIKE CONCAT('%', :keyword, '%')
        )
        AND (
            :transactionType IS NULL OR TRIM(:transactionType) = ''
            OR t.transaction_type = :transactionType
        )
        AND (:warehouseId IS NULL OR t.warehouse_id = :warehouseId)
        AND (:createdById IS NULL OR t.created_by = :createdById)
        AND (
            :fromDate IS NULL OR TRIM(:fromDate) = ''
            OR DATE(t.created_date) >= :fromDate
        )
        AND (
            :toDate IS NULL OR TRIM(:toDate) = ''
            OR DATE(t.created_date) <= :toDate
        )
    """,
            nativeQuery = true)
    Page<Object[]> searchTransactions(@Param("keyword") String keyword,
                                      @Param("transactionType") String transactionType,
                                      @Param("warehouseId") Long warehouseId,
                                      @Param("createdById") Long createdById,
                                      @Param("fromDate") String fromDate,
                                      @Param("toDate") String toDate,
                                      Pageable pageable);

    @Query(value = "SELECT COUNT(*) FROM stock_receipts WHERE receipt_status = 'DRAFT'", nativeQuery = true)
    Long countDraftReceipts();

    @Query(value = "SELECT COUNT(*) FROM stock_receipts WHERE receipt_status = 'CONFIRMED'", nativeQuery = true)
    Long countConfirmedReceipts();

    @Query(value = "SELECT COUNT(*) FROM stock_issues WHERE issue_status = 'DRAFT'", nativeQuery = true)
    Long countDraftIssues();

    @Query(value = "SELECT COUNT(*) FROM stock_issues WHERE issue_status = 'CONFIRMED'", nativeQuery = true)
    Long countConfirmedIssues();

    @Query(value = "SELECT COUNT(*) FROM inventory_transactions", nativeQuery = true)
    Long countTransactions();

    @Query(value = "SELECT COALESCE(SUM(change_reserved), 0) FROM inventory_transactions", nativeQuery = true)
    Long sumReservedChanges();

    @Query(value = "SELECT COUNT(*) FROM inventory_transactions WHERE transaction_type = ?1", nativeQuery = true)
    Long countTransactionsByType(String transactionType);

    @Query(value = "SELECT COUNT(DISTINCT product_id) FROM inventory_transactions WHERE DATE(created_date) = CURDATE()", nativeQuery = true)
    Long countChangedSkuToday();

    @Query(value = """
            SELECT COUNT(*)
            FROM inventory_transactions
            WHERE after_on_hand < 0
               OR after_reserved < 0
               OR (change_on_hand = 0 AND change_reserved = 0)
            """, nativeQuery = true)
    Long countAbnormalTransactions();
}
