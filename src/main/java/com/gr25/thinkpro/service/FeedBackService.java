package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.BillStatus;
import com.gr25.thinkpro.domain.dto.request.FeedbackRequestDto;
import com.gr25.thinkpro.domain.entity.Bill;
import com.gr25.thinkpro.domain.entity.BillDetail;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.FeedBack;
import com.gr25.thinkpro.repository.BillDetailRepository;
import com.gr25.thinkpro.repository.FeedBackRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class FeedBackService {
    private final FeedBackRepository feedBackRepository;
    private final BillDetailRepository billDetailRepository;
    private final CustomerService customerService;

    public Optional<Float> getAvgRateByProductId(long productId) {
        return feedBackRepository.getAvgRateByProductId(productId);
    }

    public Page<FeedBack> findByProductId(long productId, Pageable pageable) {
        return feedBackRepository.findAllByProductId(productId, pageable);
    }


    public void giveFeedBack(FeedbackRequestDto requestDto) {
        Customer customer = customerService.getCurrentCustomer();
        if (customer == null) {
            throw new IllegalArgumentException("Authentication required");
        }
        if (requestDto == null) {
            throw new IllegalArgumentException("Feedback request is required");
        }
        if (requestDto.getRate() < 1 || requestDto.getRate() > 5) {
            throw new IllegalArgumentException("Rate must be between 1 and 5");
        }
        if (!StringUtils.hasText(requestDto.getContent())) {
            throw new IllegalArgumentException("Feedback content is required");
        }

        BillDetail bill = billDetailRepository.findById(requestDto.getBillDetaiId())
                .orElseThrow(() -> new IllegalArgumentException("Bill detail not found"));
        Bill order = bill.getBill();
        if (order == null || order.getCustomer() == null
                || order.getCustomer().getCustomerId() != customer.getCustomerId()) {
            throw new IllegalArgumentException("Bill detail does not belong to current user");
        }
        if (order.getStatus() != BillStatus.COMPLETED) {
            throw new IllegalArgumentException("Only completed orders can be reviewed");
        }
        if (bill.isFeedback()) {
            throw new IllegalArgumentException("Bill detail has already been reviewed");
        }

        FeedBack feedBack = new FeedBack();
        feedBack.setContent(requestDto.getContent().trim());
        feedBack.setRate(requestDto.getRate());
        feedBack.setCreatedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        feedBack.setLastModifiedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        feedBack.setProduct(bill.getProduct());
        feedBack.setCreateBy(customer.getName());
        feedBackRepository.save(feedBack);

        bill.setFeedback(true);
        billDetailRepository.save(bill);
    }
}
