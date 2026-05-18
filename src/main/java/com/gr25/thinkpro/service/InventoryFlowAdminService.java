package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.dto.request.InventoryFlowSummaryDTO;
import com.gr25.thinkpro.domain.dto.request.InventoryTransactionAdminDTO;
import com.gr25.thinkpro.domain.dto.request.StockIssueAdminDTO;
import com.gr25.thinkpro.domain.dto.request.StockReceiptAdminDTO;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.repository.InventoryFlowAdminRepository;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.ThreadLocalRandom;

@Service
@RequiredArgsConstructor
public class InventoryFlowAdminService {
    private static final DateTimeFormatter FLOW_CODE_FORMATTER = DateTimeFormatter.ofPattern("yyyyMMddHHmmss");
    private static final Set<String> ISSUE_TYPES = Set.of("SALE", "ADJUSTMENT");

    private final InventoryFlowAdminRepository inventoryFlowAdminRepository;
    private final JdbcTemplate jdbcTemplate;

    public List<SelectOption> getWarehouseOptions() {
        return jdbcTemplate.query("""
                        SELECT warehouse_id, warehouse_name, warehouse_code
                        FROM warehouses
                        WHERE is_active = 1
                        ORDER BY warehouse_name ASC
                        """,
                (rs, rowNum) -> new SelectOption(
                        rs.getLong("warehouse_id"),
                        rs.getString("warehouse_name"),
                        rs.getString("warehouse_code")));
    }

    public List<SelectOption> getProductOptions() {
        return jdbcTemplate.query("""
                        SELECT product_id, name, COALESCE(sku, '') AS sku
                        FROM products
                        WHERE is_deleted = 0
                          AND is_track_inventory = 1
                        ORDER BY name ASC
                        """,
                (rs, rowNum) -> new SelectOption(
                        rs.getLong("product_id"),
                        rs.getString("name"),
                        rs.getString("sku")));
    }

    public List<SelectOption> getSupplierOptions() {
        return jdbcTemplate.query("""
                        SELECT supplier_id, supplier_name, COALESCE(supplier_code, '') AS supplier_code
                        FROM suppliers
                        WHERE is_active = 1
                        ORDER BY supplier_name ASC
                        """,
                (rs, rowNum) -> new SelectOption(
                        rs.getLong("supplier_id"),
                        rs.getString("supplier_name"),
                        rs.getString("supplier_code")));
    }

    public List<SelectOption> getTransactionCreatorOptions() {
        return jdbcTemplate.query("""
                        SELECT DISTINCT c.customer_id, c.name, COALESCE(c.email, '') AS email
                        FROM inventory_transactions t
                        JOIN customers c ON t.created_by = c.customer_id
                        ORDER BY c.name ASC
                        """,
                (rs, rowNum) -> new SelectOption(
                        rs.getLong("customer_id"),
                        rs.getString("name"),
                        rs.getString("email")));
    }

    public Page<StockReceiptAdminDTO> searchReceipts(String keyword, String status, Pageable pageable) {
        return inventoryFlowAdminRepository.searchReceipts(keyword, status, pageable)
                .map(this::toStockReceiptAdminDto);
    }

    public Page<StockIssueAdminDTO> searchIssues(String keyword, String status, Pageable pageable) {
        return inventoryFlowAdminRepository.searchIssues(keyword, status, pageable)
                .map(this::toStockIssueAdminDto);
    }

    public Page<InventoryTransactionAdminDTO> searchTransactions(String keyword,
                                                                 String transactionType,
                                                                 Long warehouseId,
                                                                 Long createdById,
                                                                 String fromDate,
                                                                 String toDate,
                                                                 Pageable pageable) {
        return inventoryFlowAdminRepository.searchTransactions(
                        keyword,
                        transactionType,
                        normalizePositiveId(warehouseId),
                        normalizePositiveId(createdById),
                        normalizeText(fromDate),
                        normalizeText(toDate),
                        pageable)
                .map(this::toInventoryTransactionAdminDto);
    }

    public InventoryFlowSummaryDTO getInventoryFlowSummary() {
        return new InventoryFlowSummaryDTO(
                safeLong(inventoryFlowAdminRepository.countDraftReceipts()),
                safeLong(inventoryFlowAdminRepository.countConfirmedReceipts()),
                safeLong(inventoryFlowAdminRepository.countDraftIssues()),
                safeLong(inventoryFlowAdminRepository.countConfirmedIssues()),
                safeLong(inventoryFlowAdminRepository.countTransactions()),
                safeLong(inventoryFlowAdminRepository.sumReservedChanges()),
                safeLong(inventoryFlowAdminRepository.countTransactionsByType("RECEIPT")),
                safeLong(inventoryFlowAdminRepository.countTransactionsByType("ISSUE")),
                safeLong(inventoryFlowAdminRepository.countTransactionsByType("RESERVE")),
                safeLong(inventoryFlowAdminRepository.countTransactionsByType("RELEASE")),
                safeLong(inventoryFlowAdminRepository.countTransactionsByType("ADJUSTMENT")),
                safeLong(inventoryFlowAdminRepository.countChangedSkuToday()),
                safeLong(inventoryFlowAdminRepository.countAbnormalTransactions())
        );
    }

    @Transactional
    public void createConfirmedReceipt(long warehouseId,
                                       Long supplierId,
                                       long productId,
                                       long quantity,
                                       long unitCost,
                                       String note,
                                       Customer editor) {
        if (quantity <= 0) {
            throw new IllegalArgumentException("Số lượng nhập phải lớn hơn 0");
        }
        if (unitCost < 0) {
            throw new IllegalArgumentException("Đơn giá nhập không được âm");
        }
        requireWarehouse(warehouseId);
        requireProduct(productId);
        Long normalizedSupplierId = normalizeSupplierId(supplierId);

        ensureStockRowExists(warehouseId, productId);
        StockForUpdate stock = findStockForUpdate(warehouseId, productId)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy dòng tồn kho để nhập hàng"));

        LocalDateTime now = LocalDateTime.now();
        long afterOnHand = stock.onHandQty() + quantity;
        Long createdBy = resolveCustomerId(editor);
        String safeNote = defaultNote(note, "Nhập kho thủ công từ trang quản trị");
        long receiptId = insertStockReceipt(
                generateFlowCode("SR"),
                normalizedSupplierId,
                warehouseId,
                now,
                safeNote,
                createdBy);

        jdbcTemplate.update("""
                        INSERT INTO stock_receipt_item
                            (created_date, last_modified_date, stock_receipt_id, product_id, quantity, unit_cost, note)
                        VALUES (?, ?, ?, ?, ?, ?, ?)
                        """,
                now,
                now,
                receiptId,
                productId,
                quantity,
                unitCost,
                safeNote);

        jdbcTemplate.update("""
                        UPDATE inventory_stock
                        SET on_hand_qty = ?,
                            last_modified_date = ?
                        WHERE inventory_stock_id = ?
                        """,
                afterOnHand,
                now,
                stock.inventoryStockId());

        syncProductQuantityCache(productId);
        insertInventoryTransaction(stock, productId, "RECEIPT", "STOCK_RECEIPT", receiptId,
                quantity, afterOnHand, 0L, stock.reservedQty(), safeNote, createdBy);
    }

    @Transactional
    public void createConfirmedIssue(long warehouseId,
                                     long productId,
                                     long quantity,
                                     String issueType,
                                     String note,
                                     Customer editor) {
        if (quantity <= 0) {
            throw new IllegalArgumentException("Số lượng xuất phải lớn hơn 0");
        }
        String normalizedIssueType = normalizeIssueType(issueType);
        requireWarehouse(warehouseId);
        requireProduct(productId);

        StockForUpdate stock = findStockForUpdate(warehouseId, productId)
                .orElseThrow(() -> new IllegalArgumentException("Sản phẩm chưa có tồn kho ở kho đã chọn"));
        if (!stock.allowBackorder() && stock.availableQty() < quantity) {
            throw new IllegalArgumentException("Không đủ tồn khả dụng để xuất kho");
        }

        LocalDateTime now = LocalDateTime.now();
        long afterOnHand = stock.onHandQty() - quantity;
        Long createdBy = resolveCustomerId(editor);
        String safeNote = defaultNote(note, "Xuất kho thủ công từ trang quản trị");
        long issueId = insertStockIssue(
                generateFlowCode("SI"),
                warehouseId,
                normalizedIssueType,
                now,
                safeNote,
                createdBy);

        jdbcTemplate.update("""
                        INSERT INTO stock_issue_item
                            (created_date, last_modified_date, stock_issue_id, product_id, quantity, note)
                        VALUES (?, ?, ?, ?, ?, ?)
                        """,
                now,
                now,
                issueId,
                productId,
                quantity,
                safeNote);

        jdbcTemplate.update("""
                        UPDATE inventory_stock
                        SET on_hand_qty = ?,
                            last_modified_date = ?
                        WHERE inventory_stock_id = ?
                        """,
                afterOnHand,
                now,
                stock.inventoryStockId());

        syncProductQuantityCache(productId);
        insertInventoryTransaction(stock, productId, "ISSUE", "STOCK_ISSUE", issueId,
                -quantity, afterOnHand, 0L, stock.reservedQty(), safeNote, createdBy);
    }

    private StockReceiptAdminDTO toStockReceiptAdminDto(Object[] row) {
        String status = safeString(row[4]);
        return new StockReceiptAdminDTO(
                safeLong(row[0]),
                safeString(row[1]),
                safeString(row[2]),
                safeString(row[3]),
                status,
                mapReceiptStatusLabel(status),
                mapFlowStatusClass(status),
                safeString(row[5]),
                safeString(row[6]),
                safeLong(row[7]),
                safeLong(row[8]),
                safeString(row[9])
        );
    }

    private StockIssueAdminDTO toStockIssueAdminDto(Object[] row) {
        String issueType = safeString(row[3]);
        String status = safeString(row[4]);
        return new StockIssueAdminDTO(
                safeLong(row[0]),
                safeString(row[1]),
                safeString(row[2]),
                issueType,
                mapIssueTypeLabel(issueType),
                status,
                mapIssueStatusLabel(status),
                mapFlowStatusClass(status),
                safeLong(row[5]),
                safeString(row[6]),
                safeLong(row[7]),
                safeLong(row[8]),
                safeString(row[9])
        );
    }

    private InventoryTransactionAdminDTO toInventoryTransactionAdminDto(Object[] row) {
        String transactionType = safeString(row[7]);
        return new InventoryTransactionAdminDTO(
                safeLong(row[0]),
                safeString(row[1]),
                safeString(row[2]),
                safeString(row[3]),
                safeLong(row[4]),
                safeString(row[5]),
                safeString(row[6]),
                transactionType,
                mapTransactionTypeLabel(transactionType),
                mapTransactionTypeClass(transactionType),
                safeString(row[8]),
                safeLong(row[9]),
                safeLong(row[10]),
                safeLong(row[11]),
                safeLong(row[12]),
                safeLong(row[13]),
                safeLong(row[14]),
                safeLong(row[15]),
                normalizeTransactionNote(safeString(row[16]), transactionType, safeLong(row[9])),
                safeString(row[17])
        );
    }

    private String mapReceiptStatusLabel(String status) {
        return switch (status) {
            case "DRAFT" -> "Nháp";
            case "CONFIRMED" -> "Đã nhập";
            case "CANCELLED" -> "Đã hủy";
            default -> status;
        };
    }

    private String mapIssueStatusLabel(String status) {
        return switch (status) {
            case "DRAFT" -> "Nháp";
            case "CONFIRMED" -> "Đã xuất";
            case "CANCELLED" -> "Đã hủy";
            default -> status;
        };
    }

    private String mapIssueTypeLabel(String issueType) {
        return switch (issueType) {
            case "SALE" -> "Bán hàng";
            case "RETURN" -> "Hoàn trả";
            case "ADJUSTMENT" -> "Điều chỉnh";
            default -> issueType;
        };
    }

    private String mapTransactionTypeLabel(String transactionType) {
        return switch (transactionType) {
            case "RECEIPT" -> "Nhập kho";
            case "ISSUE" -> "Xuất kho";
            case "RESERVE" -> "Giữ chỗ";
            case "RELEASE" -> "Giải phóng";
            case "ADJUSTMENT" -> "Điều chỉnh";
            default -> transactionType;
        };
    }

    private String mapFlowStatusClass(String status) {
        return switch (status) {
            case "CONFIRMED" -> "status-success";
            case "CANCELLED" -> "status-danger";
            default -> "status-warning";
        };
    }

    private String mapTransactionTypeClass(String transactionType) {
        return switch (transactionType) {
            case "RECEIPT" -> "status-success";
            case "ISSUE" -> "status-danger";
            case "RESERVE" -> "status-warning";
            case "RELEASE" -> "status-info";
            default -> "status-muted";
        };
    }

    private void requireWarehouse(long warehouseId) {
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM warehouses WHERE warehouse_id = ? AND is_active = 1",
                Integer.class,
                warehouseId);
        if (count == null || count == 0) {
            throw new IllegalArgumentException("Kho không hợp lệ hoặc đã ngừng hoạt động");
        }
    }

    private void requireProduct(long productId) {
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM products WHERE product_id = ? AND is_deleted = 0 AND is_track_inventory = 1",
                Integer.class,
                productId);
        if (count == null || count == 0) {
            throw new IllegalArgumentException("Sản phẩm không hợp lệ hoặc không theo dõi kho");
        }
    }

    private Long normalizeSupplierId(Long supplierId) {
        if (supplierId == null || supplierId <= 0) {
            return null;
        }
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM suppliers WHERE supplier_id = ? AND is_active = 1",
                Integer.class,
                supplierId);
        if (count == null || count == 0) {
            throw new IllegalArgumentException("Nhà cung cấp không hợp lệ hoặc đã ngừng hoạt động");
        }
        return supplierId;
    }

    private Long normalizePositiveId(Long id) {
        return id == null || id <= 0 ? null : id;
    }

    private String normalizeText(String value) {
        return StringUtils.hasText(value) ? value.trim() : null;
    }

    private void ensureStockRowExists(long warehouseId, long productId) {
        Integer existingCount = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM inventory_stock WHERE warehouse_id = ? AND product_id = ?",
                Integer.class,
                warehouseId,
                productId);
        if (existingCount != null && existingCount > 0) {
            return;
        }
        try {
            jdbcTemplate.update("""
                            INSERT INTO inventory_stock
                                (created_date, last_modified_date, warehouse_id, product_id, on_hand_qty, reserved_qty,
                                 low_stock_threshold, reorder_point, is_allow_backorder)
                            VALUES (NOW(6), NOW(6), ?, ?, 0, 0, 5, 10, 0)
                            """,
                    warehouseId,
                    productId);
        } catch (DuplicateKeyException ignored) {
            // Another request created the row first. The following FOR UPDATE read will lock it.
        }
    }

    private Optional<StockForUpdate> findStockForUpdate(long warehouseId, long productId) {
        return jdbcTemplate.query("""
                        SELECT inventory_stock_id,
                               warehouse_id,
                               product_id,
                               on_hand_qty,
                               reserved_qty,
                               available_qty,
                               is_allow_backorder
                        FROM inventory_stock
                        WHERE warehouse_id = ?
                          AND product_id = ?
                        FOR UPDATE
                        """,
                (rs, rowNum) -> new StockForUpdate(
                        rs.getLong("inventory_stock_id"),
                        rs.getLong("warehouse_id"),
                        rs.getLong("product_id"),
                        rs.getLong("on_hand_qty"),
                        rs.getLong("reserved_qty"),
                        rs.getLong("available_qty"),
                        rs.getBoolean("is_allow_backorder")),
                warehouseId,
                productId)
                .stream()
                .findFirst();
    }

    private long insertStockReceipt(String receiptCode,
                                    Long supplierId,
                                    long warehouseId,
                                    LocalDateTime now,
                                    String note,
                                    Long createdBy) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement("""
                            INSERT INTO stock_receipts
                                (created_date, last_modified_date, receipt_code, supplier_id, warehouse_id,
                                 receipt_status, expected_at, confirmed_at, note, created_by)
                            VALUES (?, ?, ?, ?, ?, 'CONFIRMED', ?, ?, ?, ?)
                            """,
                    Statement.RETURN_GENERATED_KEYS);
            ps.setObject(1, now);
            ps.setObject(2, now);
            ps.setString(3, receiptCode);
            ps.setObject(4, supplierId);
            ps.setLong(5, warehouseId);
            ps.setObject(6, now);
            ps.setObject(7, now);
            ps.setString(8, note);
            ps.setObject(9, createdBy);
            return ps;
        }, keyHolder);
        return keyHolder.getKey().longValue();
    }

    private long insertStockIssue(String issueCode,
                                  long warehouseId,
                                  String issueType,
                                  LocalDateTime now,
                                  String note,
                                  Long createdBy) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement("""
                            INSERT INTO stock_issues
                                (created_date, last_modified_date, issue_code, warehouse_id, bill_id,
                                 issue_type, issue_status, confirmed_at, note, created_by)
                            VALUES (?, ?, ?, ?, NULL, ?, 'CONFIRMED', ?, ?, ?)
                            """,
                    Statement.RETURN_GENERATED_KEYS);
            ps.setObject(1, now);
            ps.setObject(2, now);
            ps.setString(3, issueCode);
            ps.setLong(4, warehouseId);
            ps.setString(5, issueType);
            ps.setObject(6, now);
            ps.setString(7, note);
            ps.setObject(8, createdBy);
            return ps;
        }, keyHolder);
        return keyHolder.getKey().longValue();
    }

    private void insertInventoryTransaction(StockForUpdate stock,
                                            long productId,
                                            String transactionType,
                                            String referenceType,
                                            long referenceId,
                                            long changeOnHand,
                                            long afterOnHand,
                                            long changeReserved,
                                            long afterReserved,
                                            String note,
                                            Long createdBy) {
        LocalDateTime now = LocalDateTime.now();
        jdbcTemplate.update("""
                        INSERT INTO inventory_transactions
                            (created_date, last_modified_date, warehouse_id, product_id, transaction_type,
                             reference_type, reference_id, before_on_hand, change_on_hand, after_on_hand,
                             before_reserved, change_reserved, after_reserved, note, created_by)
                        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                        """,
                now,
                now,
                stock.warehouseId(),
                productId,
                transactionType,
                referenceType,
                referenceId,
                stock.onHandQty(),
                changeOnHand,
                afterOnHand,
                stock.reservedQty(),
                changeReserved,
                afterReserved,
                note,
                createdBy);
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
                            last_modified_date = NOW(6)
                        WHERE product_id = ?
                        """,
                availableQty == null ? 0L : availableQty,
                productId);
    }

    private String normalizeIssueType(String issueType) {
        String normalized = safeString(issueType).trim().toUpperCase(Locale.ROOT);
        if (!ISSUE_TYPES.contains(normalized)) {
            throw new IllegalArgumentException("Loại xuất kho không hợp lệ");
        }
        return normalized;
    }

    private String generateFlowCode(String prefix) {
        return prefix + "-" + FLOW_CODE_FORMATTER.format(LocalDateTime.now())
                + "-" + ThreadLocalRandom.current().nextInt(1000, 10000);
    }

    private String defaultNote(String note, String defaultNote) {
        return StringUtils.hasText(note) ? note.trim() : defaultNote;
    }

    private String normalizeTransactionNote(String note, String transactionType, long referenceId) {
        if (!StringUtils.hasText(note)) {
            return "";
        }
        String trimmed = note.trim();
        if (trimmed.equalsIgnoreCase("Reserve stock for bill #" + referenceId)) {
            return "Giữ hàng cho đơn #" + referenceId;
        }
        if (trimmed.toLowerCase(Locale.ROOT).startsWith("reserve stock for bill #")) {
            return "Giữ hàng cho đơn #" + trimmed.replaceAll("\\D+", "");
        }
        return trimmed;
    }

    private Long resolveCustomerId(Customer customer) {
        return customer == null ? null : customer.getCustomerId();
    }

    private long safeLong(Object value) {
        if (value == null) {
            return 0L;
        }
        return ((Number) value).longValue();
    }

    private String safeString(Object value) {
        return value == null ? "" : value.toString();
    }

    private record StockForUpdate(
            long inventoryStockId,
            long warehouseId,
            long productId,
            long onHandQty,
            long reservedQty,
            long availableQty,
            boolean allowBackorder
    ) {
    }

    @Getter
    @AllArgsConstructor
    public static class SelectOption {
        private final Long id;
        private final String label;
        private final String meta;
    }
}
