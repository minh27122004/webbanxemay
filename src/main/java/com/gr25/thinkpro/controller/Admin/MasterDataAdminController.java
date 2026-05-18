package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.dto.request.BrandAdminDTO;
import com.gr25.thinkpro.domain.dto.request.SupplierAdminDTO;
import com.gr25.thinkpro.domain.entity.Brand;
import com.gr25.thinkpro.domain.entity.Supplier;
import com.gr25.thinkpro.service.AdminMasterDataService;
import com.gr25.thinkpro.service.UploadService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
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

import java.util.Optional;
import java.util.regex.Pattern;

@Controller
@RequiredArgsConstructor
public class MasterDataAdminController {
    private static final int PAGE_SIZE = 10;
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");
    private static final Pattern PHONE_PATTERN = Pattern.compile("^[0-9+\\-\\s]{8,20}$");

    private final AdminMasterDataService adminMasterDataService;
    private final UploadService uploadService;

    @GetMapping("/admin/supplier")
    public String getSupplierPage(Model model,
                                  @RequestParam("page") Optional<String> pageOptional,
                                  @RequestParam(value = "keyword", required = false) String keyword) {
        int page = resolvePage(pageOptional);
        Pageable pageable = PageRequest.of(page - 1, PAGE_SIZE);
        Page<SupplierAdminDTO> supplierPage = adminMasterDataService.searchSuppliers(keyword, pageable);

        model.addAttribute("suppliers", supplierPage.getContent());
        model.addAttribute("supplierSummary", adminMasterDataService.getSupplierSummary());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", supplierPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        return "admin/supplier/show";
    }

    @GetMapping("/admin/supplier/create")
    public String getCreateSupplierPage(Model model) {
        model.addAttribute("newSupplier", new Supplier());
        return "admin/supplier/create";
    }

    @PostMapping("/admin/supplier/create")
    public String createSupplier(Model model,
                                 @ModelAttribute("newSupplier") Supplier supplier,
                                 RedirectAttributes redirectAttributes) {
        if (validateSupplierForm(model, supplier, null)) {
            return "admin/supplier/create";
        }

        adminMasterDataService.saveSupplier(supplier);
        redirectAttributes.addFlashAttribute("successMessage", "Đã thêm nhà cung cấp mới.");
        return "redirect:/admin/supplier";
    }

    @GetMapping("/admin/supplier/update/{id}")
    public String getUpdateSupplierPage(Model model, @PathVariable("id") Long id) {
        model.addAttribute("newSupplier", adminMasterDataService.getSupplierById(id));
        return "admin/supplier/update";
    }

    @PostMapping("/admin/supplier/update/{id}")
    public String updateSupplier(Model model,
                                 @PathVariable("id") Long id,
                                 @ModelAttribute("newSupplier") Supplier supplier,
                                 RedirectAttributes redirectAttributes) {
        Supplier currentSupplier = adminMasterDataService.getSupplierById(id);
        supplier.setSupplierId(currentSupplier.getSupplierId());
        supplier.setCreatedDate(currentSupplier.getCreatedDate());

        if (validateSupplierForm(model, supplier, id)) {
            return "admin/supplier/update";
        }

        adminMasterDataService.saveSupplier(supplier);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật nhà cung cấp.");
        return "redirect:/admin/supplier";
    }

    @GetMapping("/admin/supplier/delete/{id}")
    public String getDeleteSupplierPage(Model model, @PathVariable("id") Long id) {
        Supplier supplier = adminMasterDataService.getSupplierById(id);
        model.addAttribute("supplier", supplier);
        model.addAttribute("linkedProducts", adminMasterDataService.countLinkedProductsForSupplier(id));
        return "admin/supplier/delete";
    }

    @PostMapping("/admin/supplier/delete")
    public String deleteSupplier(@RequestParam("supplierId") Long supplierId,
                                 RedirectAttributes redirectAttributes) {
        long linkedProducts = adminMasterDataService.countLinkedProductsForSupplier(supplierId);
        if (linkedProducts > 0) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Không thể xóa nhà cung cấp đang liên kết với " + linkedProducts + " sản phẩm.");
            return "redirect:/admin/supplier";
        }

        adminMasterDataService.deleteSupplierById(supplierId);
        redirectAttributes.addFlashAttribute("successMessage", "Đã xóa nhà cung cấp.");
        return "redirect:/admin/supplier";
    }

    @GetMapping("/admin/brand")
    public String getBrandPage(Model model,
                               @RequestParam("page") Optional<String> pageOptional,
                               @RequestParam(value = "keyword", required = false) String keyword) {
        int page = resolvePage(pageOptional);
        Pageable pageable = PageRequest.of(page - 1, PAGE_SIZE);
        Page<BrandAdminDTO> brandPage = adminMasterDataService.searchBrands(keyword, pageable);

        model.addAttribute("brands", brandPage.getContent());
        model.addAttribute("brandSummary", adminMasterDataService.getBrandSummary());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", brandPage.getTotalPages());
        model.addAttribute("keyword", keyword == null ? "" : keyword.trim());
        return "admin/brand/show";
    }

    @GetMapping("/admin/brand/create")
    public String getCreateBrandPage(Model model) {
        model.addAttribute("newBrand", new Brand());
        return "admin/brand/create";
    }

    @PostMapping("/admin/brand/create")
    public String createBrand(Model model,
                              @ModelAttribute("newBrand") Brand brand,
                              @RequestParam(value = "logoFile", required = false) MultipartFile logoFile,
                              RedirectAttributes redirectAttributes) {
        applyUploadedBrandLogo(brand, logoFile);
        if (validateBrandForm(model, brand, null)) {
            return "admin/brand/create";
        }

        adminMasterDataService.saveBrand(brand);
        redirectAttributes.addFlashAttribute("successMessage", "Đã thêm thương hiệu mới.");
        return "redirect:/admin/brand";
    }

    @GetMapping("/admin/brand/update/{id}")
    public String getUpdateBrandPage(Model model, @PathVariable("id") Long id) {
        model.addAttribute("newBrand", adminMasterDataService.getBrandById(id));
        return "admin/brand/update";
    }

    @PostMapping("/admin/brand/update/{id}")
    public String updateBrand(Model model,
                              @PathVariable("id") Long id,
                              @ModelAttribute("newBrand") Brand brand,
                              @RequestParam(value = "logoFile", required = false) MultipartFile logoFile,
                              RedirectAttributes redirectAttributes) {
        Brand currentBrand = adminMasterDataService.getBrandById(id);
        brand.setBrandId(currentBrand.getBrandId());
        brand.setCreatedDate(currentBrand.getCreatedDate());

        applyUploadedBrandLogo(brand, logoFile);
        if (validateBrandForm(model, brand, id)) {
            return "admin/brand/update";
        }

        adminMasterDataService.saveBrand(brand);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật thương hiệu.");
        return "redirect:/admin/brand";
    }

    @GetMapping("/admin/brand/delete/{id}")
    public String getDeleteBrandPage(Model model, @PathVariable("id") Long id) {
        Brand brand = adminMasterDataService.getBrandById(id);
        model.addAttribute("brand", brand);
        model.addAttribute("linkedProducts", adminMasterDataService.countLinkedProductsForBrand(id));
        return "admin/brand/delete";
    }

    @PostMapping("/admin/brand/delete")
    public String deleteBrand(@RequestParam("brandId") Long brandId,
                              RedirectAttributes redirectAttributes) {
        long linkedProducts = adminMasterDataService.countLinkedProductsForBrand(brandId);
        if (linkedProducts > 0) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Không thể xóa thương hiệu đang liên kết với " + linkedProducts + " sản phẩm.");
            return "redirect:/admin/brand";
        }

        adminMasterDataService.deleteBrandById(brandId);
        redirectAttributes.addFlashAttribute("successMessage", "Đã xóa thương hiệu.");
        return "redirect:/admin/brand";
    }

    private int resolvePage(Optional<String> pageOptional) {
        try {
            if (pageOptional.isPresent()) {
                return Math.max(Integer.parseInt(pageOptional.get()), 1);
            }
        } catch (Exception ignored) {
        }
        return 1;
    }

    private boolean validateBrandForm(Model model, Brand brand, Long currentBrandId) {
        boolean hasError = false;

        String name = normalizeRequired(brand.getName());
        String code = normalizeRequired(brand.getCode());
        brand.setName(name);
        brand.setCode(code);
        brand.setLogoUrl(normalizeOptional(brand.getLogoUrl()));
        brand.setDescription(normalizeOptional(brand.getDescription()));

        if (!StringUtils.hasText(name)) {
            model.addAttribute("errorName", "Tên thương hiệu không được để trống");
            hasError = true;
        } else if (adminMasterDataService.findBrandByName(name)
                .filter(item -> isDifferentEntity(currentBrandId, item.getBrandId()))
                .isPresent()) {
            model.addAttribute("errorName", "Tên thương hiệu đã tồn tại");
            hasError = true;
        }

        if (!StringUtils.hasText(code)) {
            model.addAttribute("errorCode", "Mã thương hiệu không được để trống");
            hasError = true;
        } else if (adminMasterDataService.findBrandByCode(code)
                .filter(item -> isDifferentEntity(currentBrandId, item.getBrandId()))
                .isPresent()) {
            model.addAttribute("errorCode", "Mã thương hiệu đã tồn tại");
            hasError = true;
        }

        return hasError;
    }

    private boolean validateSupplierForm(Model model, Supplier supplier, Long currentSupplierId) {
        boolean hasError = false;

        String supplierCode = normalizeRequired(supplier.getSupplierCode());
        String supplierName = normalizeRequired(supplier.getSupplierName());
        String email = normalizeOptional(supplier.getEmail());
        String phone = normalizeOptional(supplier.getPhone());

        supplier.setSupplierCode(supplierCode);
        supplier.setSupplierName(supplierName);
        supplier.setContactName(normalizeOptional(supplier.getContactName()));
        supplier.setPhone(phone);
        supplier.setEmail(email);
        supplier.setAddress(normalizeOptional(supplier.getAddress()));
        supplier.setTaxCode(normalizeOptional(supplier.getTaxCode()));
        supplier.setNote(normalizeOptional(supplier.getNote()));

        if (!StringUtils.hasText(supplierCode)) {
            model.addAttribute("errorSupplierCode", "Mã nhà cung cấp không được để trống");
            hasError = true;
        } else if (adminMasterDataService.findSupplierByCode(supplierCode)
                .filter(item -> isDifferentEntity(currentSupplierId, item.getSupplierId()))
                .isPresent()) {
            model.addAttribute("errorSupplierCode", "Mã nhà cung cấp đã tồn tại");
            hasError = true;
        }

        if (!StringUtils.hasText(supplierName)) {
            model.addAttribute("errorSupplierName", "Tên nhà cung cấp không được để trống");
            hasError = true;
        }

        if (StringUtils.hasText(email)) {
            if (!EMAIL_PATTERN.matcher(email).matches()) {
                model.addAttribute("errorEmail", "Email không đúng định dạng");
                hasError = true;
            } else if (adminMasterDataService.findSupplierByEmail(email)
                    .filter(item -> isDifferentEntity(currentSupplierId, item.getSupplierId()))
                    .isPresent()) {
                model.addAttribute("errorEmail", "Email nhà cung cấp đã tồn tại");
                hasError = true;
            }
        }

        if (StringUtils.hasText(phone) && !PHONE_PATTERN.matcher(phone).matches()) {
            model.addAttribute("errorPhone", "Số điện thoại không đúng định dạng");
            hasError = true;
        }

        return hasError;
    }

    private boolean isDifferentEntity(Long currentId, Long existingId) {
        return currentId == null || !currentId.equals(existingId);
    }

    private String normalizeRequired(String value) {
        return value == null ? "" : value.trim();
    }

    private String normalizeOptional(String value) {
        String normalized = value == null ? null : value.trim();
        return StringUtils.hasText(normalized) ? normalized : null;
    }

    private void applyUploadedBrandLogo(Brand brand, MultipartFile logoFile) {
        if (logoFile == null || logoFile.isEmpty()) {
            return;
        }
        brand.setLogoUrl(toBrandImageUrl(uploadService.handleSaveUploadFile(logoFile, "brands")));
    }

    private String toBrandImageUrl(String fileName) {
        if (!StringUtils.hasText(fileName)) {
            return null;
        }
        return "/images/brands/" + fileName;
    }
}
