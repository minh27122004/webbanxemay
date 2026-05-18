package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Brand;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface BrandRepository extends JpaRepository<Brand, Long> {
    Optional<Brand> findByNameIgnoreCase(String name);

    Optional<Brand> findByCodeIgnoreCase(String code);

    @Query(value = "SELECT COUNT(*) FROM product_brand WHERE brand_id = :brandId", nativeQuery = true)
    long countLinkedProductsByBrandId(@Param("brandId") Long brandId);
}
