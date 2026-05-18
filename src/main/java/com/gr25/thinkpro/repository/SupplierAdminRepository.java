package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import org.springframework.data.repository.query.Param;

@org.springframework.stereotype.Repository
public interface SupplierAdminRepository extends Repository<Product, Long> {

    @Query(value = """
        SELECT
            s.supplier_id,
            s.supplier_code,
            s.supplier_name,
            COALESCE(s.contact_name, ''),
            COALESCE(s.phone, ''),
            COALESCE(s.email, ''),
            s.is_active,
            COUNT(ps.product_supplier_id) AS product_count
        FROM suppliers s
        LEFT JOIN product_supplier ps ON s.supplier_id = ps.supplier_id
        WHERE
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(s.supplier_code) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(s.supplier_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.contact_name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.email, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.phone, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
        GROUP BY
            s.supplier_id, s.supplier_code, s.supplier_name, s.contact_name, s.phone, s.email, s.is_active
        ORDER BY s.is_active DESC, s.supplier_name ASC
    """,
            countQuery = """
        SELECT COUNT(*)
        FROM suppliers s
        WHERE
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(s.supplier_code) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(s.supplier_name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.contact_name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.email, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(s.phone, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
    """,
            nativeQuery = true)
    Page<Object[]> searchSuppliers(@Param("keyword") String keyword, Pageable pageable);

    @Query(value = "SELECT COUNT(*) FROM suppliers", nativeQuery = true)
    Long countSuppliers();

    @Query(value = "SELECT COUNT(*) FROM suppliers WHERE is_active = 1", nativeQuery = true)
    Long countActiveSuppliers();

    @Query(value = "SELECT COUNT(*) FROM product_supplier", nativeQuery = true)
    Long countLinkedProducts();
}
