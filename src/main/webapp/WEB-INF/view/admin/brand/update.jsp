<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Brand admin" />
    <meta name="author" content="Web bán xe máy" />
    <title>Cập nhật thương hiệu - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
</head>
<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
            <main>
                <div class="container-fluid px-4">
                    <h1 class="h3 mb-4 text-gray-800">Quản lý thương hiệu</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item"><a href="/admin/brand">Thương hiệu</a></li>
                        <li class="breadcrumb-item active">Cập nhật thương hiệu</li>
                    </ol>

                    <div class="row justify-content-center">
                        <div class="col-xl-10 col-lg-11">
                            <div class="card shadow mb-4 admin-form-card">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">Cập nhật thương hiệu</h6>
                                </div>
                                <div class="card-body">
                                    <form:form action="/admin/brand/update/${newBrand.brandId}" method="post" modelAttribute="newBrand" enctype="multipart/form-data">
                                        <div class="row">
                                            <div class="form-group col-md-6">
                                                <label>Tên thương hiệu</label>
                                                <form:input path="name" class="form-control" placeholder="Ví dụ: Honda"/>
                                                <c:if test="${not empty errorName}">
                                                    <div class="mt-1 text-danger">${errorName}</div>
                                                </c:if>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Mã thương hiệu</label>
                                                <form:input path="code" class="form-control" placeholder="Ví dụ: DELL"/>
                                                <c:if test="${not empty errorCode}">
                                                    <div class="mt-1 text-danger">${errorCode}</div>
                                                </c:if>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Logo URL</label>
                                                <div class="admin-logo-preview-card mb-3">
                                                    <div class="admin-logo-preview" id="brandLogoPreview" data-label="Logo preview">
                                                        <img src="${newBrand.logoUrl}" alt="Logo xem trước" class="${not empty newBrand.logoUrl ? '' : 'd-none'}"/>
                                                        <span class="${not empty newBrand.logoUrl ? 'd-none' : ''}">Logo preview</span>
                                                    </div>
                                                </div>
                                                <input type="file"
                                                       name="logoFile"
                                                       accept="image/*"
                                                       class="form-control admin-logo-file-input mb-3"
                                                       data-preview-target="#brandLogoPreview"
                                                       data-fallback-input="#brandLogoUrl"/>
                                                <form:input path="logoUrl"
                                                            id="brandLogoUrl"
                                                            class="form-control admin-logo-url-input"
                                                            data-preview-target="#brandLogoPreview"
                                                            placeholder="/images/brands/dell.png hoặc URL ngoài"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Mô tả</label>
                                                <form:textarea path="description" class="form-control" rows="4" placeholder="Mô tả ngắn về thương hiệu"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <div class="custom-control custom-switch mt-2">
                                                    <form:checkbox path="active" class="custom-control-input" id="brandActive"/>
                                                    <label class="custom-control-label" for="brandActive">Kích hoạt thương hiệu</label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="admin-form-actions">
                                            <a href="/admin/brand" class="btn btn-secondary">Quay lại</a>
                                            <button class="btn btn-warning" type="submit">Cập nhật</button>
                                        </div>
                                    </form:form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
        <jsp:include page="../layout/footer.jsp" />
    </div>
</div>
<a class="scroll-to-top rounded" href="#page-top">
    <i class="fas fa-angle-up"></i>
</a>
<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
</body>
</html>
