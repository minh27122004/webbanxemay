package com.gr25.thinkpro.service;
import com.gr25.thinkpro.domain.BillStatus;
import com.gr25.thinkpro.domain.dto.request.OrderStatusSummaryDTO;
import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.repository.OrderRepository;
import jakarta.persistence.EntityNotFoundException;
import jakarta.persistence.criteria.*;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


import java.util.ArrayList;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.EnumSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

@Service
@RequiredArgsConstructor

public class OrderService {
    private static final Map<BillStatus, Set<BillStatus>> ALLOWED_STATUS_TRANSITIONS = Map.of(
            BillStatus.PAYMENT_PENDING, EnumSet.of(BillStatus.PAYMENT_PENDING, BillStatus.WAITING, BillStatus.REJECTED, BillStatus.CANCELLED),
            BillStatus.WAITING, EnumSet.of(BillStatus.WAITING, BillStatus.CONFIRMED, BillStatus.REJECTED, BillStatus.CANCELLED),
            BillStatus.CONFIRMED, EnumSet.of(BillStatus.CONFIRMED, BillStatus.PENDING, BillStatus.CANCELLED),
            BillStatus.PENDING, EnumSet.of(BillStatus.PENDING, BillStatus.COMPLETED, BillStatus.CANCELLED),
            BillStatus.COMPLETED, EnumSet.of(BillStatus.COMPLETED),
            BillStatus.CANCELLED, EnumSet.of(BillStatus.CANCELLED),
            BillStatus.REJECTED, EnumSet.of(BillStatus.REJECTED)
    );

    private final OrderRepository orderRepository;
    private final InventoryMutationService inventoryMutationService;

    public List<Bill> findAll() {
        return this.orderRepository.findAll();
    }

    public Page<Bill> findAll(Pageable pageable) {
        return this.orderRepository.findAll(pageable);
    }

    public Page<Bill> searchOrders(String keyword, String status, Pageable pageable) {
        return orderRepository.findAll((root, query, criteriaBuilder) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (status != null && !status.isBlank()) {
                predicates.add(criteriaBuilder.equal(root.get("status"), parseStatus(status)));
            }

            if (keyword != null && !keyword.trim().isEmpty()) {
                String keywordPattern = "%" + keyword.trim().toLowerCase() + "%";
                Join<Bill, Customer> customerJoin = root.join("customer", JoinType.LEFT);
                List<Predicate> searchPredicates = new ArrayList<>();
                searchPredicates.add(criteriaBuilder.like(criteriaBuilder.lower(root.get("receiverName")), keywordPattern));
                searchPredicates.add(criteriaBuilder.like(criteriaBuilder.lower(root.get("receiverPhone")), keywordPattern));
                searchPredicates.add(criteriaBuilder.like(criteriaBuilder.lower(customerJoin.get("name")), keywordPattern));
                searchPredicates.add(criteriaBuilder.like(criteriaBuilder.lower(customerJoin.get("email")), keywordPattern));

                try {
                    long billId = Long.parseLong(keyword.trim());
                    searchPredicates.add(criteriaBuilder.equal(root.get("billId"), billId));
                } catch (NumberFormatException ignored) {
                }

                predicates.add(criteriaBuilder.or(searchPredicates.toArray(new Predicate[0])));
            }

            query.distinct(true);
            return criteriaBuilder.and(predicates.toArray(new Predicate[0]));
        }, pageable);
    }

    public List<OrderStatusSummaryDTO> getStatusSummaries() {
        Map<BillStatus, Long> counts = new java.util.EnumMap<>(BillStatus.class);
        for (BillStatus status : BillStatus.values()) {
            counts.put(status, 0L);
        }
        orderRepository.countOrdersGroupByStatus().forEach(row -> {
            BillStatus status = (BillStatus) row[0];
            Long count = ((Number) row[1]).longValue();
            counts.put(status, count);
        });
        return Arrays.stream(BillStatus.values())
                .map(status -> new OrderStatusSummaryDTO(status, toStatusLabel(status), toStatusClass(status), counts.get(status)))
                .toList();
    }

    public Map<Long, List<BillStatus>> getAvailableNextStatuses(List<Bill> orders) {
        Map<Long, List<BillStatus>> result = new java.util.HashMap<>();
        for (Bill order : orders) {
            result.put(order.getBillId(), getAvailableNextStatuses(order.getStatus()));
        }
        return result;
    }

    public List<BillStatus> getAvailableNextStatuses(BillStatus currentStatus) {
        if (currentStatus == null) {
            return Arrays.stream(BillStatus.values()).toList();
        }
        Set<BillStatus> allowedStatuses = ALLOWED_STATUS_TRANSITIONS.getOrDefault(currentStatus, Set.of(currentStatus));
        return Arrays.stream(BillStatus.values())
                .filter(allowedStatuses::contains)
                .toList();
    }

    public long countWaitingOverSlaHours(int hours) {
        return orderRepository.countByStatusAndCreatedDateBefore(BillStatus.WAITING, LocalDateTime.now().minusHours(hours));
    }

    public String toStatusLabel(BillStatus status) {
        if (status == null) {
            return "Chưa có trạng thái";
        }
        return switch (status) {
            case PAYMENT_PENDING -> "Chờ thanh toán";
            case WAITING -> "Chờ xác nhận";
            case CONFIRMED -> "Đã xác nhận";
            case PENDING -> "Đang giao";
            case COMPLETED -> "Hoàn thành";
            case CANCELLED -> "Đã hủy";
            case REJECTED -> "Từ chối";
        };
    }

    public String toStatusClass(BillStatus status) {
        if (status == null) {
            return "status-dark";
        }
        return switch (status) {
            case PAYMENT_PENDING, WAITING -> "status-warning";
            case CONFIRMED -> "status-info";
            case PENDING -> "status-primary";
            case COMPLETED -> "status-success";
            case CANCELLED -> "status-dark";
            case REJECTED -> "status-danger";
        };
    }

    public Page<Bill> findAllBillToConfirm(Pageable pageable) {
        return this.orderRepository.findAllBillByStatus("WAITING",pageable);
    }

    public void deleteBill(long id) {
        updateBillStatus(BillStatus.CANCELLED.name(), id);
    }

    public Bill getBillById(long id) {
        return orderRepository.findBillByBillId(id);
    }

    public Optional<Bill> fetchBillById(long id) {
        return this.orderRepository.findById(id);
    }

    @Transactional
    public void updateBill(Bill order) {
        Bill currentBill = orderRepository.findBillByBillId(order.getBillId());
        if (currentBill == null) {
            throw new EntityNotFoundException("bill is not found");
        }

        BillStatus nextStatus = order.getStatus();
        applyStatusTransition(currentBill, nextStatus);
        this.orderRepository.save(currentBill);
    }

    @Transactional
    public void updateBillStatus(String status, long billId){
        Bill bill = orderRepository.findBillByBillId(billId);
        if(bill==null){
            throw new EntityNotFoundException("bill is not found");
        }
        BillStatus nextStatus = parseStatus(status);
        applyStatusTransition(bill, nextStatus);
        orderRepository.save(bill);
    }

    private void applyStatusTransition(Bill bill, BillStatus nextStatus) {
        if (nextStatus == null) {
            throw new IllegalArgumentException("Order status is required");
        }
        BillStatus currentStatus = bill.getStatus();
        if (currentStatus == null) {
            bill.setStatus(nextStatus);
            return;
        }

        if (!ALLOWED_STATUS_TRANSITIONS.getOrDefault(currentStatus, Set.of()).contains(nextStatus)) {
            throw new IllegalArgumentException("Invalid order status transition: " + currentStatus + " -> " + nextStatus);
        }
        if (currentStatus == nextStatus) {
            return;
        }

        if ((nextStatus == BillStatus.CANCELLED || nextStatus == BillStatus.REJECTED)
                && shouldReleaseReservation(currentStatus)) {
            inventoryMutationService.releaseBillReservation(bill);
        } else if (nextStatus == BillStatus.COMPLETED) {
            inventoryMutationService.completeBillIssue(bill);
        }

        bill.setStatus(nextStatus);
    }

    private BillStatus parseStatus(String status) {
        try {
            return BillStatus.valueOf(status);
        } catch (Exception exception) {
            throw new IllegalArgumentException("Unsupported order status: " + status, exception);
        }
    }

    private boolean shouldReleaseReservation(BillStatus status) {
        return status == BillStatus.PAYMENT_PENDING
                || status == BillStatus.WAITING
                || status == BillStatus.CONFIRMED
                || status == BillStatus.PENDING;
    }

}
