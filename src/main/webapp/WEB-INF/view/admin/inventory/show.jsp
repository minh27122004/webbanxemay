<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Quản lý tồn kho" />
    <meta name="author" content="Web bán xe máy" />
    <title>Kho hàng - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
</head>
<body id="page-top" class="inventory-stock-page">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
            <main>
                <div class="container-fluid px-4 inventory-flow-page">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">Kho hàng</h1>
                            <p class="mb-0 text-muted">Theo dõi tồn thực, giữ chỗ, tồn khả dụng và các SKU cần xử lý.</p>
                        </div>
                        <div class="mt-3 mt-sm-0 inventory-toolbar-actions">
                            <a href="/admin/inventory/receipts" class="btn btn-sm btn-outline-success shadow-sm">
                                <i class="fas fa-download fa-sm"></i> Phiếu nhập
                            </a>
                            <a href="/admin/inventory/issues" class="btn btn-sm btn-outline-warning shadow-sm">
                                <i class="fas fa-upload fa-sm"></i> Phiếu xuất
                            </a>
                            <a href="/admin/inventory/transactions" class="btn btn-sm btn-primary shadow-sm">
                                <i class="fas fa-exchange-alt fa-sm"></i> Biến động tồn
                            </a>
                        </div>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success">${successMessage}</div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger">${errorMessage}</div>
                    </c:if>

                    <div class="row inventory-summary-row">
                        <div class="col-xl-2 col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">SKU theo dõi</div>
                                    <div class="value">${inventorySummary.trackedItems}</div>
                                    <div class="sub-value">Tồn thực: ${inventorySummary.onHandUnits}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Có thể bán</div>
                                    <div class="value text-success">${inventorySummary.availableUnits}</div>
                                    <div class="sub-value">Sản phẩm khả dụng</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Đang giữ chỗ</div>
                                    <div class="value text-info">${inventorySummary.reservedUnits}</div>
                                    <div class="sub-value">Sản phẩm đã giữ</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Sắp hết</div>
                                    <div class="value text-warning">${inventorySummary.lowStockItems}</div>
                                    <div class="sub-value">SKU dưới ngưỡng</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Hết / âm kho</div>
                                    <div class="value text-danger">${inventorySummary.outOfStockItems + inventorySummary.negativeStockItems}</div>
                                    <div class="sub-value">Hết: ${inventorySummary.outOfStockItems} · Âm: ${inventorySummary.negativeStockItems}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Cần đặt lại</div>
                                    <div class="value text-warning">${inventorySummary.reorderNeededItems}</div>
                                    <div class="sub-value">SKU chạm điểm đặt</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-list-card">
                        <div class="card-header py-3">
                            <div class="d-lg-flex align-items-center justify-content-between inventory-stock-filter-bar">
                                <h6 class="m-0 font-weight-bold text-primary">Bảng tồn kho</h6>
                                <form action="/admin/inventory" method="get" class="form-inline mt-3 mt-lg-0 admin-search-form inventory-stock-search-form">
                                    <input type="text" name="keyword" value="${keyword}" class="form-control bg-light small inventory-search-input" placeholder="Tìm sản phẩm, SKU, kho, danh mục">
                                    <select name="warehouseId" class="form-control bg-light small inventory-filter-select">
                                        <option value="">Tất cả kho</option>
                                        <c:forEach var="warehouse" items="${warehouses}">
                                            <option value="${warehouse.id}" ${warehouse.id == warehouseId ? 'selected' : ''}>${warehouse.label}</option>
                                        </c:forEach>
                                    </select>
                                    <select name="status" class="form-control bg-light small inventory-filter-select">
                                            <option value="">Tất cả tồn kho</option>
                                            <option value="LOW" ${status eq 'LOW' ? 'selected' : ''}>Sắp hết</option>
                                            <option value="OUT" ${status eq 'OUT' ? 'selected' : ''}>Hết hàng</option>
                                            <option value="NEGATIVE" ${status eq 'NEGATIVE' ? 'selected' : ''}>Âm kho</option>
                                            <option value="HEALTHY" ${status eq 'HEALTHY' ? 'selected' : ''}>Còn hàng</option>
                                    </select>
                                    <button class="btn btn-primary inventory-search-button" type="submit">
                                        <i class="fas fa-search fa-sm"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty inventoryItems}">
                                <div class="alert alert-info mb-0">Không có dòng tồn kho phù hợp.</div>
                            </c:if>
                            <c:if test="${not empty inventoryItems}">
                                <div class="table-responsive inventory-flow-table-wrap">
                                    <table class="table table-sm table-bordered table-hover inventory-flow-table inventory-stock-table">
                                        <colgroup>
                                            <col style="width: 14%">
                                            <col style="width: 31%">
                                            <col style="width: 24%">
                                            <col style="width: 16%">
                                            <col style="width: 15%">
                                        </colgroup>
                                        <thead>
                                        <tr>
                                            <th>Kho</th>
                                            <th>Sản phẩm</th>
                                            <th>Tồn khả dụng</th>
                                            <th>Cảnh báo</th>
                                            <th>Hành động</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${inventoryItems}">
                                            <tr class="${item.availableQty <= item.lowStockThreshold ? 'inventory-risk-row' : ''}">
                                                <td>
                                                    <span class="admin-cell-main text-break">${item.warehouseName}</span>
                                                    <span class="admin-cell-sub text-break">${item.warehouseCode}</span>
                                                </td>
                                                <td>
                                                    <div class="inventory-product-cell">
                                                        <c:choose>
                                                            <c:when test="${not empty item.thumbnailUrl}">
                                                                <img class="inventory-product-thumb" src="/images/products/${item.thumbnailUrl}" alt="${item.productName}">
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="inventory-product-thumb inventory-product-thumb-placeholder"><i class="fas fa-box"></i></span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <div class="inventory-product-info">
                                                            <span class="admin-cell-main text-break">${item.productName}</span>
                                                            <span class="inventory-sku text-break">
                                                                <c:choose>
                                                                    <c:when test="${not empty item.sku}">${item.sku}</c:when>
                                                                    <c:otherwise>SKU chưa cập nhật</c:otherwise>
                                                                </c:choose>
                                                            </span>
                                                            <span class="admin-cell-sub text-break">${item.categoryName}</span>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="inventory-availability-block">
                                                        <div class="inventory-available-line ${item.availableQty <= item.lowStockThreshold ? 'is-warning' : ''}">
                                                            <span>Có thể bán</span>
                                                            <strong>${item.availableQty}</strong>
                                                        </div>
                                                        <div class="inventory-stock-meta">
                                                            Tồn thực: <strong>${item.onHandQty}</strong> · Giữ chỗ: <strong>${item.reservedQty}</strong>
                                                        </div>
                                                        <div class="inventory-stock-threshold">
                                                            Ngưỡng thấp: <strong>${item.lowStockThreshold}</strong> · Đặt lại: <strong>${item.reorderPoint}</strong>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="inventory-status-stack">
                                                        <span class="status-pill ${item.stockStatusClass}">${item.stockStatusLabel}</span>
                                                        <span class="status-pill status-success status-soft">Đang bán</span>
                                                    </div>
                                                    <c:if test="${item.allowBackorder}">
                                                        <span class="status-pill status-backorder mt-2"><i class="fas fa-exclamation-triangle"></i> Bán vượt tồn</span>
                                                    </c:if>
                                                </td>
                                                <td class="text-center">
                                                    <div class="btn-group inventory-action-group">
                                                        <a href="/admin/product/${item.productId}" class="btn btn-success btn-sm">
                                                            <i class="fas fa-eye"></i> Chi tiết
                                                        </a>
                                                        <button type="button" class="btn btn-success btn-sm dropdown-toggle dropdown-toggle-split" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                                            <span class="sr-only">Mở menu</span>
                                                        </button>
                                                        <div class="dropdown-menu dropdown-menu-right">
                                                            <a class="dropdown-item" href="/admin/inventory/receipts"><i class="fas fa-download fa-sm mr-2"></i>Nhập kho</a>
                                                            <a class="dropdown-item" href="/admin/inventory/issues"><i class="fas fa-upload fa-sm mr-2"></i>Xuất kho</a>
                                                            <a class="dropdown-item" href="/admin/inventory/transactions?keyword=${item.sku}"><i class="fas fa-history fa-sm mr-2"></i>Xem biến động</a>
                                                            <a class="dropdown-item" href="/admin/product/${item.productId}"><i class="fas fa-sliders-h fa-sm mr-2"></i>Cài ngưỡng tồn</a>
                                                        </div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>

                            <c:if test="${totalPages > 0}">
                                <nav aria-label="Phân trang tồn kho">
                                    <ul class="pagination justify-content-center">
                                        <li class="page-item">
                                            <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}" href="/admin/inventory?page=${currentPage - 1}&keyword=${keyword}&status=${status}&warehouseId=${warehouseId}" aria-label="Trang trước">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                            <li class="page-item">
                                                <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}" href="/admin/inventory?page=${pageNumber}&keyword=${keyword}&status=${status}&warehouseId=${warehouseId}">
                                                    ${pageNumber}
                                                </a>
                                            </li>
                                        </c:forEach>
                                        <li class="page-item">
                                            <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}" href="/admin/inventory?page=${currentPage + 1}&keyword=${keyword}&status=${status}&warehouseId=${warehouseId}" aria-label="Trang sau">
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
