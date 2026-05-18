<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <title>Trang nội dung - Web bán xe máy</title>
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
                    <c:set var="isUpdate" value="${not empty contentPage.contentPageId}"/>
                    <h1 class="h3 mb-4 text-gray-800">${isUpdate ? 'Cập nhật trang nội dung' : 'Tạo trang nội dung'}</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item"><a href="/admin/content">Nội dung</a></li>
                        <li class="breadcrumb-item active">Trang</li>
                    </ol>

                    <div class="row justify-content-center">
                        <div class="col-xl-10 col-lg-11">
                            <div class="card shadow mb-4 admin-form-card">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">Slug, SEO và content</h6>
                                </div>
                                <div class="card-body">
                                    <c:url var="formAction" value="${isUpdate ? '/admin/content/page/update/' : '/admin/content/page/create'}${isUpdate ? contentPage.contentPageId : ''}"/>
                                    <form:form action="${formAction}" method="post" modelAttribute="contentPage">
                                        <div class="row">
                                            <div class="form-group col-md-4">
                                                <label>Loại trang</label>
                                                <form:select path="pageType" class="form-control">
                                                    <form:option value="PAGE">Trang tĩnh</form:option>
                                                    <form:option value="FAQ">FAQ</form:option>
                                                    <form:option value="POLICY">Chính sách</form:option>
                                                    <form:option value="ABOUT">Giới thiệu</form:option>
                                                    <form:option value="LANDING">Landing page</form:option>
                                                </form:select>
                                                <c:if test="${not empty errorPageType}"><div class="mt-1 text-danger">${errorPageType}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-8">
                                                <label>Slug</label>
                                                <form:input path="slug" class="form-control" placeholder="cau-hoi-thuong-gap"/>
                                                <small class="form-text text-muted">URL public: /p/slug. Slug sẽ được chuẩn hóa khi lưu.</small>
                                                <c:if test="${not empty errorSlug}"><div class="mt-1 text-danger">${errorSlug}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Tiêu đề</label>
                                                <form:input path="title" class="form-control" placeholder="Chính sách bảo hành"/>
                                                <c:if test="${not empty errorTitle}"><div class="mt-1 text-danger">${errorTitle}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Tóm tắt</label>
                                                <form:textarea path="summary" class="form-control" rows="3"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Nội dung HTML</label>
                                                <form:textarea path="contentHtml" class="form-control" rows="12"
                                                               placeholder="<p>Nội dung hiển thị trên trang...</p>"/>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>SEO title</label>
                                                <form:input path="seoTitle" class="form-control"/>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>SEO description</label>
                                                <form:input path="seoDescription" class="form-control"/>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Ngày publish</label>
                                                <form:input path="publishedAt" type="datetime-local" class="form-control"/>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <div class="custom-control custom-switch mt-4">
                                                    <form:checkbox path="published" class="custom-control-input" id="pagePublished"/>
                                                    <label class="custom-control-label" for="pagePublished">Publish nội dung</label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="admin-form-actions">
                                            <a href="/admin/content" class="btn btn-secondary">Quay lại</a>
                                            <button class="btn btn-primary" type="submit">${isUpdate ? 'Cập nhật' : 'Tạo trang'}</button>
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
