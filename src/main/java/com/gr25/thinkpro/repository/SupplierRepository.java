package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Supplier;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface SupplierRepository extends JpaRepository<Supplier, Long> {
    Optional<Supplier> findBySupplierCodeIgnoreCase(String supplierCode);

    Optional<Supplier> findByEmailIgnoreCase(String email);

    @Query(value = "SELECT COUNT(*) FROM product_supplier WHERE supplier_id = :supplierId", nativeQuery = true)
    long countLinkedProductsBySupplierId(@Param("supplierId") Long supplierId);
}
