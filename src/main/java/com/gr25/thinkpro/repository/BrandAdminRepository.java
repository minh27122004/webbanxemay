package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import org.springframework.data.repository.query.Param;

@org.springframework.stereotype.Repository
public interface BrandAdminRepository extends Repository<Product, Long> {

    @Query(value = """
        SELECT
            b.brand_id,
            b.name,
            COALESCE(b.code, ''),
            COALESCE(b.logo_url, ''),
            COALESCE(b.description, ''),
            b.is_active,
            COUNT(pb.product_brand_id) AS product_count
        FROM brands b
        LEFT JOIN product_brand pb ON b.brand_id = pb.brand_id
        WHERE
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(b.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(b.code, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(b.description, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
        GROUP BY
            b.brand_id, b.name, b.code, b.logo_url, b.description, b.is_active
        ORDER BY b.is_active DESC, b.name ASC
    """,
            countQuery = """
        SELECT COUNT(*)
        FROM brands b
        WHERE
            :keyword IS NULL OR TRIM(:keyword) = ''
            OR LOWER(b.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(b.code, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(COALESCE(b.description, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
    """,
            nativeQuery = true)
    Page<Object[]> searchBrands(@Param("keyword") String keyword, Pageable pageable);

    @Query(value = "SELECT COUNT(*) FROM brands", nativeQuery = true)
    Long countBrands();

    @Query(value = "SELECT COUNT(*) FROM brands WHERE is_active = 1", nativeQuery = true)
    Long countActiveBrands();

    @Query(value = "SELECT COUNT(*) FROM product_brand", nativeQuery = true)
    Long countLinkedProducts();
}
