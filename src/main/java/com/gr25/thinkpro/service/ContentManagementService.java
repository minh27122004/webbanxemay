package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.Banner;
import com.gr25.thinkpro.domain.entity.ContentPage;
import com.gr25.thinkpro.domain.entity.Customer;
import com.gr25.thinkpro.domain.entity.FaqItem;
import com.gr25.thinkpro.repository.BannerRepository;
import com.gr25.thinkpro.repository.ContentPageRepository;
import com.gr25.thinkpro.repository.CustomerRepository;
import com.gr25.thinkpro.repository.FaqItemRepository;
import lombok.RequiredArgsConstructor;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.safety.Safelist;
import org.springframework.data.domain.Sort;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ContentManagementService {
    private static final String CMS_HTML_BASE_URI = "https://thinkpro.local";
    private static final Safelist CMS_HTML_SAFELIST = Safelist.relaxed()
            .addAttributes(":all", "class")
            .addAttributes("a", "target", "rel")
            .addAttributes("img", "alt", "title", "loading")
            .addProtocols("a", "href", "http", "https", "mailto", "tel")
            .preserveRelativeLinks(true);
    private static final Document.OutputSettings CMS_OUTPUT_SETTINGS = new Document.OutputSettings().prettyPrint(false);

    private final BannerRepository bannerRepository;
    private final ContentPageRepository contentPageRepository;
    private final FaqItemRepository faqItemRepository;
    private final CustomerRepository customerRepository;

    @Transactional(readOnly = true)
    public List<Banner> getActiveBanners(String positionCode) {
        return bannerRepository.findActiveByPosition(positionCode, LocalDateTime.now());
    }

    @Transactional(readOnly = true)
    public List<Banner> searchBanners(String keyword) {
        Sort sort = Sort.by(Sort.Order.asc("positionCode"), Sort.Order.asc("sortOrder"), Sort.Order.desc("bannerId"));
        if (!StringUtils.hasText(keyword)) {
            return bannerRepository.findAll(sort);
        }
        String normalized = keyword.trim();
        return bannerRepository.findByPositionCodeContainingIgnoreCaseOrTitleContainingIgnoreCase(
                normalized,
                normalized,
                sort
        );
    }

    @Transactional(readOnly = true)
    public Banner getBanner(Long id) {
        return bannerRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy banner với id " + id));
    }

    @Transactional
    public Banner saveBanner(Banner banner, Long contentPageId, Authentication authentication) {
        Customer editor = resolveEditor(authentication);
        Banner current = banner.getBannerId() == null ? null : getBanner(banner.getBannerId());
        if (current != null) {
            banner.setCreatedDate(current.getCreatedDate());
            banner.setCreatedBy(current.getCreatedBy());
        } else {
            banner.setCreatedBy(editor);
        }
        banner.setUpdatedBy(editor);
        if (contentPageId != null && contentPageId > 0) {
            banner.setContentPage(getContentPage(contentPageId));
        } else {
            banner.setContentPage(null);
        }
        touch(banner);
        return bannerRepository.save(banner);
    }

    @Transactional
    public Banner saveBanner(Banner banner, Authentication authentication) {
        return saveBanner(banner, null, authentication);
    }

    @Transactional(readOnly = true)
    public List<ContentPage> searchContentPages(String keyword) {
        Sort sort = Sort.by(Sort.Order.desc("lastModifiedDate"), Sort.Order.asc("title"));
        if (!StringUtils.hasText(keyword)) {
            return contentPageRepository.findAll(sort);
        }
        String normalized = keyword.trim();
        return contentPageRepository.findByTitleContainingIgnoreCaseOrSlugContainingIgnoreCaseOrPageTypeContainingIgnoreCase(
                normalized,
                normalized,
                normalized,
                sort
        );
    }

    @Transactional(readOnly = true)
    public List<Banner> getPageBanners(Long contentPageId) {
        return bannerRepository.findActivePageBanners(contentPageId, LocalDateTime.now());
    }

    @Transactional(readOnly = true)
    public List<ContentPage> getPublishedPages() {
        return contentPageRepository.findByPublishedTrueOrderByTitleAsc();
    }

    @Transactional(readOnly = true)
    public Optional<ContentPage> getPublishedPageBySlug(String slug) {
        return contentPageRepository.findBySlugIgnoreCaseAndPublishedTrue(slug);
    }

    @Transactional(readOnly = true)
    public Optional<ContentPage> getLandingPage() {
        return contentPageRepository.findByPageTypeIgnoreCaseAndPublishedTrueOrderByLastModifiedDateDesc("LANDING")
                .stream()
                .findFirst();
    }

    @Transactional(readOnly = true)
    public ContentPage getContentPage(Long id) {
        return contentPageRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy trang nội dung với id " + id));
    }

    @Transactional(readOnly = true)
    public Optional<ContentPage> findContentPageBySlug(String slug) {
        return contentPageRepository.findBySlugIgnoreCase(slug);
    }

    @Transactional
    public ContentPage saveContentPage(ContentPage contentPage, Authentication authentication) {
        Customer editor = resolveEditor(authentication);
        ContentPage current = contentPage.getContentPageId() == null ? null : getContentPage(contentPage.getContentPageId());
        if (current != null) {
            contentPage.setCreatedDate(current.getCreatedDate());
            contentPage.setCreatedBy(current.getCreatedBy());
        } else {
            contentPage.setCreatedBy(editor);
        }
        contentPage.setUpdatedBy(editor);
        if (contentPage.isPublished() && contentPage.getPublishedAt() == null) {
            contentPage.setPublishedAt(LocalDateTime.now());
        }
        contentPage.setContentHtml(sanitizeCmsHtml(contentPage.getContentHtml()));
        touch(contentPage);
        return contentPageRepository.save(contentPage);
    }

    @Transactional
    public void toggleContentPagePublished(Long id, Authentication authentication) {
        ContentPage page = getContentPage(id);
        page.setPublished(!page.isPublished());
        page.setUpdatedBy(resolveEditor(authentication));
        if (page.isPublished() && page.getPublishedAt() == null) {
            page.setPublishedAt(LocalDateTime.now());
        }
        touch(page);
    }

    @Transactional(readOnly = true)
    public List<FaqItem> searchFaqItems(String keyword) {
        return faqItemRepository.searchFaqItems(StringUtils.hasText(keyword) ? keyword.trim() : null);
    }

    @Transactional(readOnly = true)
    public List<FaqItem> getActiveFaqsForPage(Long contentPageId) {
        return faqItemRepository.findByContentPageContentPageIdAndActiveTrueOrderBySortOrderAscFaqItemIdAsc(contentPageId);
    }

    @Transactional(readOnly = true)
    public List<FaqItem> searchActiveFaqItems(String keyword) {
        return faqItemRepository.searchActiveFaqItems(StringUtils.hasText(keyword) ? keyword.trim() : null);
    }

    @Transactional(readOnly = true)
    public FaqItem getFaqItem(Long id) {
        return faqItemRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy FAQ với id " + id));
    }

    @Transactional
    public FaqItem saveFaqItem(FaqItem faqItem, Long contentPageId) {
        FaqItem current = faqItem.getFaqItemId() == null ? null : getFaqItem(faqItem.getFaqItemId());
        if (current != null) {
            faqItem.setCreatedDate(current.getCreatedDate());
        }
        faqItem.setContentPage(getContentPage(contentPageId));
        faqItem.setAnswerHtml(sanitizeCmsHtml(faqItem.getAnswerHtml()));
        touch(faqItem);
        return faqItemRepository.save(faqItem);
    }

    @Transactional
    public void toggleFaqItemActive(Long id) {
        FaqItem faqItem = getFaqItem(id);
        faqItem.setActive(!faqItem.isActive());
        touch(faqItem);
    }

    private Customer resolveEditor(Authentication authentication) {
        if (authentication == null || !StringUtils.hasText(authentication.getName())) {
            return null;
        }
        return customerRepository.findByEmail(authentication.getName());
    }

    private void touch(Banner banner) {
        LocalDateTime now = LocalDateTime.now();
        if (banner.getCreatedDate() == null) {
            banner.setCreatedDate(now);
        }
        banner.setLastModifiedDate(now);
    }

    private void touch(ContentPage contentPage) {
        LocalDateTime now = LocalDateTime.now();
        if (contentPage.getCreatedDate() == null) {
            contentPage.setCreatedDate(now);
        }
        contentPage.setLastModifiedDate(now);
    }

    private void touch(FaqItem faqItem) {
        LocalDateTime now = LocalDateTime.now();
        if (faqItem.getCreatedDate() == null) {
            faqItem.setCreatedDate(now);
        }
        faqItem.setLastModifiedDate(now);
    }

    private String sanitizeCmsHtml(String html) {
        if (!StringUtils.hasText(html)) {
            return "";
        }
        return Jsoup.clean(html, CMS_HTML_BASE_URI, CMS_HTML_SAFELIST, CMS_OUTPUT_SETTINGS);
    }
}
