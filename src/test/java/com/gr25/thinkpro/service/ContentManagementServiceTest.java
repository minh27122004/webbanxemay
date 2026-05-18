package com.gr25.thinkpro.service;

import com.gr25.thinkpro.domain.entity.ContentPage;
import com.gr25.thinkpro.domain.entity.FaqItem;
import com.gr25.thinkpro.repository.BannerRepository;
import com.gr25.thinkpro.repository.ContentPageRepository;
import com.gr25.thinkpro.repository.CustomerRepository;
import com.gr25.thinkpro.repository.FaqItemRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class ContentManagementServiceTest {
    @Mock
    private BannerRepository bannerRepository;
    @Mock
    private ContentPageRepository contentPageRepository;
    @Mock
    private FaqItemRepository faqItemRepository;
    @Mock
    private CustomerRepository customerRepository;

    @InjectMocks
    private ContentManagementService contentManagementService;

    @Test
    void saveContentPageSanitizesUnsafeHtml() {
        ContentPage page = new ContentPage();
        page.setSlug("bao-hanh");
        page.setTitle("Bảo hành");
        page.setContentHtml("<p class=\"lead\">OK</p><script>alert(1)</script><a href=\"javascript:alert(1)\">bad</a>");

        contentManagementService.saveContentPage(page, null);

        ArgumentCaptor<ContentPage> pageCaptor = ArgumentCaptor.forClass(ContentPage.class);
        verify(contentPageRepository).save(pageCaptor.capture());
        String sanitizedHtml = pageCaptor.getValue().getContentHtml();
        assertTrue(sanitizedHtml.contains("class=\"lead\""));
        assertFalse(sanitizedHtml.contains("<script"));
        assertFalse(sanitizedHtml.contains("javascript:"));
    }

    @Test
    void saveFaqItemSanitizesUnsafeAnswerHtml() {
        ContentPage page = new ContentPage();
        page.setContentPageId(3L);
        when(contentPageRepository.findById(3L)).thenReturn(Optional.of(page));

        FaqItem faqItem = new FaqItem();
        faqItem.setQuestion("Có bảo hành không?");
        faqItem.setAnswerHtml("<img src=\"/images/products/a.png\" onerror=\"alert(1)\"><script>alert(1)</script>");

        contentManagementService.saveFaqItem(faqItem, 3L);

        ArgumentCaptor<FaqItem> faqCaptor = ArgumentCaptor.forClass(FaqItem.class);
        verify(faqItemRepository).save(faqCaptor.capture());
        String sanitizedHtml = faqCaptor.getValue().getAnswerHtml();
        assertTrue(sanitizedHtml.contains("src=\"/images/products/a.png\""));
        assertFalse(sanitizedHtml.contains("onerror"));
        assertFalse(sanitizedHtml.contains("<script"));
    }
}
