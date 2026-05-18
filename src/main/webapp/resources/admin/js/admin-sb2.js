window.showAdminToast = function (message, type = "info") {
    const toast = document.createElement("div");
    toast.className = `admin-toast admin-toast-${type}`;
    toast.setAttribute("role", type === "error" ? "alert" : "status");
    toast.textContent = message;
    document.body.appendChild(toast);

    window.setTimeout(() => {
        toast.classList.add("is-hiding");
        window.setTimeout(() => toast.remove(), 220);
    }, 3200);
};

(function ($) {
    "use strict";

    function resolvePreview($input) {
        const targetSelector = $input.data("previewTarget");
        if (targetSelector) {
            return $(targetSelector);
        }
        return $input.closest(".admin-image-upload-card").find(".admin-image-preview");
    }

    function getPreviewLabel($preview) {
        return $preview.data("label") || $preview.find("span").first().text() || "Xem trước";
    }

    function setPreviewSource($preview, src, emptyLabel, errorLabel) {
        const image = $preview.find("img");
        const label = $preview.find("span");

        if (!src) {
            image.off("error.adminPreview").attr("src", "").addClass("d-none");
            label.text(emptyLabel).removeClass("d-none");
            return;
        }

        image
            .off("error.adminPreview")
            .on("error.adminPreview", function () {
                image.addClass("d-none");
                label.text(errorLabel).removeClass("d-none");
            })
            .attr("src", src)
            .removeClass("d-none");
        label.addClass("d-none");
    }

    $(function () {
        const path = window.location.pathname;

        $(".admin-sidebar .nav-link[href]").each(function () {
            const href = $(this).attr("href");
            if (!href || href === "#") {
                return;
            }

            const isExactDashboard = href === "/admin" && path === "/admin";
            const isSection = href !== "/admin" && path.indexOf(href) === 0;

            if (isExactDashboard || isSection) {
                $(this).closest(".nav-item").addClass("active");
                $(this).closest(".collapse").addClass("show");
                $(this).closest(".collapse").prev(".nav-link").removeClass("collapsed");
            }
        });

        $(".admin-image-input, .admin-banner-file-input, .admin-logo-file-input").on("change", function () {
            const $input = $(this);
            const file = this.files && this.files[0];
            const preview = resolvePreview($input);
            const emptyLabel = getPreviewLabel(preview);
            const errorLabel = $input.data("errorLabel") || "Không tải được ảnh";

            if (!file) {
                const fallbackSelector = $input.data("fallbackInput");
                const fallbackValue = fallbackSelector ? $(fallbackSelector).val().trim() : "";
                setPreviewSource(preview, fallbackValue, emptyLabel, errorLabel);
                return;
            }

            const reader = new FileReader();
            reader.onload = function (event) {
                setPreviewSource(preview, event.target.result, emptyLabel, errorLabel);
            };
            reader.readAsDataURL(file);
        });

        $(".admin-banner-image-url-input, .admin-logo-url-input").on("input", function () {
            const $input = $(this);
            const preview = resolvePreview($input);
            const value = $input.val().trim();
            const errorLabel = $input.hasClass("admin-logo-url-input")
                ? "Không tải được logo"
                : "Không tải được ảnh";
            setPreviewSource(preview, value, getPreviewLabel(preview), errorLabel);
        });

        $(".admin-banner-image-url-input, .admin-logo-url-input").trigger("input");

        $(".admin-brand-logo-thumb").on("error", function () {
            $(this).addClass("d-none").next(".text-muted").removeClass("d-none");
        }).each(function () {
            if (this.complete && this.naturalWidth === 0) {
                $(this).trigger("error");
            }
        });
    });
})(jQuery);
