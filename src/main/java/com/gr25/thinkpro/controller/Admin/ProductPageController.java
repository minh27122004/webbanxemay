package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.dto.request.ProductAdminRowDTO;
import com.gr25.thinkpro.domain.entity.Category;
import com.gr25.thinkpro.domain.entity.Image;
import com.gr25.thinkpro.domain.entity.Product;
import com.gr25.thinkpro.service.CategoryService;
import com.gr25.thinkpro.service.ImageService;
import com.gr25.thinkpro.service.ProductService;
import com.gr25.thinkpro.service.UploadService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Optional;

@Slf4j
@Controller
@RequiredArgsConstructor
public class ProductPageController {
    private final ProductService productService;
    private final CategoryService categoryService;
    private final ImageService imageService;
    private final UploadService uploadService;
    private static final int PRODUCT_PAGE_SIZE = 8;
    private static final int PRODUCT_IMAGE_COUNT = 3;

    @GetMapping("/admin/product")
    public String getProductPage(Model model,
                                 @RequestParam("page") Optional<String> pageOptional,
                                 @RequestParam(value = "keyword", required = false) String keyword,
                                 @RequestParam(value = "categoryId", required = false) Long categoryId,
                                 @RequestParam(value = "stockStatus", required = false) String stockStatus,
                                 @RequestParam(value = "saleStatus", required = false) String saleStatus) {
        int page = 1;
        try {
            if (pageOptional.isPresent()) {
                page = Integer.parseInt(pageOptional.get());
            }
        } catch (Exception ignored) {
        }
        page = Math.max(page, 1);

        Pageable pageable = PageRequest.of(page - 1, PRODUCT_PAGE_SIZE);
        Page<ProductAdminRowDTO> productsPage = this.productService.searchAdminProductRows(keyword, categoryId, stockStatus, saleStatus, pageable);
        List<ProductAdminRowDTO> products = productsPage.getContent();

        model.addAttribute("products", products);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", productsPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("stockStatus", stockStatus == null ? "" : stockStatus.trim());
        model.addAttribute("saleStatus", saleStatus == null ? "" : saleStatus.trim());
        model.addAttribute("categories", this.categoryService.getCategories());
        model.addAttribute("productSummary", this.productService.getAdminProductSummary());
        return "admin/product/show";
    }

    @GetMapping("/admin/product/{Id}")
    public String detailProductPage(@PathVariable("Id") long Id, Model model) {
        Product product = this.productService.getProductById(Id);
        model.addAttribute("product", product);
        return "admin/product/detail";
    }

    @GetMapping("/admin/product/create")
    public String getcreateProductPage(Model model) {
        Product product = new Product();

        List<Image> images = new ArrayList<>();

        List<Category> categories = this.categoryService.getCategories();
        model.addAttribute("categories", categories);
        model.addAttribute("newProduct", product);
        model.addAttribute("images", images);
        model.addAttribute("productImageCount", PRODUCT_IMAGE_COUNT);
        return "admin/product/create";
    }


    @Transactional
    @PostMapping("/admin/product/create")
    public String createProduct(Model model,
                                @ModelAttribute("newProduct") Product product,
                                @RequestParam("imageFiles") List<MultipartFile> imageFiles,
                                RedirectAttributes redirectAttributes) {
        log.info("Received product: {}", product);
        log.info("Received images: {}", imageFiles);


        Category categoryName = categoryService.getCategoryByName(product.getCategory().getName());
        List<Category> categories = this.categoryService.getCategories();
        model.addAttribute("categories", categories);

        boolean hasError = false; // Biến kiểm tra xem có lỗi hay không

        // Kiểm tra các lỗi và thêm vào RedirectAttributes
        if (product.getName() == null || product.getName().isEmpty()) {
            redirectAttributes.addFlashAttribute("errorName", "Tên sản phẩm không được để trống");
            hasError = true;
        }
        if (product.getDescription() == null || product.getDescription().isEmpty()) {
            redirectAttributes.addFlashAttribute("errorDescription", "Mô tả không được để trống");
            hasError = true;
        }
        if (product.getPrice() <= 0) {
            redirectAttributes.addFlashAttribute("errorPrice", "Giá sản phẩm phải lớn hơn 0");
            hasError = true;
        }
        if (product.getQuantity() <= 0) {
            redirectAttributes.addFlashAttribute("errorQuantity", "Số lượng sản phẩm phải lớn hơn 0");
            hasError = true;
        }
        if (product.getDiscount() < 0 || product.getDiscount() > 100) {
            redirectAttributes.addFlashAttribute("errorDiscount", "Giảm giá phải nằm trong khoảng 0-100%");
            hasError = true;
        }

        // Kiểm tra các lỗi từ service, nếu có lỗi, thêm vào RedirectAttributes
        this.productService.rqProduct(product, redirectAttributes);

        // Kiểm tra số lượng ảnh, nếu không đủ 3 ảnh, thêm thông báo lỗi
        if (countSelectedImages(imageFiles) != PRODUCT_IMAGE_COUNT) {
            redirectAttributes.addFlashAttribute("errorImage", "Vui lòng chọn đủ " + PRODUCT_IMAGE_COUNT + " ảnh cho sản phẩm");
            hasError = true;
        }

        // Nếu có lỗi, trả về trang tạo sản phẩm với thông báo lỗi
        if (hasError || redirectAttributes.containsAttribute("errorName") ||
                redirectAttributes.containsAttribute("errorDescription") ||
                redirectAttributes.containsAttribute("errorPrice") ||
                redirectAttributes.containsAttribute("errorQuantity") ||
                redirectAttributes.containsAttribute("errorDiscount") ||
                redirectAttributes.containsAttribute("errorImage")) {
            return "redirect:/admin/product/create"; // Trả về lại trang tạo sản phẩm với các thông báo lỗi
        }

        // Nếu không có lỗi, tiếp tục lưu sản phẩm
        List<String> uploadedImageUrls = new ArrayList<>();
        for (MultipartFile file : imageFiles) {
            if (!file.isEmpty()) {
                try {
                    uploadedImageUrls.add(this.uploadService.handleSaveUploadFile(file, "products"));
                } catch (RuntimeException exception) {
                    redirectAttributes.addFlashAttribute("errorImage", exception.getMessage());
                    return "redirect:/admin/product/create";
                }
            }
        }

        product.setCreatedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        product.setLastModifiedDate(LocalDateTime.ofInstant(new Date().toInstant(), ZoneId.systemDefault()));
        product.setCategory(categoryName);

        // Lưu sản phẩm vào cơ sở dữ liệu
        productService.applyFinalPrice(product);
        productService.saveProduct(product);

        // Lưu hình ảnh (nếu có)
        List<Image> images = new ArrayList<>();
        for (String url : uploadedImageUrls) {
            Image image = new Image();
            image.setUrl(url);
            image.setProduct(product);
            imageService.saveImage(image);
            images.add(image);
        }

        // Cập nhật giá cuối cùng của sản phẩm
        product.setImages(images);
        productService.saveProduct(product); // Lưu lại sản phẩm với hình ảnh

        return "redirect:/admin/product"; // Redirect đến trang danh sách sản phẩm
    }

    @GetMapping("/admin/product/delete/{id}")
    public String getdeleteProductPage(Model model, @PathVariable("id") long id) {
        model.addAttribute("id", id);
        model.addAttribute("newProduct", new Product());
        return "admin/product/delete";
    }

    @Transactional
    @PostMapping("/admin/product/delete")
    public String postdeleteProductPage(Model model, @ModelAttribute("newProduct") Product product) {
        this.productService.deleteProduct(product.getProductId());
        return "redirect:/admin/product";
    }

    @PostMapping("/admin/product/bulk-hide")
    public String bulkHideProducts(@RequestParam(value = "productIds", required = false) List<Long> productIds,
                                   @RequestParam(value = "keyword", required = false) String keyword,
                                   @RequestParam(value = "categoryId", required = false) Long categoryId,
                                   @RequestParam(value = "stockStatus", required = false) String stockStatus,
                                   @RequestParam(value = "saleStatus", required = false) String saleStatus,
                                   RedirectAttributes redirectAttributes) {
        if (productIds == null || productIds.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Chọn ít nhất 1 sản phẩm để ẩn.");
        } else {
            this.productService.bulkHideProducts(productIds);
            redirectAttributes.addFlashAttribute("successMessage", "Đã ẩn " + productIds.size() + " sản phẩm.");
        }
        redirectAttributes.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        if (categoryId != null) {
            redirectAttributes.addAttribute("categoryId", categoryId);
        }
        redirectAttributes.addAttribute("stockStatus", stockStatus == null ? "" : stockStatus.trim());
        redirectAttributes.addAttribute("saleStatus", saleStatus == null ? "" : saleStatus.trim());
        return "redirect:/admin/product";
    }
    @GetMapping("/admin/product/update/{id}")
    public String getUpdateProductPage(Model model, @PathVariable long id) {
        Product currentProduct = this.productService.findProductById(id);
        model.addAttribute("newProduct", currentProduct);
        model.addAttribute("id", currentProduct.getProductId());
        List<Category> categories = this.categoryService.getCategories();
        model.addAttribute("categories", categories);
        model.addAttribute("productImageCount", PRODUCT_IMAGE_COUNT);
        return "admin/product/update";
    }

    @PostMapping("/admin/product/update/{id}")
    public String handleUpdateProduct(Model model,
                                      @ModelAttribute("newProduct") @Valid Product product,
                                      BindingResult newProductBindingResult,
                                      @PathVariable("id") long id,
                                      @RequestParam("imageFiles") List<MultipartFile> imageFiles,
                                      RedirectAttributes redirectAttributes) {
        boolean hasError = false;

        // Kiểm tra các trường dữ liệu
        if (product.getName() == null || product.getName().isEmpty()) {
            redirectAttributes.addFlashAttribute("errorName", "Tên sản phẩm không được để trống");
            hasError = true;
        }
        if (product.getDescription() == null || product.getDescription().isEmpty()) {
            redirectAttributes.addFlashAttribute("errorDescription", "Mô tả không được để trống");
            hasError = true;
        }
        if (product.getPrice() == 0) {
            redirectAttributes.addFlashAttribute("errorPrice", "Giá sản phẩm không được để trống");
            hasError = true;
        } else if (product.getPrice() <= 0) {
            redirectAttributes.addFlashAttribute("errorPrice", "Giá sản phẩm phải lớn hơn 0");
            hasError = true;
        } else {
            try {
                Long.parseLong(String.valueOf(product.getPrice()));
            } catch (NumberFormatException e) {
                redirectAttributes.addFlashAttribute("errorPrice", "Giá sản phẩm phải là số");
                hasError = true;
            }
        }

        if (product.getQuantity() == 0) {
            redirectAttributes.addFlashAttribute("errorQuantity", "Số lượng sản phẩm không được để trống");
            hasError = true;
        } else if (product.getQuantity() <= 0) {
            redirectAttributes.addFlashAttribute("errorQuantity", "Số lượng sản phẩm phải lớn hơn 0");
            hasError = true;
        } else {
            try {
                Long.parseLong(String.valueOf(product.getQuantity()));
            } catch (NumberFormatException e) {
                redirectAttributes.addFlashAttribute("errorQuantity", "Số lượng sản phẩm phải là số");
                hasError = true;
            }
        }

        if (product.getDiscount() < 0 || product.getDiscount() > 100) {
            redirectAttributes.addFlashAttribute("errorDiscount", "Giảm giá phải nằm trong khoảng 0-100%");
            hasError = true;
        } else {
            try {
                Double.parseDouble(String.valueOf(product.getDiscount()));
            } catch (NumberFormatException e) {
                redirectAttributes.addFlashAttribute("errorDiscount", "Giảm giá phải là số");
                hasError = true;
            }
        }

        // Nếu có lỗi, trả về lại trang cập nhật với các thông báo lỗi
        int selectedImageCount = countSelectedImages(imageFiles);
        if (selectedImageCount > 0 && selectedImageCount != PRODUCT_IMAGE_COUNT) {
            redirectAttributes.addFlashAttribute("errorImage", "Nếu thay ảnh, vui lòng chọn đủ " + PRODUCT_IMAGE_COUNT + " ảnh");
            hasError = true;
        }

        if (hasError) {
            return "redirect:/admin/product/update/" + id;
        }

        Category categoryName = categoryService.getCategoryByName(product.getCategory().getName());

        List<Category> categories = this.categoryService.getCategories();
        model.addAttribute("categories", categories);
        model.addAttribute("productImageCount", PRODUCT_IMAGE_COUNT);
        if (newProductBindingResult.hasErrors()) {
            return "admin/product/update";
        }
        List<Image> images = new ArrayList<>();

        Product currentProduct = this.productService.findProductById(id);
        if (currentProduct != null) {
            // update new image

            currentProduct.setName(product.getName());
            currentProduct.setPrice(product.getPrice());
            currentProduct.setQuantity(product.getQuantity());
            currentProduct.setDiscount(product.getDiscount());
            currentProduct.setDescription(product.getDescription());
            currentProduct.setCategory(categoryName);

            boolean isDelete = false;
            for (MultipartFile file : imageFiles) {
                if (!file.isEmpty()) {
                    isDelete = true;
                    break;
                }
            }
            if (isDelete) {
                imageService.deleteImagesByProductId(currentProduct.getProductId());
            }
            for (MultipartFile file : imageFiles) {
                if (!file.isEmpty()) {
                    Image image = new Image();
                    String url;
                    try {
                        url = this.uploadService.handleSaveUploadFile(file, "products");
                    } catch (RuntimeException exception) {
                        redirectAttributes.addFlashAttribute("errorImage", exception.getMessage());
                        return "redirect:/admin/product/update/" + id;
                    }
                    image.setUrl(url);
                    image.setProduct(currentProduct);
                    imageService.saveImage(image);
                    images.add(image);
                }
            }

            if (isDelete) {
                currentProduct.setImages(images);
            }
            productService.applyFinalPrice(currentProduct);
            this.productService.saveProduct(currentProduct);
        }

        return "redirect:/admin/product";
    }

    private int countSelectedImages(List<MultipartFile> imageFiles) {
        if (imageFiles == null) {
            return 0;
        }
        return (int) imageFiles.stream()
                .filter(file -> file != null && !file.isEmpty())
                .count();
    }

}
