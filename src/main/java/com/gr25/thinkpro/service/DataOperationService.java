package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.Category;
import com.gr25.thinkpro.domain.entity.DataJob;
import com.gr25.thinkpro.domain.entity.DataJobError;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.domain.entity.Supplier;
import com.gr25.thinkpro.repository.CategoryRepository;
import com.gr25.thinkpro.repository.DataJobErrorRepository;
import com.gr25.thinkpro.repository.DataJobRepository;
import com.gr25.thinkpro.repository.ProductRepository;
import com.gr25.thinkpro.repository.SupplierRepository;
import lombok.RequiredArgsConstructor;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.CellType;
import org.apache.poi.ss.usermodel.DataFormatter;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class DataOperationService {
    private static final DateTimeFormatter FILE_DATE_FORMAT = DateTimeFormatter.ofPattern("yyyyMMdd-HHmmss");
    private static final DataFormatter DATA_FORMATTER = new DataFormatter(Locale.US);

    private final DataJobRepository dataJobRepository;
    private final DataJobErrorRepository dataJobErrorRepository;
    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;
    private final SupplierRepository supplierRepository;
    private final JdbcTemplate jdbcTemplate;

    public Page<DataJob> getJobs(Pageable pageable) {
        return dataJobRepository.findAllByOrderByCreatedDateDesc(pageable);
    }

    public Optional<DataJob> getJob(Long jobId) {
        return dataJobRepository.findById(jobId);
    }

    public List<DataJobError> getErrors(Long jobId) {
        return dataJobErrorRepository.findByDataJobDataJobIdOrderByRowNumberAsc(jobId);
    }

    public DataJob importFile(String dataType, MultipartFile file, String username) {
        validateImportRequest(dataType, file);
        DataJob job = startJob("IMPORT", normalizeType(dataType), file.getOriginalFilename(), username);

        try (Workbook workbook = new XSSFWorkbook(file.getInputStream())) {
            Sheet sheet = workbook.getSheetAt(0);
            for (int rowIndex = 1; rowIndex <= sheet.getLastRowNum(); rowIndex++) {
                Row row = sheet.getRow(rowIndex);
                if (isBlankRow(row)) {
                    continue;
                }

                job.setTotalRows(job.getTotalRows() + 1);
                try {
                    switch (job.getDataType()) {
                        case "PRODUCT" -> importProduct(row);
                        case "SUPPLIER" -> importSupplier(row);
                        case "INVENTORY" -> importInventory(row);
                        default -> throw new IllegalArgumentException("Loại import không hợp lệ");
                    }
                    job.setSuccessRows(job.getSuccessRows() + 1);
                } catch (Exception ex) {
                    job.setErrorRows(job.getErrorRows() + 1);
                    job.addError(buildError(rowIndex + 1, resolveFieldName(ex), ex.getMessage(), row));
                }
            }

            job.setStatus(job.getErrorRows() == 0 ? "SUCCESS" : (job.getSuccessRows() > 0 ? "PARTIAL_SUCCESS" : "FAILED"));
            job.setMessage(buildImportMessage(job));
        } catch (Exception ex) {
            job.setStatus("FAILED");
            job.setMessage(shorten(ex.getMessage(), 1000));
        }

        finishJob(job);
        return dataJobRepository.save(job);
    }

    public ExportFile exportData(String dataType, String username) {
        String normalizedType = normalizeType(dataType);
        DataJob job = startJob("EXPORT", normalizedType, normalizedType.toLowerCase(Locale.ROOT) + ".xlsx", username);
        try {
            ExportFile exportFile = switch (normalizedType) {
                case "PRODUCT" -> exportProducts();
                case "ORDER" -> exportOrders();
                case "CUSTOMER" -> exportCustomers();
                case "INVENTORY" -> exportInventory();
                default -> throw new IllegalArgumentException("Loại xuất dữ liệu không hợp lệ");
            };
            job.setTotalRows(exportFile.rowCount());
            job.setSuccessRows(exportFile.rowCount());
            job.setStatus("SUCCESS");
            job.setFileName(exportFile.fileName());
            job.setMessage("Xuất dữ liệu thành công " + exportFile.rowCount() + " dòng.");
            finishJob(job);
            dataJobRepository.save(job);
            return exportFile;
        } catch (Exception ex) {
            job.setStatus("FAILED");
            job.setMessage(shorten(ex.getMessage(), 1000));
            finishJob(job);
            dataJobRepository.save(job);
            throw new IllegalStateException("Không thể xuất file: " + ex.getMessage(), ex);
        }
    }

    public ExportFile buildTemplate(String dataType) {
        String normalizedType = normalizeType(dataType);
        String[] headers = switch (normalizedType) {
            case "PRODUCT" -> new String[]{"sku", "name", "category", "description", "price", "discount", "quantity"};
            case "SUPPLIER" -> new String[]{"supplier_code", "supplier_name", "contact_name", "phone", "email", "address", "tax_code", "note", "active"};
            case "INVENTORY" -> new String[]{"warehouse_code", "product_sku", "on_hand_qty", "reserved_qty", "low_stock_threshold", "reorder_point", "allow_backorder"};
            default -> throw new IllegalArgumentException("Loại file mẫu không hợp lệ");
        };
        byte[] content = writeWorkbook("template_" + normalizedType.toLowerCase(Locale.ROOT), headers, List.of());
        return new ExportFile("template-" + normalizedType.toLowerCase(Locale.ROOT) + ".xlsx", content, 0);
    }

    public ExportFile buildErrorFile(Long jobId) {
        DataJob job = dataJobRepository.findById(jobId)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy job"));
        List<Map<String, Object>> rows = getErrors(jobId).stream()
                .map(error -> {
                    Map<String, Object> row = new LinkedHashMap<>();
                    row.put("row_number", error.getRowNumber());
                    row.put("field_name", error.getFieldName());
                    row.put("error_message", error.getErrorMessage());
                    row.put("raw_data", error.getRawData());
                    return row;
                })
                .toList();
        String[] headers = new String[]{"row_number", "field_name", "error_message", "raw_data"};
        byte[] content = writeWorkbook("errors", headers, rows);
        return new ExportFile("data-job-" + job.getDataJobId() + "-errors.xlsx", content, rows.size());
    }

    private void importProduct(Row row) {
        String sku = readString(row, 0);
        String name = requiredString(row, 1, "name");
        String categoryName = requiredString(row, 2, "category");
        String description = requiredString(row, 3, "description");
        long price = requiredLong(row, 4, "price");
        double discount = readDouble(row, 5, 0D);
        long quantity = requiredLong(row, 6, "quantity");

        if (price < 0 || quantity < 0 || discount < 0) {
            throw new IllegalArgumentException("price, discount và quantity phải lớn hơn hoặc bằng 0");
        }

        Category category = categoryRepository.findCategoryByName(categoryName);
        if (category == null) {
            category = Category.builder().name(categoryName).build();
            setAuditFields(category);
            category = categoryRepository.save(category);
        }

        Product product = findProductForImport(sku, name).orElseGet(() -> {
            Product newProduct = new Product();
            setAuditFields(newProduct);
            return newProduct;
        });
        product.setSku(blankToNull(sku));
        product.setName(name);
        product.setCategory(category);
        product.setDescription(description);
        product.setPrice(price);
        product.setDiscount(discount);
        product.setQuantity(quantity);
        product.setFinalPrice(Math.round(price - (price * discount / 100D)));
        product.setUnitName(defaultIfBlank(product.getUnitName(), "item"));
        product.setTrackInventory(true);
        product.setDeleted(false);
        product.setLastModifiedDate(LocalDateTime.now());
        Product savedProduct = productRepository.save(product);
        upsertPrimaryInventoryFromAvailable(savedProduct, quantity);
    }

    private void upsertPrimaryInventoryFromAvailable(Product product, long availableQuantity) {
        Long warehouseId = findSingleLong("""
                SELECT warehouse_id
                FROM warehouses
                WHERE is_active = 1
                ORDER BY warehouse_id ASC
                LIMIT 1
                """).orElse(null);
        if (warehouseId == null) {
            return;
        }

        Integer existingCount = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM inventory_stock WHERE warehouse_id = ? AND product_id = ?",
                Integer.class,
                warehouseId,
                product.getProductId()
        );
        if (existingCount != null && existingCount > 0) {
            jdbcTemplate.update("""
                    UPDATE inventory_stock
                    SET on_hand_qty = reserved_qty + ?,
                        last_modified_date = NOW(6)
                    WHERE warehouse_id = ? AND product_id = ?
                    """, availableQuantity, warehouseId, product.getProductId());
        } else {
            jdbcTemplate.update("""
                    INSERT INTO inventory_stock
                        (created_date, last_modified_date, warehouse_id, product_id, on_hand_qty, reserved_qty,
                         low_stock_threshold, reorder_point, is_allow_backorder)
                    VALUES (NOW(6), NOW(6), ?, ?, ?, 0, 5, 10, 0)
                    """, warehouseId, product.getProductId(), availableQuantity);
        }
    }

    private Optional<Product> findProductForImport(String sku, String name) {
        if (!isBlank(sku)) {
            Optional<Product> bySku = productRepository.findBySkuIgnoreCase(sku.trim());
            if (bySku.isPresent()) {
                return bySku;
            }
        }
        return productRepository.findByNameIgnoreCase(name.trim());
    }

    private void importSupplier(Row row) {
        String supplierCode = requiredString(row, 0, "supplier_code");
        String supplierName = requiredString(row, 1, "supplier_name");
        Supplier supplier = supplierRepository.findBySupplierCodeIgnoreCase(supplierCode)
                .orElseGet(() -> {
                    Supplier newSupplier = new Supplier();
                    setAuditFields(newSupplier);
                    return newSupplier;
                });
        supplier.setSupplierCode(supplierCode);
        supplier.setSupplierName(supplierName);
        supplier.setContactName(readString(row, 2));
        supplier.setPhone(readString(row, 3));
        supplier.setEmail(readString(row, 4));
        supplier.setAddress(readString(row, 5));
        supplier.setTaxCode(readString(row, 6));
        supplier.setNote(readString(row, 7));
        supplier.setActive(readBoolean(row, 8, true));
        supplier.setLastModifiedDate(LocalDateTime.now());
        supplierRepository.save(supplier);
    }

    private void importInventory(Row row) {
        String warehouseCode = requiredString(row, 0, "warehouse_code");
        String productSku = requiredString(row, 1, "product_sku");
        long onHandQty = requiredLong(row, 2, "on_hand_qty");
        long reservedQty = readLong(row, 3, 0L);
        long lowStockThreshold = readLong(row, 4, 5L);
        long reorderPoint = readLong(row, 5, 10L);
        boolean allowBackorder = readBoolean(row, 6, false);

        if (onHandQty < 0 || reservedQty < 0 || lowStockThreshold < 0 || reorderPoint < 0) {
            throw new IllegalArgumentException("Các cột số lượng phải lớn hơn hoặc bằng 0");
        }

        Long warehouseId = findSingleLong(
                "SELECT warehouse_id FROM warehouses WHERE LOWER(warehouse_code) = LOWER(?)",
                warehouseCode
        ).orElseThrow(() -> new IllegalArgumentException("Không tìm thấy warehouse_code: " + warehouseCode));
        Long productId = findSingleLong(
                "SELECT product_id FROM products WHERE LOWER(COALESCE(sku, '')) = LOWER(?) AND is_deleted = 0",
                productSku
        ).orElseThrow(() -> new IllegalArgumentException("Không tìm thấy product_sku: " + productSku));

        Integer existingCount = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM inventory_stock WHERE warehouse_id = ? AND product_id = ?",
                Integer.class,
                warehouseId,
                productId
        );
        if (existingCount != null && existingCount > 0) {
            jdbcTemplate.update("""
                    UPDATE inventory_stock
                    SET on_hand_qty = ?,
                        reserved_qty = ?,
                        low_stock_threshold = ?,
                        reorder_point = ?,
                        is_allow_backorder = ?,
                        last_modified_date = NOW(6)
                    WHERE warehouse_id = ? AND product_id = ?
                    """, onHandQty, reservedQty, lowStockThreshold, reorderPoint, allowBackorder, warehouseId, productId);
        } else {
            jdbcTemplate.update("""
                    INSERT INTO inventory_stock
                        (created_date, last_modified_date, warehouse_id, product_id, on_hand_qty, reserved_qty,
                         low_stock_threshold, reorder_point, is_allow_backorder)
                    VALUES (NOW(6), NOW(6), ?, ?, ?, ?, ?, ?, ?)
                    """, warehouseId, productId, onHandQty, reservedQty, lowStockThreshold, reorderPoint, allowBackorder);
        }
        jdbcTemplate.update("UPDATE products SET quantity = ?, last_modified_date = NOW(6) WHERE product_id = ?",
                onHandQty - reservedQty, productId);
    }

    private ExportFile exportOrders() {
        String[] headers = new String[]{
                "bill_id", "created_date", "status", "customer_name", "customer_email", "receiver_name",
                "receiver_phone", "receiver_address", "payment_method", "fee_ship", "total"
        };
        List<Map<String, Object>> rows = jdbcTemplate.queryForList("""
                SELECT b.bill_id,
                       b.created_date,
                       b.status,
                       COALESCE(c.name, '') AS customer_name,
                       COALESCE(c.email, '') AS customer_email,
                       COALESCE(b.receiver_name, '') AS receiver_name,
                       COALESCE(b.receiver_phone, '') AS receiver_phone,
                       COALESCE(b.receiver_address, '') AS receiver_address,
                       COALESCE(b.payment_method, '') AS payment_method,
                       b.fee_ship,
                       b.total
                FROM bills b
                LEFT JOIN customers c ON b.customer_id = c.customer_id
                ORDER BY b.created_date DESC
                """);
        byte[] content = writeWorkbook("orders", headers, rows);
        return new ExportFile("orders-" + FILE_DATE_FORMAT.format(LocalDateTime.now()) + ".xlsx", content, rows.size());
    }

    private ExportFile exportProducts() {
        String[] headers = new String[]{
                "product_id", "sku", "name", "category", "price", "discount", "final_price",
                "available_qty", "on_hand_qty", "reserved_qty", "low_stock_threshold",
                "track_inventory", "total_sales", "created_date", "last_modified_date"
        };
        List<Map<String, Object>> rows = jdbcTemplate.queryForList("""
                SELECT p.product_id,
                       COALESCE(p.sku, '') AS sku,
                       p.name,
                       COALESCE(c.name, '') AS category,
                       p.price,
                       p.discount,
                       p.final_price,
                       COALESCE(inv.available_qty, p.quantity) AS available_qty,
                       COALESCE(inv.on_hand_qty, p.quantity) AS on_hand_qty,
                       COALESCE(inv.reserved_qty, 0) AS reserved_qty,
                       COALESCE(inv.low_stock_threshold, 5) AS low_stock_threshold,
                       p.is_track_inventory AS track_inventory,
                       COALESCE(SUM(CASE WHEN b.status = 'COMPLETED' THEN bd.quantity ELSE 0 END), 0) AS total_sales,
                       p.created_date,
                       p.last_modified_date
                FROM products p
                LEFT JOIN categories c ON p.category_id = c.category_id
                LEFT JOIN (
                    SELECT product_id,
                           SUM(on_hand_qty) AS on_hand_qty,
                           SUM(reserved_qty) AS reserved_qty,
                           SUM(available_qty) AS available_qty,
                           MIN(low_stock_threshold) AS low_stock_threshold
                    FROM inventory_stock
                    GROUP BY product_id
                ) inv ON p.product_id = inv.product_id
                LEFT JOIN bill_detail bd ON p.product_id = bd.product_id
                LEFT JOIN bills b ON bd.bill_id = b.bill_id
                WHERE p.is_deleted = 0
                GROUP BY p.product_id, p.sku, p.name, c.name, p.price, p.discount, p.final_price,
                         p.quantity, inv.available_qty, inv.on_hand_qty, inv.reserved_qty, inv.low_stock_threshold,
                         p.is_track_inventory, p.created_date, p.last_modified_date
                ORDER BY p.created_date DESC
                """);
        byte[] content = writeWorkbook("products", headers, rows);
        return new ExportFile("products-" + FILE_DATE_FORMAT.format(LocalDateTime.now()) + ".xlsx", content, rows.size());
    }

    private ExportFile exportCustomers() {
        String[] headers = new String[]{"customer_id", "created_date", "name", "email", "phone", "address", "dob"};
        List<Map<String, Object>> rows = jdbcTemplate.queryForList("""
                SELECT customer_id,
                       created_date,
                       COALESCE(name, '') AS name,
                       COALESCE(email, '') AS email,
                       COALESCE(phone, '') AS phone,
                       COALESCE(address, '') AS address,
                       dob
                FROM customers
                WHERE is_deleted = 0
                ORDER BY created_date DESC
                """);
        byte[] content = writeWorkbook("customers", headers, rows);
        return new ExportFile("customers-" + FILE_DATE_FORMAT.format(LocalDateTime.now()) + ".xlsx", content, rows.size());
    }

    private ExportFile exportInventory() {
        String[] headers = new String[]{
                "warehouse_code", "warehouse_name", "product_id", "product_sku", "product_name", "category",
                "on_hand_qty", "reserved_qty", "available_qty", "low_stock_threshold", "reorder_point", "allow_backorder"
        };
        List<Map<String, Object>> rows = jdbcTemplate.queryForList("""
                SELECT w.warehouse_code,
                       w.warehouse_name,
                       p.product_id,
                       COALESCE(p.sku, '') AS product_sku,
                       p.name AS product_name,
                       COALESCE(c.name, '') AS category,
                       s.on_hand_qty,
                       s.reserved_qty,
                       s.available_qty,
                       s.low_stock_threshold,
                       s.reorder_point,
                       s.is_allow_backorder AS allow_backorder
                FROM inventory_stock s
                JOIN warehouses w ON s.warehouse_id = w.warehouse_id
                JOIN products p ON s.product_id = p.product_id
                LEFT JOIN categories c ON p.category_id = c.category_id
                WHERE p.is_deleted = 0
                ORDER BY w.warehouse_code ASC, p.name ASC
                """);
        byte[] content = writeWorkbook("inventory", headers, rows);
        return new ExportFile("inventory-" + FILE_DATE_FORMAT.format(LocalDateTime.now()) + ".xlsx", content, rows.size());
    }

    private DataJob startJob(String jobType, String dataType, String fileName, String username) {
        DataJob job = new DataJob();
        setAuditFields(job);
        job.setJobType(jobType);
        job.setDataType(dataType);
        job.setEntityName(dataType);
        job.setFileName(defaultIfBlank(fileName, dataType.toLowerCase(Locale.ROOT) + ".xlsx"));
        job.setStatus("PROCESSING");
        job.setCreatedBy(defaultIfBlank(username, "system"));
        job.setStartedAt(LocalDateTime.now());
        return dataJobRepository.save(job);
    }

    private void finishJob(DataJob job) {
        job.setFinishedAt(LocalDateTime.now());
        job.setLastModifiedDate(LocalDateTime.now());
    }

    private void validateImportRequest(String dataType, MultipartFile file) {
        normalizeType(dataType);
        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("Vui lòng chọn file Excel.");
        }
        String fileName = file.getOriginalFilename();
        if (fileName == null || !fileName.toLowerCase(Locale.ROOT).endsWith(".xlsx")) {
            throw new IllegalArgumentException("Chỉ hỗ trợ file .xlsx.");
        }
    }

    private String normalizeType(String dataType) {
        if (dataType == null) {
            throw new IllegalArgumentException("Loại dữ liệu không hợp lệ");
        }
        return dataType.trim().toUpperCase(Locale.ROOT);
    }

    private DataJobError buildError(int rowNumber, String fieldName, String message, Row row) {
        DataJobError error = new DataJobError();
        error.setRowNumber(rowNumber);
        error.setFieldName(defaultIfBlank(fieldName, "row"));
        error.setErrorMessage(shorten(defaultIfBlank(message, "Dữ liệu không hợp lệ"), 1000));
        error.setRawData(shorten(toRawData(row), 4000));
        return error;
    }

    private String resolveFieldName(Exception ex) {
        String message = ex.getMessage();
        if (message == null) {
            return "row";
        }
        int start = message.indexOf('[');
        int end = message.indexOf(']');
        if (start >= 0 && end > start) {
            return message.substring(start + 1, end);
        }
        return "row";
    }

    private String buildImportMessage(DataJob job) {
        return "Đã xử lý " + job.getTotalRows() + " dòng, thành công " + job.getSuccessRows()
                + ", lỗi " + job.getErrorRows() + ".";
    }

    private String requiredString(Row row, int cellIndex, String fieldName) {
        String value = readString(row, cellIndex);
        if (isBlank(value)) {
            throw new IllegalArgumentException("[" + fieldName + "] không được để trống");
        }
        return value.trim();
    }

    private long requiredLong(Row row, int cellIndex, String fieldName) {
        String value = readString(row, cellIndex);
        if (isBlank(value)) {
            throw new IllegalArgumentException("[" + fieldName + "] không được để trống");
        }
        try {
            return Math.round(Double.parseDouble(value.replace(",", "")));
        } catch (NumberFormatException ex) {
            throw new IllegalArgumentException("[" + fieldName + "] phải là số");
        }
    }

    private long readLong(Row row, int cellIndex, long defaultValue) {
        String value = readString(row, cellIndex);
        if (isBlank(value)) {
            return defaultValue;
        }
        return Math.round(Double.parseDouble(value.replace(",", "")));
    }

    private double readDouble(Row row, int cellIndex, double defaultValue) {
        String value = readString(row, cellIndex);
        if (isBlank(value)) {
            return defaultValue;
        }
        return Double.parseDouble(value.replace(",", ""));
    }

    private boolean readBoolean(Row row, int cellIndex, boolean defaultValue) {
        String value = readString(row, cellIndex);
        if (isBlank(value)) {
            return defaultValue;
        }
        String normalized = value.trim().toLowerCase(Locale.ROOT);
        return normalized.equals("true") || normalized.equals("1") || normalized.equals("yes") || normalized.equals("y");
    }

    private String readString(Row row, int cellIndex) {
        if (row == null) {
            return "";
        }
        Cell cell = row.getCell(cellIndex);
        if (cell == null) {
            return "";
        }
        if (cell.getCellType() == CellType.FORMULA) {
            return DATA_FORMATTER.formatCellValue(cell, cell.getSheet().getWorkbook().getCreationHelper().createFormulaEvaluator()).trim();
        }
        return DATA_FORMATTER.formatCellValue(cell).trim();
    }

    private boolean isBlankRow(Row row) {
        if (row == null) {
            return true;
        }
        for (int index = 0; index < row.getLastCellNum(); index++) {
            if (!isBlank(readString(row, index))) {
                return false;
            }
        }
        return true;
    }

    private Optional<Long> findSingleLong(String sql, Object... args) {
        List<Long> values = jdbcTemplate.query(sql, (rs, rowNum) -> rs.getLong(1), args);
        return values.stream().findFirst();
    }

    private byte[] writeWorkbook(String sheetName, String[] headers, List<Map<String, Object>> rows) {
        try (Workbook workbook = new XSSFWorkbook();
             ByteArrayOutputStream outputStream = new ByteArrayOutputStream()) {
            Sheet sheet = workbook.createSheet(sheetName);
            CellStyle headerStyle = workbook.createCellStyle();
            Font headerFont = workbook.createFont();
            headerFont.setBold(true);
            headerStyle.setFont(headerFont);

            Row headerRow = sheet.createRow(0);
            for (int index = 0; index < headers.length; index++) {
                Cell cell = headerRow.createCell(index);
                cell.setCellValue(headers[index]);
                cell.setCellStyle(headerStyle);
            }

            for (int rowIndex = 0; rowIndex < rows.size(); rowIndex++) {
                Row sheetRow = sheet.createRow(rowIndex + 1);
                Map<String, Object> row = rows.get(rowIndex);
                for (int cellIndex = 0; cellIndex < headers.length; cellIndex++) {
                    Object value = row.get(headers[cellIndex]);
                    Cell cell = sheetRow.createCell(cellIndex);
                    writeCell(cell, value);
                }
            }

            for (int index = 0; index < headers.length; index++) {
                sheet.autoSizeColumn(index);
            }
            workbook.write(outputStream);
            return outputStream.toByteArray();
        } catch (IOException ex) {
            throw new IllegalStateException("Không thể tạo file Excel", ex);
        }
    }

    private void writeCell(Cell cell, Object value) {
        if (value == null) {
            cell.setCellValue("");
            return;
        }
        if (value instanceof Number number) {
            cell.setCellValue(number.doubleValue());
            return;
        }
        if (value instanceof Boolean booleanValue) {
            cell.setCellValue(booleanValue);
            return;
        }
        cell.setCellValue(value.toString());
    }

    private String toRawData(Row row) {
        List<String> values = new ArrayList<>();
        if (row != null) {
            for (int index = 0; index < Math.max(row.getLastCellNum(), 0); index++) {
                values.add(readString(row, index));
            }
        }
        return String.join(" | ", values);
    }

    private void setAuditFields(com.gr25.thinkpro.domain.entity.common.DateAuditing entity) {
        LocalDateTime now = LocalDateTime.now();
        if (entity.getCreatedDate() == null) {
            entity.setCreatedDate(now);
        }
        entity.setLastModifiedDate(now);
    }

    private String blankToNull(String value) {
        return isBlank(value) ? null : value.trim();
    }

    private String defaultIfBlank(String value, String defaultValue) {
        return isBlank(value) ? defaultValue : value.trim();
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    private String shorten(String value, int maxLength) {
        if (value == null || value.length() <= maxLength) {
            return value;
        }
        return value.substring(0, maxLength);
    }

    public record ExportFile(String fileName, byte[] content, int rowCount) {
    }
}
