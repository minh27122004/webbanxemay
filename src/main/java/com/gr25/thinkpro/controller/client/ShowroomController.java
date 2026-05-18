package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.domain.dto.request.ProductCriteriaDto;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.service.ProductService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class ShowroomController {
    private final ProductService productService;

    @GetMapping("/showroom")
    public String getShowroomPage(Model model) {
        Page<Product> showroomPage = productService.findProduct(
                new ProductCriteriaDto(),
                PageRequest.of(0, 6, Sort.by(Sort.Order.desc("productId")))
        );
        List<Product> showcaseProducts = showroomPage.getContent();

        model.addAttribute("showcaseProducts", showcaseProducts);
        model.addAttribute("showroomHeroProduct", showcaseProducts.isEmpty() ? null : showcaseProducts.get(0));
        model.addAttribute("showroomFeaturedCount", showcaseProducts.size());
        return "client/showroom/index";
    }
}
