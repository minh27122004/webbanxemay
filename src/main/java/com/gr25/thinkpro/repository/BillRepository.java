package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.domain.entity.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface BillRepository extends JpaRepository<Bill, Long> {
    @Query("SELECT COUNT(b) FROM Bill b")
    int countBills();

    @Query("SELECT SUM(b.total) FROM Bill b WHERE b.status = com.gr25.thinkpro.domain.BillStatus.COMPLETED")
    Long getTotalRevenue();


    @Query(value = """
        WITH RECURSIVE calendar AS (
            SELECT DATE(:startDate) AS day
            UNION ALL
            SELECT DATE_ADD(day, INTERVAL 1 DAY)
            FROM calendar
            WHERE day < DATE(:endDate)
        )
        SELECT 
            c.day AS day, 
            COALESCE(SUM(b.total), 0) AS daily_revenue
        FROM 
            calendar c
        LEFT JOIN 
            bills b
        ON 
            DATE(b.created_date) = c.day
            AND b.status = 'COMPLETED'
        GROUP BY 
            c.day
        ORDER BY 
            c.day;
    """, nativeQuery = true)
    List<Object[]> getDailyRevenue(@Param("startDate") String startDate, @Param("endDate") String endDate);


    @Query(value = """
        WITH RECURSIVE month_cte AS (
            SELECT 1 AS month 
            UNION ALL 
            SELECT month + 1 FROM month_cte WHERE month < 12
        )
        SELECT DATE_FORMAT(CONCAT(:year, '-', LPAD(mc.month, 2, '0'), '-01'), '%Y-%m') AS month, 
               COALESCE(SUM(b.total), 0) AS totalRevenue
        FROM month_cte mc 
        LEFT JOIN bills b ON DATE_FORMAT(b.created_date, '%Y-%m') = DATE_FORMAT(CONCAT(:year, '-', LPAD(mc.month, 2, '0'), '-01'), '%Y-%m') 
            AND b.status = 'COMPLETED'
        GROUP BY month
    """, nativeQuery = true)
    List<Object[]> findMonthlyRevenue(@Param("year") String year);


    @Query(value = "SELECT SUM(b.total) AS total_revenue " +
            "FROM bills b " +
            "WHERE b.status = 'COMPLETED' AND MONTH(b.created_date) = :month AND YEAR(b.created_date) = :year",
            nativeQuery = true)
    Long findTotalRevenue(@Param("month") int month, @Param("year") int year);


    @Query("SELECT COUNT(b) FROM Bill b WHERE MONTH(b.createdDate) = :month AND YEAR(b.createdDate) = :year")
    int countBillsByMonthAndYear(@Param("month") int month, @Param("year") int year);

    @Query(value = "SELECT SUM(b.total) AS total_revenue "+
            "FROM bills b " +
            "WHERE b.status = 'COMPLETED' AND DATE(b.created_date) = :date",
            nativeQuery = true)
    Long findTotalRevenueByCreatedDate(LocalDate date);

    @Query("SELECT COUNT(b) FROM Bill b WHERE FUNCTION('DATE', b.createdDate) = :date")
    int countBillsByDate(LocalDate date);

    List<Bill> findByCustomer(Customer currentUser);

    Optional<Bill> findByMomoOrderId(String momoOrderId);

    @Query(value = """
        SELECT
            COALESCE(status, 'UNSPECIFIED') AS status_label,
            COUNT(*) AS total_orders,
            COALESCE(SUM(CASE WHEN status = 'COMPLETED' THEN total ELSE 0 END), 0) AS total_revenue
        FROM bills
        GROUP BY status
        ORDER BY total_orders DESC
    """, nativeQuery = true)
    List<Object[]> findOrderStatusSummary();

    @Query(value = """
        SELECT
            COALESCE(NULLIF(TRIM(payment_method), ''), 'Không xác định') AS payment_method_label,
            COUNT(*) AS total_orders,
            COALESCE(SUM(CASE WHEN status = 'COMPLETED' THEN total ELSE 0 END), 0) AS total_revenue
        FROM bills
        GROUP BY COALESCE(NULLIF(TRIM(payment_method), ''), 'Không xác định')
        ORDER BY total_revenue DESC, total_orders DESC
    """, nativeQuery = true)
    List<Object[]> findPaymentMethodSummary();

    @Query(value = """
        SELECT
            DATE_FORMAT(b.created_date, '%Y-%m') AS month_label,
            COUNT(*) AS total_orders,
            COALESCE(SUM(CASE WHEN b.status = 'COMPLETED' THEN b.total ELSE 0 END), 0) AS total_revenue
        FROM bills b
        WHERE b.created_date >= :startDate
        GROUP BY DATE_FORMAT(b.created_date, '%Y-%m')
        ORDER BY month_label
    """, nativeQuery = true)
    List<Object[]> findMonthlyOrderSummary(@Param("startDate") LocalDateTime startDate);

    @Query(value = """
        SELECT
            DATE_FORMAT(b.created_date, '%Y-%m') AS month_label,
            COUNT(DISTINCT b.customer_id) AS active_customers
        FROM bills b
        WHERE b.customer_id IS NOT NULL
          AND b.created_date >= :startDate
        GROUP BY DATE_FORMAT(b.created_date, '%Y-%m')
        ORDER BY month_label
    """, nativeQuery = true)
    List<Object[]> findMonthlyActiveCustomers(@Param("startDate") LocalDateTime startDate);

    @Query(value = """
        SELECT
            DATE_FORMAT(first_orders.first_created_date, '%Y-%m') AS month_label,
            COUNT(*) AS new_customers
        FROM (
            SELECT customer_id, MIN(created_date) AS first_created_date
            FROM bills
            WHERE customer_id IS NOT NULL
            GROUP BY customer_id
        ) first_orders
        WHERE first_orders.first_created_date >= :startDate
        GROUP BY DATE_FORMAT(first_orders.first_created_date, '%Y-%m')
        ORDER BY month_label
    """, nativeQuery = true)
    List<Object[]> findMonthlyFirstTimeCustomers(@Param("startDate") LocalDateTime startDate);
}
