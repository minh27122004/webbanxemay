package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.domain.entity.BillDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.Product;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class InventoryMutationService {
    private final JdbcTemplate jdbcTemplate;

    @Transactional
    public void reserveForOrder(Product product, long quantity, Bill bill) {
        if (!isTrackable(product) || quantity <= 0) {
            return;
        }

        StockSnapshot stock = findPrimaryStock(product.getProductId()).stream()
                .findFirst()
                .orElseGet(() -> createLegacyStockRow(product));
        reserveStock(stock, product, quantity, bill);
    }

    public long getAvailableQuantity(Product product) {
        if (product == null) {
            return 0L;
        }
        if (!product.isTrackInventory()) {
            return product.getQuantity();
        }
        Long availableQty = jdbcTemplate.queryForObject("""
                        SELECT CASE
                                   WHEN COUNT(*) = 0 THEN ?
                                   ELSE COALESCE(SUM(available_qty), 0)
                               END
                        FROM inventory_stock
                        WHERE product_id = ?
                        """,
                Long.class,
                product.getQuantity(),
                product.getProductId());
        return availableQty == null ? product.getQuantity() : availableQty;
    }

    @Transactional
    public void releaseBillReservation(Bill bill) {
        if (bill == null || bill.getBillDetails() == null) {
            return;
        }
        for (BillDetail billDetail : bill.getBillDetails()) {
            releaseReservation(billDetail.getProduct(), billDetail.getQuantity(), bill);
        }
    }

    @Transactional
    public void completeBillIssue(Bill bill) {
        if (bill == null || bill.getBillDetails() == null) {
            return;
        }
        for (BillDetail billDetail : bill.getBillDetails()) {
            issueReservedStock(billDetail.getProduct(), billDetail.getQuantity(), bill);
        }
    }

    @Transactional
    public void adjustStock(long inventoryStockId, long changeOnHand, String note, Customer editor) {
        if (changeOnHand == 0) {
            throw new IllegalArgumentException("Số lượng điều chỉnh phải khác 0");
        }
        if (!StringUtils.hasText(note)) {
            throw new IllegalArgumentException("Bắt buộc nhập lý do điều chỉnh tồn kho");
        }

        AdminStockSnapshot stock = findStockByIdForUpdate(inventoryStockId);
        long afterOnHand = stock.onHandQty() + changeOnHand;
        if (afterOnHand < stock.reservedQty()) {
            throw new IllegalArgumentException("Tồn thực sau điều chỉnh không được nhỏ hơn số lượng đang giữ chỗ");
        }

        LocalDateTime now = LocalDateTime.now();
        jdbcTemplate.update("""
                        UPDATE inventory_stock
                        SET on_hand_qty = ?,
                            last_modified_date = ?
                        WHERE inventory_stock_id = ?
                        """,
                afterOnHand,
                now,
                inventoryStockId);
        syncProductQuantityCache(stock.productId());
        jdbcTemplate.update("""
                        INSERT INTO inventory_transactions
                            (created_date, last_modified_date, warehouse_id, product_id, transaction_type,
                             reference_type, reference_id, before_on_hand, change_on_hand, after_on_hand,
                             before_reserved, change_reserved, after_reserved, note, created_by)
                        VALUES (?, ?, ?, ?, 'ADJUSTMENT', 'MANUAL_ADJUSTMENT', ?, ?, ?, ?, ?, 0, ?, ?, ?)
                        """,
                now,
                now,
                stock.warehouseId(),
                stock.productId(),
                inventoryStockId,
                stock.onHandQty(),
                changeOnHand,
                afterOnHand,
                stock.reservedQty(),
                stock.reservedQty(),
                note.trim(),
                resolveCustomerId(editor));
    }

    private void releaseReservation(Product product, long quantity, Bill bill) {
        if (!isTrackable(product) || quantity <= 0) {
            return;
        }

        findPrimaryStock(product.getProductId()).stream()
                .findFirst()
                .ifPresent(stock -> releaseStock(stock, product, quantity, bill));
    }

    private void issueReservedStock(Product product, long quantity, Bill bill) {
        if (!isTrackable(product) || quantity <= 0) {
            return;
        }

        findPrimaryStock(product.getProductId()).stream()
                .findFirst()
                .ifPresent(stock -> issueStock(stock, product, quantity, bill));
    }

    private boolean isTrackable(Product product) {
        return product != null && product.isTrackInventory();
    }

    private List<StockSnapshot> findPrimaryStock(long productId) {
        return jdbcTemplate.query("""
                        SELECT inventory_stock_id,
                               warehouse_id,
                               on_hand_qty,
                               reserved_qty,
                               available_qty,
                               is_allow_backorder
                        FROM inventory_stock
                        WHERE product_id = ?
                        ORDER BY available_qty DESC, warehouse_id ASC
                        LIMIT 1
                        """,
                (rs, rowNum) -> new StockSnapshot(
                        rs.getLong("inventory_stock_id"),
                        rs.getLong("warehouse_id"),
                        rs.getLong("on_hand_qty"),
                        rs.getLong("reserved_qty"),
                        rs.getLong("available_qty"),
                        rs.getBoolean("is_allow_backorder")
                ),
                productId);
    }

    private StockSnapshot createLegacyStockRow(Product product) {
        if (product.getQuantity() <= 0) {
            throw new IllegalArgumentException("Missing inventory stock for " + product.getName());
        }

        Long warehouseId = jdbcTemplate.query("""
                        SELECT warehouse_id
                        FROM warehouses
                        WHERE is_active = 1
                        ORDER BY warehouse_id ASC
                        LIMIT 1
                        """,
                rs -> rs.next() ? rs.getLong("warehouse_id") : null);
        if (warehouseId == null) {
            throw new IllegalArgumentException("Missing active warehouse for " + product.getName());
        }

        try {
            jdbcTemplate.update("""
                            INSERT INTO inventory_stock
                                (created_date, last_modified_date, warehouse_id, product_id, on_hand_qty, reserved_qty,
                                 low_stock_threshold, reorder_point, is_allow_backorder)
                            VALUES (NOW(6), NOW(6), ?, ?, ?, 0, 5, 10, 0)
                            """,
                    warehouseId,
                    product.getProductId(),
                    product.getQuantity());
        } catch (DuplicateKeyException ignored) {
            // Another request created the stock row first. Read it again below.
        }

        return findPrimaryStock(product.getProductId()).stream()
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Missing inventory stock for " + product.getName()));
    }

    private AdminStockSnapshot findStockByIdForUpdate(long inventoryStockId) {
        return jdbcTemplate.query("""
                        SELECT inventory_stock_id,
                               warehouse_id,
                               product_id,
                               on_hand_qty,
                               reserved_qty
                        FROM inventory_stock
                        WHERE inventory_stock_id = ?
                        FOR UPDATE
                        """,
                (rs, rowNum) -> new AdminStockSnapshot(
                        rs.getLong("inventory_stock_id"),
                        rs.getLong("warehouse_id"),
                        rs.getLong("product_id"),
                        rs.getLong("on_hand_qty"),
                        rs.getLong("reserved_qty")
                ),
                inventoryStockId)
                .stream()
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy dòng tồn kho " + inventoryStockId));
    }

    private void reserveStock(StockSnapshot stock, Product product, long quantity, Bill bill) {
        if (!stock.allowBackorder() && stock.availableQty() < quantity) {
            throw new IllegalArgumentException("Insufficient inventory stock for " + product.getName());
        }
        long afterReserved = stock.reservedQty() + quantity;
        jdbcTemplate.update("""
                        UPDATE inventory_stock
                        SET reserved_qty = ?,
                            last_modified_date = ?
                        WHERE inventory_stock_id = ?
                        """,
                afterReserved,
                LocalDateTime.now(),
                stock.inventoryStockId());
        syncProductQuantityCache(product.getProductId());
        insertTransaction(stock, product, "RESERVE", bill, 0, stock.onHandQty(), quantity, afterReserved,
                "Giữ hàng cho đơn #" + bill.getBillId());
    }

    private void releaseStock(StockSnapshot stock, Product product, long quantity, Bill bill) {
        long releasedQuantity = Math.min(quantity, stock.reservedQty());
        long afterReserved = stock.reservedQty() - releasedQuantity;
        jdbcTemplate.update("""
                        UPDATE inventory_stock
                        SET reserved_qty = ?,
                            last_modified_date = ?
                        WHERE inventory_stock_id = ?
                        """,
                afterReserved,
                LocalDateTime.now(),
                stock.inventoryStockId());
        syncProductQuantityCache(product.getProductId());
        insertTransaction(stock, product, "RELEASE", bill, 0, stock.onHandQty(), -releasedQuantity, afterReserved,
                "Hủy giữ hàng cho đơn #" + bill.getBillId());
    }

    private void issueStock(StockSnapshot stock, Product product, long quantity, Bill bill) {
        long releasedQuantity = Math.min(quantity, stock.reservedQty());
        long afterOnHand = stock.onHandQty() - quantity;
        long afterReserved = stock.reservedQty() - releasedQuantity;
        jdbcTemplate.update("""
                        UPDATE inventory_stock
                        SET on_hand_qty = ?,
                            reserved_qty = ?,
                            last_modified_date = ?
                        WHERE inventory_stock_id = ?
                        """,
                afterOnHand,
                afterReserved,
                LocalDateTime.now(),
                stock.inventoryStockId());
        syncProductQuantityCache(product.getProductId());
        insertTransaction(stock, product, "ISSUE", bill, -quantity, afterOnHand, -releasedQuantity, afterReserved,
                "Xuất hàng đã giữ cho đơn #" + bill.getBillId());
    }

    private void insertTransaction(StockSnapshot stock,
                                   Product product,
                                   String transactionType,
                                   Bill bill,
                                   long changeOnHand,
                                   long afterOnHand,
                                   long changeReserved,
                                   long afterReserved,
                                   String note) {
        jdbcTemplate.update("""
                        INSERT INTO inventory_transactions
                            (created_date, last_modified_date, warehouse_id, product_id, transaction_type,
                             reference_type, reference_id, before_on_hand, change_on_hand, after_on_hand,
                             before_reserved, change_reserved, after_reserved, note, created_by)
                        VALUES (?, ?, ?, ?, ?, 'BILL', ?, ?, ?, ?, ?, ?, ?, ?, ?)
                        """,
                LocalDateTime.now(),
                LocalDateTime.now(),
                stock.warehouseId(),
                product.getProductId(),
                transactionType,
                bill.getBillId(),
                stock.onHandQty(),
                changeOnHand,
                afterOnHand,
                stock.reservedQty(),
                changeReserved,
                afterReserved,
                note,
                resolveCustomerId(bill));
    }

    private Long resolveCustomerId(Bill bill) {
        Customer customer = bill == null ? null : bill.getCustomer();
        return customer == null ? null : customer.getCustomerId();
    }

    private Long resolveCustomerId(Customer customer) {
        return customer == null ? null : customer.getCustomerId();
    }

    private void syncProductQuantityCache(long productId) {
        Long availableQty = jdbcTemplate.queryForObject("""
                        SELECT COALESCE(SUM(available_qty), 0)
                        FROM inventory_stock
                        WHERE product_id = ?
                        """,
                Long.class,
                productId);
        jdbcTemplate.update("""
                        UPDATE products
                        SET quantity = ?,
                            last_modified_date = ?
                        WHERE product_id = ?
                        """,
                availableQty == null ? 0L : availableQty,
                LocalDateTime.now(),
                productId);
    }

    private record StockSnapshot(
            long inventoryStockId,
            long warehouseId,
            long onHandQty,
            long reservedQty,
            long availableQty,
            boolean allowBackorder
    ) {
    }

    private record AdminStockSnapshot(
            long inventoryStockId,
            long warehouseId,
            long productId,
            long onHandQty,
            long reservedQty
    ) {
    }
}
