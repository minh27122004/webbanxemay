package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.dto.request.InventoryStockRowDTO;
import com.gr25.thinkpro.domain.dto.request.InventorySummaryDTO;
import com.gr25.thinkpro.repository.AdminInsightRepository;
import com.gr25.thinkpro.repository.InventoryAdminRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class InventoryAdminService {
    private final InventoryAdminRepository inventoryAdminRepository;
    private final AdminInsightRepository adminInsightRepository;

    public Page<InventoryStockRowDTO> searchInventoryStocks(String keyword, String stockStatus, Long warehouseId, Pageable pageable) {
        return inventoryAdminRepository.searchInventoryStocks(keyword, stockStatus, normalizeWarehouseId(warehouseId), pageable)
                .map(this::toInventoryStockRowDto);
    }

    public InventorySummaryDTO getInventorySummary() {
        return new InventorySummaryDTO(
                safeLong(inventoryAdminRepository.countTrackedItems()),
                safeLong(inventoryAdminRepository.sumAvailableUnits()),
                safeLong(inventoryAdminRepository.sumReservedUnits()),
                safeLong(adminInsightRepository.countLowStockProducts()),
                safeLong(adminInsightRepository.countOutOfStockProducts()),
                safeLong(adminInsightRepository.countNegativeStockProducts()),
                safeLong(inventoryAdminRepository.countReorderNeededItems()),
                safeLong(inventoryAdminRepository.sumOnHandUnits())
        );
    }

    private InventoryStockRowDTO toInventoryStockRowDto(Object[] row) {
        long availableQty = safeLong(row[11]);
        long lowStockThreshold = safeLong(row[12]);
        String stockStatus = resolveStockStatus(availableQty, lowStockThreshold);
        return new InventoryStockRowDTO(
                safeLong(row[0]),
                safeLong(row[1]),
                safeString(row[2]),
                safeString(row[3]),
                safeLong(row[4]),
                safeString(row[5]),
                safeString(row[6]),
                safeString(row[7]),
                safeString(row[8]),
                safeLong(row[9]),
                safeLong(row[10]),
                availableQty,
                lowStockThreshold,
                safeLong(row[13]),
                safeBoolean(row[14]),
                stockStatus,
                toStatusLabel(stockStatus),
                toStatusClass(stockStatus)
        );
    }

    private Long normalizeWarehouseId(Long warehouseId) {
        if (warehouseId == null || warehouseId <= 0) {
            return null;
        }
        return warehouseId;
    }

    private String resolveStockStatus(long availableQty, long lowStockThreshold) {
        if (availableQty < 0) {
            return "NEGATIVE";
        }
        if (availableQty == 0) {
            return "OUT";
        }
        if (availableQty <= lowStockThreshold) {
            return "LOW";
        }
        return "HEALTHY";
    }

    private String toStatusLabel(String stockStatus) {
        return switch (stockStatus) {
            case "NEGATIVE" -> "Âm kho";
            case "OUT" -> "Hết hàng";
            case "LOW" -> "Sắp hết";
            default -> "Đang bán";
        };
    }

    private String toStatusClass(String stockStatus) {
        return switch (stockStatus) {
            case "NEGATIVE" -> "status-danger";
            case "OUT" -> "status-dark";
            case "LOW" -> "status-warning";
            default -> "status-success";
        };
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

    private boolean safeBoolean(Object value) {
        if (value instanceof Boolean booleanValue) {
            return booleanValue;
        }
        if (value instanceof Number numberValue) {
            return numberValue.intValue() != 0;
        }
        return value != null && Boolean.parseBoolean(value.toString());
    }
}
