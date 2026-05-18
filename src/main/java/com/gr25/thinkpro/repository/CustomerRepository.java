package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Customer;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface CustomerRepository extends JpaRepository<Customer, Long> {

    @Query("SELECT COUNT(c) FROM Customer c")
    int countCustomers();
    Customer findByEmail(String email);
    Customer findByPhone(String phone);
    List<Customer> findAll();

    Customer findCustomerByCustomerId(long customerId);

    Customer findCustomerByName(String name);
    @Transactional
    @Modifying
    void deleteCustomerByCustomerId(long customerId);

    Page<Customer> findByNameContaining(String name, Pageable pageable);

    @Query(value = "SELECT c.* FROM customers c WHERE c.role_id = ?1 and c.is_deleted = false",countQuery = "SELECT COUNT(*) FROM customers c WHERE c.role_id = ?1 and c.is_deleted = false",nativeQuery = true)
    Page<Customer> findCustomerByRoleRoleId(Long roleId, Pageable pageable);


    Page<Customer> findCustomersByNameAndRoleRoleId(@Param("name") String name, @Param("roleId") Long roleId, Pageable pageable);

    @Query(value = """
            SELECT c.* FROM customers c
            WHERE c.role_id = :roleId
              AND c.is_deleted = false
              AND (
                    :keyword IS NULL
                    OR TRIM(:keyword) = ''
                    OR LOWER(c.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
                    OR LOWER(c.email) LIKE LOWER(CONCAT('%', :keyword, '%'))
                    OR LOWER(COALESCE(c.phone, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                  )
            """,
            countQuery = """
            SELECT COUNT(*)
            FROM customers c
            WHERE c.role_id = :roleId
              AND c.is_deleted = false
              AND (
                    :keyword IS NULL
                    OR TRIM(:keyword) = ''
                    OR LOWER(c.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
                    OR LOWER(c.email) LIKE LOWER(CONCAT('%', :keyword, '%'))
                    OR LOWER(COALESCE(c.phone, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                  )
            """,
            nativeQuery = true)
    Page<Customer> searchCustomersByKeywordAndRoleId(@Param("keyword") String keyword,
                                                     @Param("roleId") Long roleId,
                                                     Pageable pageable);

    @Query(value = """
            SELECT
                c.customer_id,
                COALESCE(c.email, '') AS email,
                COALESCE(c.name, '') AS name,
                COALESCE(c.phone, '') AS phone,
                COALESCE(r.role_name, '') AS role_name,
                c.created_date,
                c.last_modified_date,
                c.is_deleted,
                COUNT(b.bill_id) AS order_count,
                COALESCE(SUM(CASE
                    WHEN b.status NOT IN ('PAYMENT_PENDING', 'CANCELLED', 'REJECTED') THEN b.total
                    ELSE 0
                END), 0) AS total_spent,
                MAX(b.created_date) AS last_order_date
            FROM customers c
            LEFT JOIN roles r ON c.role_id = r.role_id
            LEFT JOIN bills b ON c.customer_id = b.customer_id
            WHERE (
                    :keyword IS NULL
                    OR TRIM(:keyword) = ''
                    OR LOWER(COALESCE(c.name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                    OR LOWER(COALESCE(c.email, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                    OR LOWER(COALESCE(c.phone, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                  )
              AND (
                    :roleName IS NULL
                    OR TRIM(:roleName) = ''
                    OR r.role_name = :roleName
                  )
              AND (
                    :status IS NULL
                    OR TRIM(:status) = ''
                    OR (:status = 'ACTIVE' AND c.is_deleted = 0)
                    OR (:status = 'LOCKED' AND c.is_deleted = 1)
                  )
            GROUP BY c.customer_id, c.email, c.name, c.phone, r.role_name, c.created_date, c.last_modified_date, c.is_deleted
            HAVING (
                    :purchaseStatus IS NULL
                    OR TRIM(:purchaseStatus) = ''
                    OR (:purchaseStatus = 'HAS_ORDERS' AND SUM(CASE
                            WHEN b.status NOT IN ('PAYMENT_PENDING', 'CANCELLED', 'REJECTED') THEN 1
                            ELSE 0
                        END) > 0)
                    OR (:purchaseStatus = 'NO_ORDERS' AND SUM(CASE
                            WHEN b.status NOT IN ('PAYMENT_PENDING', 'CANCELLED', 'REJECTED') THEN 1
                            ELSE 0
                        END) = 0)
                  )
            ORDER BY c.created_date DESC, c.customer_id DESC
            """,
            countQuery = """
            SELECT COUNT(*)
            FROM (
                SELECT c.customer_id
                FROM customers c
                LEFT JOIN roles r ON c.role_id = r.role_id
                LEFT JOIN bills b ON c.customer_id = b.customer_id
                WHERE (
                        :keyword IS NULL
                        OR TRIM(:keyword) = ''
                        OR LOWER(COALESCE(c.name, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                        OR LOWER(COALESCE(c.email, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                        OR LOWER(COALESCE(c.phone, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                      )
                  AND (
                        :roleName IS NULL
                        OR TRIM(:roleName) = ''
                        OR r.role_name = :roleName
                      )
                  AND (
                        :status IS NULL
                        OR TRIM(:status) = ''
                        OR (:status = 'ACTIVE' AND c.is_deleted = 0)
                        OR (:status = 'LOCKED' AND c.is_deleted = 1)
                      )
                GROUP BY c.customer_id
                HAVING (
                        :purchaseStatus IS NULL
                        OR TRIM(:purchaseStatus) = ''
                        OR (:purchaseStatus = 'HAS_ORDERS' AND SUM(CASE
                                WHEN b.status NOT IN ('PAYMENT_PENDING', 'CANCELLED', 'REJECTED') THEN 1
                                ELSE 0
                            END) > 0)
                        OR (:purchaseStatus = 'NO_ORDERS' AND SUM(CASE
                                WHEN b.status NOT IN ('PAYMENT_PENDING', 'CANCELLED', 'REJECTED') THEN 1
                                ELSE 0
                            END) = 0)
                      )
            ) counted_customers
            """,
            nativeQuery = true)
    Page<Object[]> searchAdminCustomerRows(@Param("keyword") String keyword,
                                           @Param("roleName") String roleName,
                                           @Param("status") String status,
                                           @Param("purchaseStatus") String purchaseStatus,
                                           Pageable pageable);

    @Query(value = """
            SELECT COUNT(*)
            FROM customers c
            LEFT JOIN roles r ON c.role_id = r.role_id
            WHERE (:roleName IS NULL OR TRIM(:roleName) = '' OR r.role_name = :roleName)
            """, nativeQuery = true)
    Long countAdminCustomersByRole(@Param("roleName") String roleName);

    @Query(value = """
            SELECT COUNT(*)
            FROM customers c
            LEFT JOIN roles r ON c.role_id = r.role_id
            WHERE c.is_deleted = 0
              AND (:roleName IS NULL OR TRIM(:roleName) = '' OR r.role_name = :roleName)
            """, nativeQuery = true)
    Long countActiveAdminCustomersByRole(@Param("roleName") String roleName);

    @Query(value = """
            SELECT COUNT(*)
            FROM customers c
            LEFT JOIN roles r ON c.role_id = r.role_id
            WHERE c.is_deleted = 1
              AND (:roleName IS NULL OR TRIM(:roleName) = '' OR r.role_name = :roleName)
            """, nativeQuery = true)
    Long countLockedAdminCustomersByRole(@Param("roleName") String roleName);

    @Query(value = """
            SELECT COUNT(DISTINCT c.customer_id)
            FROM customers c
            LEFT JOIN roles r ON c.role_id = r.role_id
            JOIN bills b ON c.customer_id = b.customer_id
            WHERE c.is_deleted = 0
              AND b.status NOT IN ('PAYMENT_PENDING', 'CANCELLED', 'REJECTED')
              AND (:roleName IS NULL OR TRIM(:roleName) = '' OR r.role_name = :roleName)
            """, nativeQuery = true)
    Long countPurchasedAdminCustomersByRole(@Param("roleName") String roleName);

    Customer save(Customer customer);
    boolean existsByEmail(String email);
    boolean existsByPhone(String phone);

    @Transactional
    @Modifying
    @Query(value = "UPDATE customers c set c.is_deleted = true  WHERE  c.customer_id = ?1",nativeQuery = true)
    void deleteCustomer(long id);

    @Query("SELECT COUNT(c) FROM Customer c WHERE MONTH(c.createdDate) = :month AND YEAR(c.createdDate) = :year")
    int countCustomersByMonthAndYear(@Param("month") int month, @Param("year") int year);

    @Query("SELECT COUNT(c) FROM Customer c WHERE DATE(c.createdDate) = :date")
    int countCustomersByDate(LocalDate date);
}
