package com.gr25.thinkpro.controller.Admin;

import com.gr25.thinkpro.domain.entity.DataJob;
import com.gr25.thinkpro.service.DataOperationService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class DataJobAdminController {
    private static final int DATA_JOB_PAGE_SIZE = 8;
    private static final MediaType EXCEL_MEDIA_TYPE = MediaType.parseMediaType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");

    private final DataOperationService dataOperationService;

    @GetMapping("/admin/data-jobs")
    public String getDataJobsPage(Model model,
                                  @RequestParam("page") Optional<String> pageOptional,
                                  @RequestParam(value = "jobId", required = false) Long jobId) {
        int page = 1;
        try {
            if (pageOptional.isPresent()) {
                page = Integer.parseInt(pageOptional.get());
            }
        } catch (Exception ignored) {
        }
        page = Math.max(page, 1);

        Pageable pageable = PageRequest.of(page - 1, DATA_JOB_PAGE_SIZE);
        Page<DataJob> jobsPage = dataOperationService.getJobs(pageable);

        model.addAttribute("jobs", jobsPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", jobsPage.getTotalPages());
        model.addAttribute("importTypes", importTypes());
        model.addAttribute("exportTypes", exportTypes());
        model.addAttribute("selectedJob", jobId == null ? null : dataOperationService.getJob(jobId).orElse(null));
        model.addAttribute("selectedErrors", jobId == null ? null : dataOperationService.getErrors(jobId));
        return "admin/data-jobs/index";
    }

    @PostMapping("/admin/data-jobs/import")
    public String importFile(@RequestParam("dataType") String dataType,
                             @RequestParam("file") MultipartFile file,
                             Authentication authentication,
                             RedirectAttributes redirectAttributes) {
        try {
            DataJob job = dataOperationService.importFile(dataType, file, resolveUsername(authentication));
            redirectAttributes.addFlashAttribute("successMessage", job.getMessage());
            return "redirect:/admin/data-jobs?jobId=" + job.getDataJobId();
        } catch (Exception ex) {
            redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
            return "redirect:/admin/data-jobs";
        }
    }

    @GetMapping("/admin/data-jobs/export/{dataType}")
    public ResponseEntity<byte[]> exportData(@PathVariable("dataType") String dataType,
                                             Authentication authentication) {
        DataOperationService.ExportFile exportFile = dataOperationService.exportData(dataType, resolveUsername(authentication));
        return excelResponse(exportFile);
    }

    @GetMapping("/admin/data-jobs/template/{dataType}")
    public ResponseEntity<byte[]> downloadTemplate(@PathVariable("dataType") String dataType) {
        return excelResponse(dataOperationService.buildTemplate(dataType));
    }

    @GetMapping("/admin/data-jobs/{jobId}/errors")
    public ResponseEntity<byte[]> downloadErrors(@PathVariable("jobId") Long jobId) {
        return excelResponse(dataOperationService.buildErrorFile(jobId));
    }

    private ResponseEntity<byte[]> excelResponse(DataOperationService.ExportFile exportFile) {
        return ResponseEntity.ok()
                .contentType(EXCEL_MEDIA_TYPE)
                .header(HttpHeaders.CONTENT_DISPOSITION, ContentDisposition.attachment()
                        .filename(exportFile.fileName())
                        .build()
                        .toString())
                .body(exportFile.content());
    }

    private String resolveUsername(Authentication authentication) {
        return authentication == null ? "system" : authentication.getName();
    }

    private Map<String, String> importTypes() {
        Map<String, String> types = new LinkedHashMap<>();
        types.put("PRODUCT", "Sản phẩm");
        types.put("SUPPLIER", "Nhà cung cấp");
        types.put("INVENTORY", "Tồn kho");
        return types;
    }

    private Map<String, String> exportTypes() {
        Map<String, String> types = new LinkedHashMap<>();
        types.put("PRODUCT", "Sản phẩm");
        types.put("ORDER", "Đơn hàng");
        types.put("CUSTOMER", "Khách hàng");
        types.put("INVENTORY", "Tồn kho");
        return types;
    }
}
