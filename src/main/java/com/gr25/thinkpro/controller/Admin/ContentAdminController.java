package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.entity.Banner;
import com.gr25.thinkpro.domain.entity.ContentPage;
import com.gr25.thinkpro.domain.entity.FaqItem;
import com.gr25.thinkpro.service.ContentManagementService;
import com.gr25.thinkpro.service.UploadService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.text.Normalizer;

@Controller
@RequiredArgsConstructor
public class ContentAdminController {
    private final ContentManagementService contentManagementService;
    private final UploadService uploadService;

    @GetMapping("/admin/content")
    public String getContentPage(Model model,
                                 @RequestParam(value = "keyword", required = false) String keyword) {
        model.addAttribute("banners", contentManagementService.searchBanners(keyword));
        model.addAttribute("contentPages", contentManagementService.searchContentPages(keyword));
        model.addAttribute("faqItems", contentManagementService.searchFaqItems(keyword));
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        return "admin/content/show";
    }

    @GetMapping("/admin/content/banner/create")
    public String getCreateBannerPage(Model model) {
        model.addAttribute("banner", new Banner());
        model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
        return "admin/content/banner-form";
    }

    @PostMapping("/admin/content/banner/create")
    public String createBanner(Model model,
                               @ModelAttribute("banner") Banner banner,
                               @RequestParam(value = "contentPageId", required = false) Long contentPageId,
                               @RequestParam(value = "desktopImageFile", required = false) MultipartFile desktopImageFile,
                               @RequestParam(value = "mobileImageFile", required = false) MultipartFile mobileImageFile,
                               Authentication authentication,
                               RedirectAttributes redirectAttributes) {
        applyUploadedBannerImages(banner, desktopImageFile, mobileImageFile);
        if (validateBanner(model, banner)) {
            model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
            return "admin/content/banner-form";
        }
        contentManagementService.saveBanner(banner, contentPageId, authentication);
        redirectAttributes.addFlashAttribute("successMessage", "Đã tạo banner mới.");
        return "redirect:/admin/content";
    }

    @GetMapping("/admin/content/banner/update/{id}")
    public String getUpdateBannerPage(Model model, @PathVariable Long id) {
        model.addAttribute("banner", contentManagementService.getBanner(id));
        model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
        return "admin/content/banner-form";
    }

    @PostMapping("/admin/content/banner/update/{id}")
    public String updateBanner(Model model,
                               @PathVariable Long id,
                               @ModelAttribute("banner") Banner banner,
                               @RequestParam(value = "contentPageId", required = false) Long contentPageId,
                               @RequestParam(value = "desktopImageFile", required = false) MultipartFile desktopImageFile,
                               @RequestParam(value = "mobileImageFile", required = false) MultipartFile mobileImageFile,
                               Authentication authentication,
                               RedirectAttributes redirectAttributes) {
        banner.setBannerId(id);
        applyUploadedBannerImages(banner, desktopImageFile, mobileImageFile);
        if (validateBanner(model, banner)) {
            model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
            return "admin/content/banner-form";
        }
        contentManagementService.saveBanner(banner, contentPageId, authentication);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật banner.");
        return "redirect:/admin/content";
    }

    @GetMapping("/admin/content/page/create")
    public String getCreateContentPage(Model model) {
        model.addAttribute("contentPage", new ContentPage());
        return "admin/content/page-form";
    }

    @PostMapping("/admin/content/page/create")
    public String createContentPage(Model model,
                                    @ModelAttribute("contentPage") ContentPage contentPage,
                                    Authentication authentication,
                                    RedirectAttributes redirectAttributes) {
        if (validateContentPage(model, contentPage, null)) {
            return "admin/content/page-form";
        }
        contentManagementService.saveContentPage(contentPage, authentication);
        redirectAttributes.addFlashAttribute("successMessage", "Đã tạo trang nội dung.");
        return "redirect:/admin/content";
    }

    @GetMapping("/admin/content/page/update/{id}")
    public String getUpdateContentPage(Model model, @PathVariable Long id) {
        model.addAttribute("contentPage", contentManagementService.getContentPage(id));
        return "admin/content/page-form";
    }

    @PostMapping("/admin/content/page/update/{id}")
    public String updateContentPage(Model model,
                                    @PathVariable Long id,
                                    @ModelAttribute("contentPage") ContentPage contentPage,
                                    Authentication authentication,
                                    RedirectAttributes redirectAttributes) {
        contentPage.setContentPageId(id);
        if (validateContentPage(model, contentPage, id)) {
            return "admin/content/page-form";
        }
        contentManagementService.saveContentPage(contentPage, authentication);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật trang nội dung.");
        return "redirect:/admin/content";
    }

    @PostMapping("/admin/content/page/toggle/{id}")
    public String toggleContentPage(@PathVariable Long id,
                                    Authentication authentication,
                                    RedirectAttributes redirectAttributes) {
        contentManagementService.toggleContentPagePublished(id, authentication);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật trạng thái publish.");
        return "redirect:/admin/content";
    }

    @GetMapping("/admin/content/faq/create")
    public String getCreateFaqPage(Model model) {
        model.addAttribute("faqItem", new FaqItem());
        model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
        return "admin/content/faq-form";
    }

    @PostMapping("/admin/content/faq/create")
    public String createFaq(Model model,
                            @ModelAttribute("faqItem") FaqItem faqItem,
                            @RequestParam("contentPageId") Long contentPageId,
                            RedirectAttributes redirectAttributes) {
        if (validateFaq(model, faqItem, contentPageId)) {
            model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
            return "admin/content/faq-form";
        }
        contentManagementService.saveFaqItem(faqItem, contentPageId);
        redirectAttributes.addFlashAttribute("successMessage", "Đã tạo FAQ.");
        return "redirect:/admin/content";
    }

    @GetMapping("/admin/content/faq/update/{id}")
    public String getUpdateFaqPage(Model model, @PathVariable Long id) {
        model.addAttribute("faqItem", contentManagementService.getFaqItem(id));
        model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
        return "admin/content/faq-form";
    }

    @PostMapping("/admin/content/faq/update/{id}")
    public String updateFaq(Model model,
                            @PathVariable Long id,
                            @ModelAttribute("faqItem") FaqItem faqItem,
                            @RequestParam("contentPageId") Long contentPageId,
                            RedirectAttributes redirectAttributes) {
        faqItem.setFaqItemId(id);
        if (validateFaq(model, faqItem, contentPageId)) {
            model.addAttribute("contentPages", contentManagementService.searchContentPages(null));
            return "admin/content/faq-form";
        }
        contentManagementService.saveFaqItem(faqItem, contentPageId);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật FAQ.");
        return "redirect:/admin/content";
    }

    @PostMapping("/admin/content/faq/toggle/{id}")
    public String toggleFaq(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        contentManagementService.toggleFaqItemActive(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật trạng thái FAQ.");
        return "redirect:/admin/content";
    }

    private boolean validateBanner(Model model, Banner banner) {
        boolean hasError = false;
        banner.setTitle(normalizeRequired(banner.getTitle()));
        banner.setPositionCode(normalizeRequired(banner.getPositionCode()).toUpperCase());
        banner.setImageUrl(normalizeRequired(banner.getImageUrl()));
        banner.setMobileImageUrl(normalizeOptional(banner.getMobileImageUrl()));
        banner.setTargetUrl(normalizeOptional(banner.getTargetUrl()));
        banner.setButtonText(normalizeOptional(banner.getButtonText()));

        if (!StringUtils.hasText(banner.getTitle())) {
            model.addAttribute("errorTitle", "Tiêu đề banner không được để trống");
            hasError = true;
        }
        if (!StringUtils.hasText(banner.getPositionCode())) {
            model.addAttribute("errorPositionCode", "Vị trí hiển thị không được để trống");
            hasError = true;
        }
        if (!StringUtils.hasText(banner.getImageUrl())) {
            model.addAttribute("errorImageUrl", "Ảnh banner không được để trống");
            hasError = true;
        }
        if (banner.getStartAt() != null && banner.getEndAt() != null && banner.getEndAt().isBefore(banner.getStartAt())) {
            model.addAttribute("errorEndAt", "Ngày kết thúc phải sau ngày bắt đầu");
            hasError = true;
        }
        return hasError;
    }

    private boolean validateContentPage(Model model, ContentPage contentPage, Long currentId) {
        boolean hasError = false;
        contentPage.setPageType(normalizeRequired(contentPage.getPageType()).toUpperCase());
        contentPage.setSlug(toSlug(normalizeRequired(contentPage.getSlug())));
        contentPage.setTitle(normalizeRequired(contentPage.getTitle()));
        contentPage.setSummary(normalizeOptional(contentPage.getSummary()));
        contentPage.setContentHtml(normalizeOptional(contentPage.getContentHtml()));
        contentPage.setSeoTitle(normalizeOptional(contentPage.getSeoTitle()));
        contentPage.setSeoDescription(normalizeOptional(contentPage.getSeoDescription()));

        if (!StringUtils.hasText(contentPage.getPageType())) {
            model.addAttribute("errorPageType", "Loại trang không được để trống");
            hasError = true;
        }
        if (!StringUtils.hasText(contentPage.getSlug())) {
            model.addAttribute("errorSlug", "Slug không được để trống");
            hasError = true;
        } else if (contentManagementService.findContentPageBySlug(contentPage.getSlug())
                .filter(item -> currentId == null || !currentId.equals(item.getContentPageId()))
                .isPresent()) {
            model.addAttribute("errorSlug", "Slug đã tồn tại");
            hasError = true;
        }
        if (!StringUtils.hasText(contentPage.getTitle())) {
            model.addAttribute("errorTitle", "Tiêu đề không được để trống");
            hasError = true;
        }
        return hasError;
    }

    private boolean validateFaq(Model model, FaqItem faqItem, Long contentPageId) {
        boolean hasError = false;
        faqItem.setQuestion(normalizeRequired(faqItem.getQuestion()));
        faqItem.setAnswerHtml(normalizeOptional(faqItem.getAnswerHtml()));
        if (contentPageId == null) {
            model.addAttribute("errorContentPage", "Cần chọn trang gắn FAQ");
            hasError = true;
        }
        if (!StringUtils.hasText(faqItem.getQuestion())) {
            model.addAttribute("errorQuestion", "Câu hỏi không được để trống");
            hasError = true;
        }
        if (!StringUtils.hasText(faqItem.getAnswerHtml())) {
            model.addAttribute("errorAnswerHtml", "Câu trả lời không được để trống");
            hasError = true;
        }
        return hasError;
    }

    private String normalizeRequired(String value) {
        return value == null ? "" : value.trim();
    }

    private String normalizeOptional(String value) {
        String normalized = value == null ? null : value.trim();
        return StringUtils.hasText(normalized) ? normalized : null;
    }

    private void applyUploadedBannerImages(Banner banner,
                                           MultipartFile desktopImageFile,
                                           MultipartFile mobileImageFile) {
        if (desktopImageFile != null && !desktopImageFile.isEmpty()) {
            banner.setImageUrl(toProductImageUrl(uploadService.handleSaveUploadFile(desktopImageFile, "products")));
        }
        if (mobileImageFile != null && !mobileImageFile.isEmpty()) {
            banner.setMobileImageUrl(toProductImageUrl(uploadService.handleSaveUploadFile(mobileImageFile, "products")));
        }
    }

    private String toProductImageUrl(String fileName) {
        if (!StringUtils.hasText(fileName)) {
            return null;
        }
        return "/images/products/" + fileName;
    }

    private String toSlug(String value) {
        if (value == null) {
            return "";
        }
        String withoutTone = Normalizer.normalize(value.trim().toLowerCase(), Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .replace("đ", "d");
        return withoutTone.replaceAll("[^a-z0-9\\-]+", "-").replaceAll("(^-|-$)", "");
    }
}
