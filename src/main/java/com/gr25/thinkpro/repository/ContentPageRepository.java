package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.ContentPage;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ContentPageRepository extends JpaRepository<ContentPage, Long> {
    Optional<ContentPage> findBySlugIgnoreCase(String slug);

    Optional<ContentPage> findBySlugIgnoreCaseAndPublishedTrue(String slug);

    List<ContentPage> findByPublishedTrueOrderByTitleAsc();

    List<ContentPage> findByPageTypeIgnoreCaseAndPublishedTrueOrderByTitleAsc(String pageType);

    List<ContentPage> findByPageTypeIgnoreCaseAndPublishedTrueOrderByLastModifiedDateDesc(String pageType);

    List<ContentPage> findByTitleContainingIgnoreCaseOrSlugContainingIgnoreCaseOrPageTypeContainingIgnoreCase(
            String title,
            String slug,
            String pageType,
            Sort sort
    );
}
