<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <title>Banner - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
</head>
<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp"/>
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp"/>
            <main>
                <div class="container-fluid px-4">
                    <c:set var="isUpdate" value="${not empty banner.bannerId}"/>
                    <h1 class="h3 mb-4 text-gray-800">${isUpdate ? 'Cập nhật banner' : 'Tạo banner'}</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item"><a href="/admin/content">Nội dung</a></li>
                        <li class="breadcrumb-item active">Banner</li>
                    </ol>

                    <div class="row justify-content-center">
                        <div class="col-xl-10 col-lg-11">
                            <div class="card shadow mb-4 admin-form-card">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">Thông tin banner</h6>
                                </div>
                                <div class="card-body">
                                    <c:url var="formAction" value="${isUpdate ? '/admin/content/banner/update/' : '/admin/content/banner/create'}${isUpdate ? banner.bannerId : ''}"/>
                                    <form:form action="${formAction}" method="post" modelAttribute="banner" enctype="multipart/form-data">
                                        <div class="row">
                                            <div class="form-group col-md-6">
                                                <label>Tiêu đề</label>
                                                <form:input path="title" class="form-control" placeholder="Ví dụ: Ưu đãi xe máy mới tháng này"/>
                                                <c:if test="${not empty errorTitle}"><div class="mt-1 text-danger">${errorTitle}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-3">
                                                <label>Gắn vào trang</label>
                                                <select class="form-control" name="contentPageId">
                                                    <option value="">-- Chọn trang --</option>
                                                    <c:forEach var="page" items="${contentPages}">
                                                        <option value="${page.contentPageId}"
                                                                <c:if test="${not empty banner.contentPage and banner.contentPage.contentPageId == page.contentPageId}">selected</c:if>>
                                                            ${page.title} (/${page.slug})
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                            <div class="form-group col-md-3">
                                                <label>Vị trí trên trang</label>
                                                <select class="form-control" name="pagePosition">
                                                    <option value="TOP" <c:if test="${banner.pagePosition == 'TOP'}">selected</c:if>>Đầu trang</option>
                                                    <option value="MIDDLE" <c:if test="${empty banner.pagePosition or banner.pagePosition == 'MIDDLE'}">selected</c:if>>Giữa trang</option>
                                                    <option value="BOTTOM" <c:if test="${banner.pagePosition == 'BOTTOM'}">selected</c:if>>Cuối trang</option>
                                                </select>
                                            </div>
                                            <div class="form-group col-12">
                                                <label>Ảnh banner</label>
                                                <p class="text-muted small mb-3">Có thể nhập đường dẫn có sẵn hoặc tải ảnh mới. Nếu không có ảnh mobile, banner sẽ dùng ảnh desktop.</p>
                                                <div class="admin-banner-upload-grid">
                                                    <div class="admin-image-upload-card admin-banner-upload-card">
                                                        <div class="admin-image-preview admin-banner-preview" id="bannerDesktopPreview" data-label="Ảnh desktop">
                                                            <img src="${banner.imageUrl}" alt="Ảnh desktop xem trước" class="${not empty banner.imageUrl ? '' : 'd-none'}"/>
                                                            <span class="${not empty banner.imageUrl ? 'd-none' : ''}">Ảnh desktop</span>
                                                        </div>
                                                        <input type="file"
                                                               name="desktopImageFile"
                                                               accept="image/*"
                                                               class="form-control admin-banner-file-input"
                                                               data-preview-target="#bannerDesktopPreview"
                                                               data-fallback-input="#imageUrl"/>
                                                        <small class="form-text text-muted">Banner ngang, ví dụ: `/images/products/honda-adv-160-brown.png`</small>
                                                    </div>
                                                    <div class="admin-image-upload-card admin-banner-upload-card">
                                                        <div class="admin-image-preview admin-banner-preview admin-banner-preview-mobile" id="bannerMobilePreview" data-label="Ảnh mobile">
                                                            <img src="${banner.mobileImageUrl}" alt="Ảnh mobile xem trước" class="${not empty banner.mobileImageUrl ? '' : 'd-none'}"/>
                                                            <span class="${not empty banner.mobileImageUrl ? 'd-none' : ''}">Ảnh mobile</span>
                                                        </div>
                                                        <input type="file"
                                                               name="mobileImageFile"
                                                               accept="image/*"
                                                               class="form-control admin-banner-file-input"
                                                               data-preview-target="#bannerMobilePreview"
                                                               data-fallback-input="#mobileImageUrl"/>
                                                        <small class="form-text text-muted">Mobile dọc hoặc crop chặt để gọn trên màn nhỏ</small>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Ảnh desktop</label>
                                                <form:input path="imageUrl" id="imageUrl" class="form-control admin-banner-image-url-input" data-preview-target="#bannerDesktopPreview" placeholder="/images/products/honda-adv-160-brown.png"/>
                                                <c:if test="${not empty errorImageUrl}"><div class="mt-1 text-danger">${errorImageUrl}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Ảnh mobile</label>
                                                <form:input path="mobileImageUrl" id="mobileImageUrl" class="form-control admin-banner-image-url-input" data-preview-target="#bannerMobilePreview" placeholder="/images/products/yamaha-janus-red.png"/>
                                                <small class="form-text text-muted">Để trống nếu muốn dùng chung ảnh desktop.</small>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>URL đích</label>
                                                <form:input path="targetUrl" class="form-control" placeholder="/products hoặc /p/chinh-sach-bao-hanh"/>
                                            </div>
                                            <div class="form-group col-md-3">
                                                <label>Text nút</label>
                                                <form:input path="buttonText" class="form-control" placeholder="Xem ngay"/>
                                            </div>
                                            <div class="form-group col-md-3">
                                                <label>Thứ tự</label>
                                                <form:input path="sortOrder" type="number" class="form-control"/>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Ngày bắt đầu</label>
                                                <form:input path="startAt" type="datetime-local" class="form-control"/>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Ngày kết thúc</label>
                                                <form:input path="endAt" type="datetime-local" class="form-control"/>
                                                <c:if test="${not empty errorEndAt}"><div class="mt-1 text-danger">${errorEndAt}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <div class="custom-control custom-switch mt-2">
                                                    <form:checkbox path="active" class="custom-control-input" id="bannerActive"/>
                                                    <label class="custom-control-label" for="bannerActive">Kích hoạt banner</label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="admin-form-actions">
                                            <a href="/admin/content" class="btn btn-secondary">Quay lại</a>
                                            <button class="btn btn-primary" type="submit">${isUpdate ? 'Cập nhật' : 'Tạo banner'}</button>
                                        </div>
                                    </form:form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
        <jsp:include page="../layout/footer.jsp"/>
    </div>
</div>
<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
</body>
</html>
