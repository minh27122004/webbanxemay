package com.gr25.thinkpro.controller.Admin;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class AdminModuleController {

    @GetMapping("/admin/module/content")
    public String getContentPage(Model model) {
        populateModulePage(
                model,
                "Nội dung và banner",
                "CMS",
                        "Cập nhật banner, trang tĩnh, FAQ và nội dung trang đích mà không cần sửa code giao diện.",
                List.of(
                        "Quản lý banner theo vị trí hiển thị",
                        "Trang tĩnh cho FAQ, chính sách, giới thiệu",
                        "Có lịch bật/tắt theo ngày và nhật ký người sửa"
                ),
                List.of(
                        "banners",
                        "content_pages",
                        "faq_items"
                ),
                List.of(
                        "Tạo banner và đặt khoảng thời gian",
                        "Cập nhật slug, tiêu đề SEO, nội dung",
                        "Xuất bản / gỡ xuất bản nội dung",
                        "Gắn FAQ vào từng trang"
                )
        );
        return "admin/module/overview";
    }

    @GetMapping("/admin/module/data-jobs")
    public String getDataJobsPage(Model model) {
        populateModulePage(
                model,
                "Nhập / Xuất dữ liệu",
                "Vận hành dữ liệu",
                "Theo dõi lịch sử nhập xuất Excel, dòng thành công, dòng lỗi và kết quả xử lý theo từng file.",
                List.of(
                        "Nhập sản phẩm, nhà cung cấp, tồn kho",
                        "Xuất đơn hàng, khách hàng, tồn kho",
                        "Lưu nhật ký từng tác vụ và từng dòng lỗi"
                ),
                List.of(
                        "data_jobs",
                        "data_job_errors"
                ),
                List.of(
                        "Tải file lên",
                        "Kiểm tra từng dòng",
                        "Ghi kết quả thành công / thất bại",
                        "Cho phép tải file lỗi để sửa"
                )
        );
        return "admin/module/overview";
    }

    private void populateModulePage(Model model,
                                    String pageTitle,
                                    String pageBadge,
                                    String pageSummary,
                                    List<String> capabilities,
                                    List<String> databaseTables,
                                    List<String> processSteps) {
        model.addAttribute("pageTitle", pageTitle);
        model.addAttribute("pageBadge", pageBadge);
        model.addAttribute("pageSummary", pageSummary);
        model.addAttribute("capabilities", capabilities);
        model.addAttribute("databaseTables", databaseTables);
        model.addAttribute("processSteps", processSteps);
    }
}
