<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Quản lý sản phẩm" />
    <meta name="author" content="Web bán xe máy" />
    <title>Quản lý sản phẩm - Admin</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
</head>

<body id="page-top" class="admin-product-page">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
            <main>
                <div class="container-fluid px-4">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">Quản lý sản phẩm</h1>
                            <p class="mb-0 text-muted">Theo dõi SKU, giá bán, tồn kho và doanh số ngay tại danh sách.</p>
                        </div>
                        <div class="mt-3 mt-sm-0">
                            <a href="/admin/data-jobs/export/PRODUCT" class="btn btn-sm btn-outline-success shadow-sm mr-2">
                                <i class="fas fa-file-excel fa-sm"></i> Xuất Excel
                            </a>
                            <a href="/admin/product/create" class="btn btn-sm btn-primary shadow-sm">
                                <i class="fas fa-plus-circle fa-sm"></i> Thêm sản phẩm
                            </a>
                        </div>
                    </div>

                    <div class="row admin-product-summary-row">
                        <div class="col-xl col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Đang bán</div>
                                    <div class="value">${productSummary.activeProducts}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Đang giảm giá</div>
                                    <div class="value text-info">${productSummary.discountedProducts}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Sắp hết</div>
                                    <div class="value text-warning">${productSummary.lowStockProducts}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Hết hàng</div>
                                    <div class="value text-dark">${productSummary.outOfStockProducts}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Theo dõi kho</div>
                                    <div class="value text-success">${productSummary.trackedProducts}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success">${successMessage}</div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger">${errorMessage}</div>
                    </c:if>

                    <div class="card shadow mb-4 admin-list-card">
                        <div class="card-header py-3">
                            <div class="d-lg-flex align-items-center justify-content-between">
                                <h6 class="m-0 font-weight-bold text-primary">Bảng sản phẩm</h6>
                                <form action="/admin/product" method="get" class="form-inline mt-3 mt-lg-0 admin-product-filter-form">
                                    <div class="input-group mr-2">
                                        <input type="text" name="keyword" value="${keyword}" class="form-control bg-light small" placeholder="Tên, SKU hoặc danh mục">
                                    </div>
                                    <div class="input-group mr-2">
                                        <select name="categoryId" class="form-control bg-light small">
                                            <option value="">Tất cả danh mục</option>
                                            <c:forEach var="category" items="${categories}">
                                                <option value="${category.categoryId}" ${category.categoryId == categoryId ? 'selected' : ''}>${category.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="input-group mr-2">
                                        <select name="stockStatus" class="form-control bg-light small">
                                            <option value="">Tất cả tồn kho</option>
                                            <option value="IN_STOCK" ${stockStatus eq 'IN_STOCK' ? 'selected' : ''}>Đang bán</option>
                                            <option value="LOW" ${stockStatus eq 'LOW' ? 'selected' : ''}>Sắp hết</option>
                                            <option value="OUT" ${stockStatus eq 'OUT' ? 'selected' : ''}>Hết hàng</option>
                                        </select>
                                    </div>
                                    <div class="input-group mr-2">
                                        <select name="saleStatus" class="form-control bg-light small">
                                            <option value="">Tất cả giá</option>
                                            <option value="DISCOUNTED" ${saleStatus eq 'DISCOUNTED' ? 'selected' : ''}>Đang giảm</option>
                                            <option value="NO_DISCOUNT" ${saleStatus eq 'NO_DISCOUNT' ? 'selected' : ''}>Giá gốc</option>
                                        </select>
                                    </div>
                                    <button class="btn btn-primary" type="submit">
                                        <i class="fas fa-search fa-sm"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty products}">
                                <div class="alert alert-info mb-0">Không có sản phẩm phù hợp.</div>
                            </c:if>
                            <c:if test="${not empty products}">
                                <form action="/admin/product/bulk-hide" method="post" id="productBulkForm">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="hidden" name="keyword" value="${keyword}"/>
                                    <input type="hidden" name="categoryId" value="${categoryId}"/>
                                    <input type="hidden" name="stockStatus" value="${stockStatus}"/>
                                    <input type="hidden" name="saleStatus" value="${saleStatus}"/>

                                    <div class="admin-bulk-toolbar">
                                        <label class="mb-0">
                                            <input type="checkbox" id="checkAllProducts"> Chọn tất cả trang này
                                        </label>
                                        <button class="btn btn-sm btn-outline-danger" type="submit">
                                            <i class="fas fa-eye-slash"></i> Ẩn sản phẩm đã chọn
                                        </button>
                                    </div>

                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover product-table" width="100%" cellspacing="0">
                                            <thead>
                                            <tr>
                                                <th>Sản phẩm</th>
                                                <th>Giá</th>
                                                <th>Tồn kho</th>
                                                <th>Cập nhật</th>
                                                <th>Hành động</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <c:forEach var="product" items="${products}">
                                                <tr>
                                                    <td>
                                                        <div class="admin-product-cell">
                                                            <input type="checkbox" class="product-row-check mr-2" name="productIds" value="${product.productId}">
                                                            <c:choose>
                                                                <c:when test="${not empty product.thumbnailUrl}">
                                                                    <img class="admin-product-thumb" src="/images/products/${product.thumbnailUrl}" alt="${product.name}">
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="admin-product-thumb placeholder"><i class="fas fa-image"></i></span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                            <div>
                                                                <span class="admin-cell-main">#${product.productId} - ${product.name}</span>
                                                                <span class="admin-cell-sub">
                                                                    SKU:
                                                                    <c:choose>
                                                                        <c:when test="${not empty product.sku}">${product.sku}</c:when>
                                                                        <c:otherwise>Chưa cập nhật</c:otherwise>
                                                                    </c:choose>
                                                                </span>
                                                                <span class="admin-cell-sub">${product.categoryName}</span>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <span class="admin-cell-main"><fmt:formatNumber type="number" value="${product.finalPrice}" /> đ</span>
                                                        <c:if test="${product.discount > 0}">
                                                            <span class="admin-cell-sub">
                                                                Gốc <fmt:formatNumber type="number" value="${product.price}" /> đ,
                                                                giảm <fmt:formatNumber type="number" maxFractionDigits="1" value="${product.discount}" />%
                                                            </span>
                                                        </c:if>
                                                        <span class="status-pill ${product.saleStatusClass}">${product.saleStatusLabel}</span>
                                                    </td>
                                                    <td>
                                                        <span class="admin-cell-main">${product.quantity} sản phẩm có thể bán</span>
                                                        <span class="admin-cell-sub">Tồn kho: ${product.onHandQty} | Giữ chỗ: ${product.reservedQty}</span>
                                                        <span class="admin-cell-sub">Ngưỡng thấp: ${product.lowStockThreshold}</span>
                                                        <span class="status-pill ${product.stockStatusClass}">${product.stockStatusLabel}</span>
                                                        <span class="admin-cell-sub">Doanh số: ${product.totalSales}</span>
                                                        <c:if test="${product.trackInventory}">
                                                            <span class="admin-cell-sub">
                                                                <c:choose>
                                                                    <c:when test="${product.inventoryBacked}">Nguồn: inventory_stock</c:when>
                                                                    <c:otherwise>Thiếu dòng inventory_stock</c:otherwise>
                                                                </c:choose>
                                                            </span>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <span class="admin-cell-sub">
                                                            <c:if test="${not empty product.lastModifiedDate}">
                                                                ${product.lastModifiedDate}
                                                            </c:if>
                                                        </span>
                                                    </td>
                                                    <td class="admin-table-actions">
                                                        <a href="/admin/product/${product.productId}" class="btn btn-success btn-sm">
                                                            <i class="fas fa-eye"></i> Xem
                                                        </a>
                                                        <a href="/admin/product/update/${product.productId}" class="btn btn-warning btn-sm">
                                                            <i class="fas fa-edit"></i> Sửa
                                                        </a>
                                                        <a href="/admin/product/delete/${product.productId}" class="btn btn-danger btn-sm">
                                                            <i class="fas fa-trash"></i> Xóa
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </form>
                            </c:if>
                            <c:if test="${totalPages > 0}">
                                <nav aria-label="Phân trang sản phẩm">
                                    <ul class="pagination justify-content-center">
                                        <li class="page-item">
                                            <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                               href="/admin/product?page=${currentPage - 1}&keyword=${keyword}&categoryId=${categoryId}&stockStatus=${stockStatus}&saleStatus=${saleStatus}" aria-label="Trang trước">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                            <li class="page-item">
                                                <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}"
                                                   href="/admin/product?page=${pageNumber}&keyword=${keyword}&categoryId=${categoryId}&stockStatus=${stockStatus}&saleStatus=${saleStatus}">
                                                    ${pageNumber}
                                                </a>
                                            </li>
                                        </c:forEach>
                                        <li class="page-item">
                                            <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                               href="/admin/product?page=${currentPage + 1}&keyword=${keyword}&categoryId=${categoryId}&stockStatus=${stockStatus}&saleStatus=${saleStatus}" aria-label="Trang sau">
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
<script>
    const checkAllProducts = document.getElementById('checkAllProducts');
    if (checkAllProducts) {
        checkAllProducts.addEventListener('change', function () {
            document.querySelectorAll('.product-row-check').forEach(function (checkbox) {
                checkbox.checked = checkAllProducts.checked;
            });
        });
    }
</script>
</body>

</html>


