package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.domain.dto.request.ProductCriteriaDto;
import com.gr25.thinkpro.domain.entity.Category;
import com.gr25.thinkpro.domain.entity.FeedBack;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.service.CategoryService;
import com.gr25.thinkpro.service.FeedBackService;
import com.gr25.thinkpro.service.ProductService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class ProductController {
    private final ProductService productService;
    private final CategoryService categoryService;
    private final FeedBackService feedBackService;

    @GetMapping({"/products", "/home"})
    public String getProductsPage(Model model, @ModelAttribute ProductCriteriaDto productCriteriaDto,
                                  @RequestParam(name = "pageNum") Optional<Integer> pageNum,
                                  @RequestParam(name = "sortBy") Optional<String> sortBy,
                                  @RequestParam(name = "clearFilters", defaultValue = "false") boolean clearFilters,
                                  HttpServletRequest request) {

        HttpSession session = request.getSession();
        if (clearFilters) {
            session.removeAttribute("name");
            session.removeAttribute("category");
            session.removeAttribute("finalPrice");
            session.removeAttribute("stock");
            session.removeAttribute("sortBy");
            productCriteriaDto = new ProductCriteriaDto();
        }

        int requestedPage = pageNum.orElse(1);
        if (requestedPage < 1) {
            requestedPage = 1;
        }

        if (productCriteriaDto.getName() != null) {
            if (productCriteriaDto.getName().trim().isEmpty()) {
                session.removeAttribute("name");
                productCriteriaDto.setName(null);
            } else {
                String normalizedName = productCriteriaDto.getName().trim();
                session.setAttribute("name", normalizedName);
                productCriteriaDto.setName(normalizedName);
            }
        } else if (session.getAttribute("name") != null) {
            productCriteriaDto.setName((String) session.getAttribute("name"));
        }

        if (productCriteriaDto.getCategory() != null && !productCriteriaDto.getCategory().isEmpty()) {
            if (productCriteriaDto.getCategory().trim().isEmpty()) {
                session.removeAttribute("category");
                productCriteriaDto.setCategory(null);
            } else {
                session.setAttribute("category", productCriteriaDto.getCategory());
            }
        } else if (session.getAttribute("category") != null) {
            productCriteriaDto.setCategory((String) session.getAttribute("category"));
        }

        if (productCriteriaDto.getPrice() != null && !productCriteriaDto.getPrice().isEmpty()) {
            if (productCriteriaDto.getPrice().trim().isEmpty()) {
                session.removeAttribute("finalPrice");
                productCriteriaDto.setPrice(null);
            } else {
                session.setAttribute("finalPrice", productCriteriaDto.getPrice());
            }
        } else if (session.getAttribute("finalPrice") != null) {
            productCriteriaDto.setPrice((String) session.getAttribute("finalPrice"));
        }

        if (productCriteriaDto.getStock() != null && !productCriteriaDto.getStock().isEmpty()) {
            if (productCriteriaDto.getStock().trim().isEmpty()) {
                session.removeAttribute("stock");
                productCriteriaDto.setStock(null);
            } else {
                session.setAttribute("stock", productCriteriaDto.getStock());
            }
        } else if (session.getAttribute("stock") != null) {
            productCriteriaDto.setStock((String) session.getAttribute("stock"));
        }

        String selectedSortBy = sortBy.orElse(null);
        if (selectedSortBy != null) {
            if (selectedSortBy.trim().isEmpty()) {
                session.removeAttribute("sortBy");
                selectedSortBy = " ";
            } else {
                session.setAttribute("sortBy", selectedSortBy);
            }
        } else if (session.getAttribute("sortBy") != null) {
            selectedSortBy = (String) session.getAttribute("sortBy");
        }

        if (selectedSortBy == null) {
            selectedSortBy = " ";
        }

        String sort = "createdDate";
        boolean isAsc = false;
        if (!selectedSortBy.trim().isEmpty()) {
            switch (selectedSortBy) {
                case "desc":
                    sort = "finalPrice";
                    isAsc = false;
                    break;
                case "asc":
                    sort = "finalPrice";
                    isAsc = true;
                    break;
                default:
                    sort = "createdDate";
                    isAsc = false;
                    break;
            }
        }

        PageRequest pageRequest = PageRequest.of(requestedPage - 1, 8,
                isAsc ? Sort.by(sort).ascending() : Sort.by(sort).descending());
        Page<Product> page = productService.findProduct(productCriteriaDto, pageRequest);
        List<Category> categories = categoryService.findAll();

        model.addAttribute("products", page.getContent());
        model.addAttribute("currentPage", page.getNumber() + 1);
        model.addAttribute("totalPages", page.getTotalPages());
        model.addAttribute("totalProducts", page.getTotalElements());
        model.addAttribute("categories", categories);
        model.addAttribute("selectedCategory", productCriteriaDto.getCategory());
        model.addAttribute("selectedSortBy", selectedSortBy);
        model.addAttribute("selectedPrice", productCriteriaDto.getPrice());
        model.addAttribute("selectedStock", productCriteriaDto.getStock());
        model.addAttribute("searchName", productCriteriaDto.getName());
        return "client/homepage/index";
    }


    @GetMapping("/product/{id}")
    public String getProductPage(Model model, @PathVariable(name = "id") long id, @RequestParam(name = "pageNum") Optional<Integer> pageNum) {
        Product pr = this.productService.findProductById(id);
        List<Category> categories = categoryService.findAll();
        if(!pageNum.isPresent()) {
           pageNum=Optional.of(1);
        }
        PageRequest pageRequest = PageRequest.of(pageNum.get()-1, 2);

        Page<FeedBack> page = feedBackService.findByProductId(id, pageRequest);
        float rate = feedBackService.getAvgRateByProductId(id).orElse(5.0f);
        model.addAttribute("rate", rate);
        model.addAttribute("categories", categories);
        model.addAttribute("feedbacks", page.getContent());
        model.addAttribute("product", pr);
        model.addAttribute("id", id);
        model.addAttribute("currentPage", page.getNumber()+1);
        model.addAttribute("totalPages", page.getTotalPages());

        return "client/product/detail";
    }
}
