package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.Banner;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface BannerRepository extends JpaRepository<Banner, Long> {

    @Query("""
            SELECT b
            FROM Banner b
            WHERE b.active = true
              AND b.positionCode = :positionCode
              AND (b.startAt IS NULL OR b.startAt <= :now)
              AND (b.endAt IS NULL OR b.endAt >= :now)
            ORDER BY b.sortOrder ASC, b.bannerId DESC
            """)
    List<Banner> findActiveByPosition(@Param("positionCode") String positionCode,
                                      @Param("now") LocalDateTime now);

    List<Banner> findByPositionCodeContainingIgnoreCaseOrTitleContainingIgnoreCase(String positionCode,
                                                                                   String title,
                                                                                   Sort sort);

    List<Banner> findByContentPageContentPageIdAndActive(Long contentPageId, boolean active, Sort sort);

    @Query("""
            SELECT b
            FROM Banner b
            WHERE b.active = true
              AND b.positionCode = 'PAGE'
              AND b.contentPage.contentPageId = :contentPageId
              AND (b.startAt IS NULL OR b.startAt <= :now)
              AND (b.endAt IS NULL OR b.endAt >= :now)
            ORDER BY
              CASE b.pagePosition
                WHEN 'TOP' THEN 1
                WHEN 'MIDDLE' THEN 2
                WHEN 'BOTTOM' THEN 3
                ELSE 4
              END,
              b.sortOrder ASC,
              b.bannerId ASC
            """)
    List<Banner> findActivePageBanners(@Param("contentPageId") Long contentPageId,
                                       @Param("now") LocalDateTime now);
}
