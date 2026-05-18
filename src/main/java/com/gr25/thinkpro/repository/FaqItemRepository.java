package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.FaqItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FaqItemRepository extends JpaRepository<FaqItem, Long> {
    List<FaqItem> findByContentPageContentPageIdAndActiveTrueOrderBySortOrderAscFaqItemIdAsc(Long contentPageId);

    @Query("""
            SELECT f
            FROM FaqItem f
            LEFT JOIN f.contentPage p
            WHERE :keyword IS NULL
               OR TRIM(:keyword) = ''
               OR LOWER(f.question) LIKE LOWER(CONCAT('%', :keyword, '%'))
               OR LOWER(p.title) LIKE LOWER(CONCAT('%', :keyword, '%'))
            ORDER BY p.title ASC, f.sortOrder ASC, f.faqItemId DESC
            """)
    List<FaqItem> searchFaqItems(@Param("keyword") String keyword);

    @Query("""
            SELECT f
            FROM FaqItem f
            LEFT JOIN f.contentPage p
            WHERE f.active = true
              AND (
                    :keyword IS NULL
                 OR TRIM(:keyword) = ''
                 OR LOWER(f.question) LIKE LOWER(CONCAT('%', :keyword, '%'))
                 OR LOWER(f.answerHtml) LIKE LOWER(CONCAT('%', :keyword, '%'))
                 OR LOWER(p.title) LIKE LOWER(CONCAT('%', :keyword, '%'))
              )
            ORDER BY f.sortOrder ASC, f.faqItemId ASC
            """)
    List<FaqItem> searchActiveFaqItems(@Param("keyword") String keyword);
}
