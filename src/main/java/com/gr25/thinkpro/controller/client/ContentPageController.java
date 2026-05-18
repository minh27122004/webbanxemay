package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.domain.dto.request.FinanceExampleDto;
import com.gr25.thinkpro.domain.entity.ContentPage;
import com.gr25.thinkpro.domain.entity.FaqItem;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.service.ContentManagementService;
import com.gr25.thinkpro.service.ProductService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequiredArgsConstructor
public class ContentPageController {
    private final ContentManagementService contentManagementService;
    private final ProductService productService;

    @GetMapping({"/p/{slug}", "/page/{slug}"})
    public String getStaticPage(@PathVariable String slug,
                                Model model,
                                RedirectAttributes redirectAttributes) {
        ContentPage page = contentManagementService.getPublishedPageBySlug(slug).orElse(null);
        if (page == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Trang nội dung không tồn tại hoặc chưa publish.");
            return "redirect:/";
        }

        boolean financePage = isFinancePage(page);
        List<FaqItem> faqItems = contentManagementService.getActiveFaqsForPage(page.getContentPageId());
        if (financePage && faqItems.isEmpty()) {
            faqItems = contentManagementService.searchActiveFaqItems("tra gop");
        }

        model.addAttribute("contentPage", page);
        model.addAttribute("faqItems", faqItems);
        model.addAttribute("pageBanners", contentManagementService.getPageBanners(page.getContentPageId()));
        model.addAttribute("financePage", financePage);
        if (financePage) {
            model.addAttribute("financeExamples", buildFinanceExamples());
        }
        return "client/content/detail";
    }

    private boolean isFinancePage(ContentPage page) {
        String joined = String.join(" ",
                page.getSlug() == null ? "" : page.getSlug(),
                page.getTitle() == null ? "" : page.getTitle(),
                page.getSummary() == null ? "" : page.getSummary());
        String normalized = Normalizer.normalize(joined, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .replace('đ', 'd')
                .replace('Đ', 'D')
                .toLowerCase();
        return normalized.contains("tra gop")
                || normalized.contains("tai chinh")
                || normalized.contains("tin dung");
    }

    private List<FinanceExampleDto> buildFinanceExamples() {
        int[] termOptions = {12, 18, 24};
        int downRate = 30;
        List<Product> products = productService.getVisibleProductsSortedByPrice();
        List<FinanceExampleDto> examples = new ArrayList<>();

        for (int i = 0; i < products.size() && i < termOptions.length; i++) {
            Product product = products.get(i);
            long finalPrice = productService.resolveEffectivePrice(product);
            long downPaymentAmount = Math.round(finalPrice * downRate / 100.0);
            int termMonths = termOptions[i];
            long monthlyPaymentAmount = Math.round((finalPrice - downPaymentAmount) / (double) termMonths);
            examples.add(new FinanceExampleDto(
                    product.getProductId(),
                    product.getName(),
                    finalPrice,
                    downRate,
                    downPaymentAmount,
                    termMonths,
                    monthlyPaymentAmount
            ));
        }

        return examples;
    }
}
