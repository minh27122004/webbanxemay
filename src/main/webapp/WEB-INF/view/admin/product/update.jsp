<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content="DACN - Dự án shop"/>
    <meta name="author" content="DACN"/>
    <title>Web bán xe máy - Admin</title>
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
                <h1 class="h3 mb-4 text-gray-800">Quản lý sản phẩm</h1>
                <ol class="breadcrumb mb-4">
                    <li class="breadcrumb-item"><a href="/admin/product">Sản phẩm</a></li>
                    <li class="breadcrumb-item active">Cập nhật</li>
                </ol>

                <div class="row justify-content-center">
                    <div class="col-xl-10 col-lg-11">
                        <div class="card shadow mb-4 admin-form-card">
                            <div class="card-header py-3">
                                <h6 class="m-0 font-weight-bold text-primary">Cập nhật sản phẩm</h6>
                            </div>
                            <div class="card-body">
                                <form:form action="/admin/product/update/${newProduct.productId}" method="post"
                                           modelAttribute="newProduct" enctype="multipart/form-data">
                                    <div class="row">
                                        <div class="form-group col-md-6">
                                            <label for="name">Tên sản phẩm</label>
                                            <form:input id="name" path="name" class="form-control" placeholder="Tên sản phẩm"/>
                                            <c:if test="${not empty errorName}"><div class="mt-1 text-danger">${errorName}</div></c:if>
                                        </div>
                                        <div class="form-group col-md-6">
                                            <label>Danh mục</label>
                                            <form:select class="form-control" path="category.name">
                                                <c:forEach var="Cate" items="${categories}">
                                                    <form:option value="${Cate.name}">${Cate.name}</form:option>
                                                </c:forEach>
                                            </form:select>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <label for="price">Giá</label>
                                            <form:input id="price" path="price" type="number" class="form-control" placeholder="Giá sản phẩm"/>
                                            <c:if test="${not empty errorPrice}"><div class="mt-1 text-danger">${errorPrice}</div></c:if>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <label for="discount">Giảm giá</label>
                                            <form:input id="discount" path="discount" type="number" step="0.01" class="form-control" placeholder="Giảm giá"/>
                                            <c:if test="${not empty errorDiscount}"><div class="mt-1 text-danger">${errorDiscount}</div></c:if>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <label for="quantity">Số lượng</label>
                                            <form:input id="quantity" path="quantity" type="number" class="form-control" placeholder="Số lượng"/>
                                            <c:if test="${not empty errorQuantity}"><div class="mt-1 text-danger">${errorQuantity}</div></c:if>
                                        </div>
                                        <div class="form-group col-12">
                                            <label for="description">Mô tả</label>
                                            <form:textarea id="description" path="description" class="form-control" rows="4" placeholder="Mô tả sản phẩm"></form:textarea>
                                            <c:if test="${not empty errorDescription}"><div class="mt-1 text-danger">${errorDescription}</div></c:if>
                                        </div>
                                        <div class="form-group col-12">
                                            <label>Hình ảnh</label>
                                            <c:if test="${not empty newProduct.images}">
                                                <div class="admin-current-images mb-3">
                                                    <div class="admin-current-images-title">Ảnh hiện tại</div>
                                                    <div class="admin-object-images">
                                                        <c:forEach items="${newProduct.images}" var="image">
                                                            <img src="/images/products/${image.url}" alt="Ảnh hiện tại" class="admin-product-image"/>
                                                        </c:forEach>
                                                    </div>
                                                </div>
                                            </c:if>
                                            <p class="text-muted small mb-3">Nếu chọn ảnh mới, hệ thống sẽ thay bộ ảnh hiện tại. Nên chọn đủ 3 ảnh.</p>
                                            <div class="admin-image-upload-grid">
                                                <c:forEach var="imageIndex" begin="1" end="${productImageCount}">
                                                    <div class="admin-image-upload-card">
                                                        <div class="admin-image-preview">
                                                            <img src="" alt="Ảnh xem trước ${imageIndex}" class="d-none"/>
                                                            <span>Ảnh mới ${imageIndex}</span>
                                                        </div>
                                                        <input type="file" name="imageFiles" accept="image/*" class="form-control admin-image-input"/>
                                                    </div>
                                                </c:forEach>
                                            </div>
                                            <c:if test="${not empty errorImage}"><div class="mt-1 text-danger">${errorImage}</div></c:if>
                                        </div>
                                    </div>
                                    <div class="admin-form-actions">
                                        <a href="/admin/product" class="btn btn-secondary">Quay lại</a>
                                        <button type="submit" class="btn btn-warning">Cập nhật sản phẩm</button>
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

