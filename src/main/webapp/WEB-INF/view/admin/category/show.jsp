<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="DACN - Dự án shop" />
    <meta name="author" content="DACN" />
    <title>Web bán xe máy - Admin</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <link href="/admin/css/category.css" rel="stylesheet" />
</head>

<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
        <main>
            <div class="container-fluid px-4 admin-category-page">
                <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar admin-page-toolbar-category">
                    <div class="admin-page-heading">
                        <h1 class="h3 mb-1 text-gray-800">Quản lý danh mục</h1>
                        <p class="mb-0 text-muted">Quản lý các danh mục sản phẩm hiển thị trên website.</p>
                    </div>
                    <a href="/admin/category/create" class="btn btn-sm btn-primary shadow-sm mt-3 mt-sm-0">
                        <i class="fas fa-plus-circle fa-sm text-white-50"></i> Thêm danh mục
                    </a>
                </div>

                <div class="card shadow mb-4 admin-list-card admin-list-card-category">
                    <div class="card-header py-3 d-lg-flex align-items-center justify-content-between">
                        <h6 class="m-0 font-weight-bold text-primary">Bảng danh mục</h6>
                        <form action="/admin/category" method="get" class="form-inline mt-3 mt-lg-0 admin-search-form">
                            <div class="input-group">
                                <input type="text" name="keyword" value="${keyword}" class="form-control bg-light border-0 small" placeholder="Tìm danh mục">
                                <div class="input-group-append">
                                    <button class="btn btn-primary" type="submit">
                                        <i class="fas fa-search fa-sm"></i>
                                        <span>Tìm kiếm</span>
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-bordered table-hover category-table" width="100%" cellspacing="0">
                                <colgroup>
                                    <col class="category-col-id">
                                    <col class="category-col-name">
                                    <col class="category-col-type">
                                    <col class="category-col-status">
                                    <col class="category-col-actions">
                                </colgroup>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Tên danh mục</th>
                                        <th>Loại</th>
                                        <th>Trạng thái</th>
                                        <th>Hành động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="cate" items="${cates}">
                                        <tr>
                                            <th>${cate.categoryId}</th>
                                            <td class="category-name-cell">${cate.name}</td>
                                            <td>Danh mục sản phẩm</td>
                                            <td class="category-status-cell"><span class="badge badge-success category-status-badge">Đang hiển thị</span></td>
                                            <td class="admin-table-actions">
                                                <a href="/admin/category/${cate.categoryId}" class="btn btn-success btn-sm">
                                                    <i class="fas fa-eye"></i> Xem
                                                </a>
                                                <a href="/admin/category/update/${cate.categoryId}" class="btn btn-warning btn-sm">
                                                    <i class="fas fa-edit"></i> Sửa
                                                </a>
                                                <a href="/admin/category/delete/${cate.categoryId}" class="btn btn-danger btn-sm">
                                                    <i class="fas fa-trash"></i> Xóa
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <nav aria-label="Page navigation example">
                            <ul class="pagination justify-content-center">
                                <li class="page-item">
                                    <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                       href="/admin/category?page=${currentPage - 1}&keyword=${keyword}" aria-label="Previous">
                                        <span aria-hidden="true">&laquo;</span>
                                    </a>
                                </li>
                                <c:if test="${totalPages > 0}">
                                    <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                        <li class="page-item">
                                            <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}"
                                               href="/admin/category?page=${pageNumber}&keyword=${keyword}">
                                                ${pageNumber}
                                            </a>
                                        </li>
                                    </c:forEach>
                                </c:if>
                                <li class="page-item">
                                    <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                       href="/admin/category?page=${currentPage + 1}&keyword=${keyword}" aria-label="Next">
                                        <span aria-hidden="true">&raquo;</span>
                                    </a>
                                </li>
                            </ul>
                        </nav>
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

