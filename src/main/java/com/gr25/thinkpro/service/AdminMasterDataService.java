package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.dto.request.BrandAdminDTO;
import com.gr25.thinkpro.domain.dto.request.BrandSummaryDTO;
import com.gr25.thinkpro.domain.dto.request.SupplierAdminDTO;
import com.gr25.thinkpro.domain.dto.request.SupplierSummaryDTO;
import com.gr25.thinkpro.domain.entity.Brand;
import com.gr25.thinkpro.domain.entity.Supplier;
import com.gr25.thinkpro.repository.BrandAdminRepository;
import com.gr25.thinkpro.repository.BrandRepository;
import com.gr25.thinkpro.repository.SupplierAdminRepository;
import com.gr25.thinkpro.repository.SupplierRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class AdminMasterDataService {
    private final SupplierAdminRepository supplierAdminRepository;
    private final BrandAdminRepository brandAdminRepository;
    private final SupplierRepository supplierRepository;
    private final BrandRepository brandRepository;

    public Page<SupplierAdminDTO> searchSuppliers(String keyword, Pageable pageable) {
        return supplierAdminRepository.searchSuppliers(keyword, pageable)
                .map(this::toSupplierAdminDto);
    }

    public SupplierSummaryDTO getSupplierSummary() {
        return new SupplierSummaryDTO(
                safeLong(supplierAdminRepository.countSuppliers()),
                safeLong(supplierAdminRepository.countActiveSuppliers()),
                safeLong(supplierAdminRepository.countLinkedProducts())
        );
    }

    public Page<BrandAdminDTO> searchBrands(String keyword, Pageable pageable) {
        return brandAdminRepository.searchBrands(keyword, pageable)
                .map(this::toBrandAdminDto);
    }

    public BrandSummaryDTO getBrandSummary() {
        return new BrandSummaryDTO(
                safeLong(brandAdminRepository.countBrands()),
                safeLong(brandAdminRepository.countActiveBrands()),
                safeLong(brandAdminRepository.countLinkedProducts())
        );
    }

    public Brand getBrandById(Long id) {
        return brandRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy thương hiệu với id " + id));
    }

    public Supplier getSupplierById(Long id) {
        return supplierRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy nhà cung cấp với id " + id));
    }

    public Optional<Brand> findBrandByName(String name) {
        return brandRepository.findByNameIgnoreCase(name);
    }

    public Optional<Brand> findBrandByCode(String code) {
        return brandRepository.findByCodeIgnoreCase(code);
    }

    public Optional<Supplier> findSupplierByCode(String supplierCode) {
        return supplierRepository.findBySupplierCodeIgnoreCase(supplierCode);
    }

    public Optional<Supplier> findSupplierByEmail(String email) {
        return supplierRepository.findByEmailIgnoreCase(email);
    }

    @Transactional
    public Brand saveBrand(Brand brand) {
        touchBrand(brand);
        return brandRepository.save(brand);
    }

    @Transactional
    public Supplier saveSupplier(Supplier supplier) {
        touchSupplier(supplier);
        return supplierRepository.save(supplier);
    }

    @Transactional(readOnly = true)
    public long countLinkedProductsForBrand(Long brandId) {
        return brandRepository.countLinkedProductsByBrandId(brandId);
    }

    @Transactional(readOnly = true)
    public long countLinkedProductsForSupplier(Long supplierId) {
        return supplierRepository.countLinkedProductsBySupplierId(supplierId);
    }

    @Transactional
    public void deleteBrandById(Long brandId) {
        brandRepository.deleteById(brandId);
    }

    @Transactional
    public void deleteSupplierById(Long supplierId) {
        supplierRepository.deleteById(supplierId);
    }

    private SupplierAdminDTO toSupplierAdminDto(Object[] row) {
        boolean active = safeBoolean(row[6]);
        return new SupplierAdminDTO(
                safeLong(row[0]),
                safeString(row[1]),
                safeString(row[2]),
                safeString(row[3]),
                safeString(row[4]),
                safeString(row[5]),
                active,
                safeLong(row[7]),
                active ? "Đang hoạt động" : "Tạm dừng",
                active ? "status-success" : "status-muted"
        );
    }

    private BrandAdminDTO toBrandAdminDto(Object[] row) {
        boolean active = safeBoolean(row[5]);
        return new BrandAdminDTO(
                safeLong(row[0]),
                safeString(row[1]),
                safeString(row[2]),
                safeString(row[3]),
                safeString(row[4]),
                active,
                safeLong(row[6]),
                active ? "Đang hoạt động" : "Tạm dừng",
                active ? "status-success" : "status-muted"
        );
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

    private void touchBrand(Brand brand) {
        LocalDateTime now = LocalDateTime.now();
        if (brand.getCreatedDate() == null) {
            brand.setCreatedDate(now);
        }
        brand.setLastModifiedDate(now);
    }

    private void touchSupplier(Supplier supplier) {
        LocalDateTime now = LocalDateTime.now();
        if (supplier.getCreatedDate() == null) {
            supplier.setCreatedDate(now);
        }
        supplier.setLastModifiedDate(now);
    }
}
