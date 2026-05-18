package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.repository.query.Param;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.Collection;
import java.util.Optional;
import java.util.List;


@Repository
public interface ProductRepository extends JpaRepository<Product, Long>, JpaSpecificationExecutor<Product> {


    @Query("SELECT COUNT(p) FROM Product p WHERE p.isDeleted = false")
    int countProducts();

    @Modifying
    @Query("UPDATE Product p SET p.category = null WHERE p.category.categoryId = :categoryId")
    void updateCategoryToNull(@Param("categoryId") long categoryId);
   
    @Query("SELECT p FROM Product p WHERE p.productId=?1")
    Optional<Product> findByProductId(Long id);
    @Query(value = "SELECT p.* FROM products p WHERE p.is_deleted = false",nativeQuery = true)
    List<Product> findAllActive();

    Product findProductByProductId(long productId);

    Product save(Product product);

    boolean existsByName(String name);

    Optional<Product> findByNameIgnoreCase(String name);

    Optional<Product> findBySkuIgnoreCase(String sku);

    @Transactional
    @Modifying
    void deleteProductByProductId(long productId);

    @Query(value = """
        SELECT ranked.product_id,
               ranked.name,
               ranked.category_name,
               ranked.price,
               ranked.total_sales
        FROM (
            SELECT p.product_id,
                   p.name,
                   c.name AS category_name,
                   p.price,
                   COALESCE(SUM(CASE WHEN b.bill_id IS NOT NULL THEN bd.quantity ELSE 0 END), 0) AS total_sales
            FROM products p
            JOIN categories c ON p.category_id = c.category_id
            LEFT JOIN bill_detail bd ON p.product_id = bd.product_id
            LEFT JOIN bills b ON bd.bill_id = b.bill_id AND b.status = 'COMPLETED'
            WHERE p.is_deleted = 0
            GROUP BY p.product_id, p.name, c.name, p.price
        ) ranked
        ORDER BY CASE WHEN :orderBy = 'ASC' THEN ranked.total_sales END ASC,
                 CASE WHEN :orderBy = 'DESC' THEN ranked.total_sales END DESC,
                 ranked.name ASC
    """, nativeQuery = true)
    List<Object[]> findAllProductsWithSales(@Param("orderBy") String orderBy);


    @Query("SELECT COUNT(p) FROM Product p WHERE FUNCTION('MONTH', p.createdDate) = :month AND FUNCTION('YEAR', p.createdDate) = :year")
    int countProductsByMonthAndYear(@Param("month") int month, @Param("year") int year);
    @Transactional
    @Modifying
    @Query(value = "UPDATE products c set c.is_deleted = true WHERE  c.product_id = ?1",nativeQuery = true)
    void deleteProduct(long id);

    @Query(value = """
        SELECT ranked.product_id,
               ranked.name,
               ranked.category_name,
               ranked.price,
               ranked.total_sales
        FROM (
            SELECT p.product_id,
                   p.name,
                   c.name AS category_name,
                   p.price,
                   COALESCE(SUM(bd.quantity), 0) AS total_sales
            FROM products p
            JOIN categories c ON p.category_id = c.category_id
            LEFT JOIN bill_detail bd ON p.product_id = bd.product_id
            LEFT JOIN bills b ON bd.bill_id = b.bill_id
            WHERE p.is_deleted = 0
              AND b.status = 'COMPLETED'
              AND MONTH(b.created_date) = :month
              AND YEAR(b.created_date) = :year
            GROUP BY p.product_id, p.name, c.name, p.price
        ) ranked
        ORDER BY CASE WHEN :sortDirection = 'ASC' THEN ranked.total_sales END ASC,
                 CASE WHEN :sortDirection = 'DESC' THEN ranked.total_sales END DESC,
                 ranked.name ASC
        """, nativeQuery = true)
    List<Object[]> getProductSalesByMonth(
            @Param("month") int month,
            @Param("year") int year,
            @Param("sortDirection") String sortDirection
    );

    @Query("SELECT COUNT(p) FROM Product p WHERE FUNCTION('DATE', p.createdDate) = :date")
    int countProductsByDate(LocalDate date);


    @Query(value = """
        SELECT ranked.product_id,
               ranked.product_name,
               ranked.category_name,
               ranked.price,
               ranked.total_sales
        FROM (
            SELECT p.product_id,
                   p.name AS product_name,
                   c.name AS category_name,
                   p.price,
                   COALESCE(SUM(bd.quantity), 0) AS total_sales
            FROM products p
            JOIN categories c ON p.category_id = c.category_id
            LEFT JOIN bill_detail bd ON p.product_id = bd.product_id
            LEFT JOIN bills b ON bd.bill_id = b.bill_id
            WHERE p.is_deleted = 0
              AND b.status = 'COMPLETED'
              AND DATE(b.created_date) = :selectedDate
            GROUP BY p.product_id, p.name, c.name, p.price
        ) ranked
        ORDER BY CASE WHEN :orderBy = 'ASC' THEN ranked.total_sales END ASC,
                 CASE WHEN :orderBy = 'DESC' THEN ranked.total_sales END DESC,
                 ranked.product_name ASC
        """, nativeQuery = true)
    List<Object[]> findProductsByDate(
            @Param("selectedDate") LocalDate selectedDate,
            @Param("orderBy") String orderBy
    );

    @Query(value = """
        SELECT
            p.product_id,
            COALESCE(p.sku, ''),
            p.name,
            COALESCE(c.name, ''),
            p.price,
            p.discount,
            p.final_price,
            COALESCE(inv.available_qty, p.quantity) AS available_qty,
            COALESCE(inv.on_hand_qty, p.quantity) AS on_hand_qty,
            COALESCE(inv.reserved_qty, 0) AS reserved_qty,
            COALESCE(inv.low_stock_threshold, 5) AS low_stock_threshold,
            CASE WHEN inv.product_id IS NULL THEN 0 ELSE 1 END AS inventory_backed,
            COALESCE(MIN(i.url), ''),
            COALESCE(SUM(CASE WHEN b.status = 'COMPLETED' THEN bd.quantity ELSE 0 END), 0) AS total_sales,
            p.created_date,
            p.last_modified_date,
            p.is_track_inventory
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
        LEFT JOIN images i ON p.product_id = i.product_id
        LEFT JOIN bill_detail bd ON p.product_id = bd.product_id
        LEFT JOIN bills b ON bd.bill_id = b.bill_id
        WHERE p.is_deleted = 0
          AND (
              :keyword IS NULL OR TRIM(:keyword) = ''
              OR LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(p.sku, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(c.name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
          )
          AND (:categoryId IS NULL OR p.category_id = :categoryId)
          AND (
              :stockStatus IS NULL OR TRIM(:stockStatus) = ''
              OR (:stockStatus = 'IN_STOCK' AND COALESCE(inv.available_qty, p.quantity) > COALESCE(inv.low_stock_threshold, 5))
              OR (:stockStatus = 'LOW' AND COALESCE(inv.available_qty, p.quantity) > 0 AND COALESCE(inv.available_qty, p.quantity) <= COALESCE(inv.low_stock_threshold, 5))
              OR (:stockStatus = 'OUT' AND COALESCE(inv.available_qty, p.quantity) <= 0)
          )
          AND (
              :saleStatus IS NULL OR TRIM(:saleStatus) = ''
              OR (:saleStatus = 'DISCOUNTED' AND p.discount > 0)
              OR (:saleStatus = 'NO_DISCOUNT' AND p.discount <= 0)
          )
        GROUP BY p.product_id, p.sku, p.name, c.name, p.price, p.discount, p.final_price,
                 p.quantity, inv.product_id, inv.available_qty, inv.on_hand_qty, inv.reserved_qty, inv.low_stock_threshold,
                 p.created_date, p.last_modified_date, p.is_track_inventory
        ORDER BY p.created_date DESC, p.product_id DESC
        """,
            countQuery = """
        SELECT COUNT(*)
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
        WHERE p.is_deleted = 0
          AND (
              :keyword IS NULL OR TRIM(:keyword) = ''
              OR LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(p.sku, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
              OR LOWER(COALESCE(c.name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
          )
          AND (:categoryId IS NULL OR p.category_id = :categoryId)
          AND (
              :stockStatus IS NULL OR TRIM(:stockStatus) = ''
              OR (:stockStatus = 'IN_STOCK' AND COALESCE(inv.available_qty, p.quantity) > COALESCE(inv.low_stock_threshold, 5))
              OR (:stockStatus = 'LOW' AND COALESCE(inv.available_qty, p.quantity) > 0 AND COALESCE(inv.available_qty, p.quantity) <= COALESCE(inv.low_stock_threshold, 5))
              OR (:stockStatus = 'OUT' AND COALESCE(inv.available_qty, p.quantity) <= 0)
          )
          AND (
              :saleStatus IS NULL OR TRIM(:saleStatus) = ''
              OR (:saleStatus = 'DISCOUNTED' AND p.discount > 0)
              OR (:saleStatus = 'NO_DISCOUNT' AND p.discount <= 0)
          )
        """,
            nativeQuery = true)
    org.springframework.data.domain.Page<Object[]> searchAdminProductRows(@Param("keyword") String keyword,
                                                                          @Param("categoryId") Long categoryId,
                                                                          @Param("stockStatus") String stockStatus,
                                                                          @Param("saleStatus") String saleStatus,
                                                                          org.springframework.data.domain.Pageable pageable);

    @Query(value = "SELECT COUNT(*) FROM products WHERE is_deleted = 0", nativeQuery = true)
    Long countActiveProducts();

    @Query(value = "SELECT COUNT(*) FROM products WHERE is_deleted = 0 AND discount > 0", nativeQuery = true)
    Long countDiscountedProducts();

    @Query(value = """
        SELECT COUNT(*)
        FROM products p
        LEFT JOIN (
            SELECT product_id,
                   SUM(available_qty) AS available_qty,
                   MIN(low_stock_threshold) AS low_stock_threshold
            FROM inventory_stock
            GROUP BY product_id
        ) inv ON p.product_id = inv.product_id
        WHERE p.is_deleted = 0
          AND COALESCE(inv.available_qty, p.quantity) > 0
          AND COALESCE(inv.available_qty, p.quantity) <= COALESCE(inv.low_stock_threshold, 5)
    """, nativeQuery = true)
    Long countLowStockProductRows();

    @Query(value = """
        SELECT COUNT(*)
        FROM products p
        LEFT JOIN (
            SELECT product_id,
                   SUM(available_qty) AS available_qty
            FROM inventory_stock
            GROUP BY product_id
        ) inv ON p.product_id = inv.product_id
        WHERE p.is_deleted = 0
          AND COALESCE(inv.available_qty, p.quantity) <= 0
    """, nativeQuery = true)
    Long countOutOfStockProductRows();

    @Query(value = "SELECT COUNT(*) FROM products WHERE is_deleted = 0 AND is_track_inventory = 1", nativeQuery = true)
    Long countTrackedProductRows();

    @Transactional
    @Modifying
    @Query("UPDATE Product p SET p.isDeleted = true WHERE p.productId IN :ids")
    void softDeleteProducts(@Param("ids") Collection<Long> ids);
}
