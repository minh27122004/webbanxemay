<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Brand admin" />
    <meta name="author" content="Web bán xe máy" />
    <title>Quản lý thương hiệu - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <style>
        .status-pill {
            display: inline-flex;
            align-items: center;
            padding: 6px 10px;
            border-radius: 999px;
            font-size: 0.75rem;
            font-weight: 800;
        }

        .status-success {
            background: rgba(28, 200, 138, 0.14);
            color: #0f8a5f;
        }

        .status-muted {
            background: rgba(90, 92, 105, 0.14);
            color: #5a5c69;
        }
    </style>
</head>
<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
            <main>
                <div class="container-fluid px-4">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">Thương hiệu</h1>
                            <p class="mb-0 text-muted">Theo dõi thương hiệu, mã thương hiệu và số sản phẩm đã gắn.</p>
                        </div>
                        <a href="/admin/brand/create" class="btn btn-primary btn-sm shadow-sm mt-3 mt-sm-0">
                            <i class="fas fa-plus-circle fa-sm text-white-50"></i> Thêm thương hiệu
                        </a>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success">${successMessage}</div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger">${errorMessage}</div>
                    </c:if>

                    <div class="row">
                        <div class="col-xl-4 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="text-uppercase small text-muted">Tổng thương hiệu</div>
                                    <div class="h4 font-weight-bold mb-0">${brandSummary.totalBrands}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-4 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="text-uppercase small text-muted">Đang hoạt động</div>
                                    <div class="h4 font-weight-bold text-success mb-0">${brandSummary.activeBrands}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-4 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="text-uppercase small text-muted">Liên kết sản phẩm</div>
                                    <div class="h4 font-weight-bold text-primary mb-0">${brandSummary.linkedProducts}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-list-card">
                        <div class="card-header py-3 d-sm-flex align-items-center justify-content-between">
                            <h6 class="m-0 font-weight-bold text-primary">Danh sách thương hiệu</h6>
                            <form action="/admin/brand" method="get" class="form-inline mt-3 mt-sm-0 admin-search-form">
                                <div class="input-group">
                                    <input type="text" name="keyword" value="${keyword}" class="form-control bg-light border-0 small" placeholder="Tên, code, mô tả">
                                    <div class="input-group-append">
                                        <button class="btn btn-primary" type="submit">
                                            <i class="fas fa-search fa-sm"></i>
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty brands}">
                                <div class="alert alert-info mb-0">Không có thương hiệu phù hợp.</div>
                            </c:if>
                            <c:if test="${not empty brands}">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover brand-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Tên thương hiệu</th>
                                            <th>Code</th>
                                            <th>Số SP liên kết</th>
                                            <th>Trạng thái</th>
                                            <th>Hành động</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${brands}">
                                            <tr>
                                                <td>
                                                    <span class="admin-cell-main">${item.name}</span>
                                                    <c:if test="${not empty item.logoUrl}">
                                                        <img src="${item.logoUrl}" alt="Logo ${item.name}" class="admin-brand-logo-thumb mt-2"/>
                                                    </c:if>
                                                    <c:if test="${not empty item.description}">
                                                        <span class="admin-cell-sub">${item.description}</span>
                                                    </c:if>
                                                </td>
                                                <td>${item.code}</td>
                                                <td>${item.productCount}</td>
                                                <td><span class="status-pill ${item.statusClass}">${item.statusLabel}</span></td>
                                                <td class="admin-table-actions">
                                                    <a href="/admin/brand/update/${item.brandId}" class="btn btn-warning btn-sm">
                                                        <i class="fas fa-edit"></i> Sửa
                                                    </a>
                                                    <a href="/admin/brand/delete/${item.brandId}" class="btn btn-danger btn-sm">
                                                        <i class="fas fa-trash"></i> Xóa
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>

                            <c:if test="${totalPages > 0}">
                                <nav aria-label="Brand pagination">
                                    <ul class="pagination justify-content-center">
                                        <li class="page-item">
                                            <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                               href="/admin/brand?page=${currentPage - 1}&keyword=${keyword}" aria-label="Previous">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                            <li class="page-item">
                                                <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}"
                                                   href="/admin/brand?page=${pageNumber}&keyword=${keyword}">
                                                    ${pageNumber}
                                                </a>
                                            </li>
                                        </c:forEach>
                                        <li class="page-item">
                                            <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                               href="/admin/brand?page=${currentPage + 1}&keyword=${keyword}" aria-label="Next">
                                                <span aria-hidden="true">&raquo;</span>
                                            </a>
                                        </li>
                                    </ul>
                                </nav>
                            </c:if>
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
