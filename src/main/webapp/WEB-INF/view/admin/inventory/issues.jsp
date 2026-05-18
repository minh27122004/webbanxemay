<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Quản lý phiếu xuất kho" />
    <meta name="author" content="Web bán xe máy" />
    <title>Phiếu xuất kho - Web bán xe máy</title>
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
                <div class="container-fluid px-4 inventory-flow-page inventory-user-like-page">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar admin-page-toolbar-user">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">Phiếu xuất kho</h1>
                            <p class="mb-0 text-muted">Tạo phiếu xuất, trừ tồn thực và ghi lịch sử biến động kho.</p>
                        </div>
                        <div class="mt-3 mt-sm-0">
                            <a href="/admin/inventory" class="btn btn-sm btn-outline-primary shadow-sm">
                                <i class="fas fa-arrow-left fa-sm"></i> Quay lại kho hàng
                            </a>
                        </div>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success">${successMessage}</div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger">${errorMessage}</div>
                    </c:if>

                    <div class="card shadow mb-4 admin-list-card admin-list-card-user inventory-user-list-card">
                        <div class="card-header py-3">
                            <div class="d-lg-flex align-items-center justify-content-between">
                                <h6 class="m-0 font-weight-bold text-primary">Danh sách phiếu xuất</h6>
                                <form action="/admin/inventory/issues" method="get" class="form-inline mt-3 mt-lg-0 admin-search-form inventory-user-search-form">
                                    <div class="input-group">
                                        <input type="text" name="keyword" value="${keyword}" class="form-control bg-light border-0 small" placeholder="Mã phiếu, kho, mã đơn">
                                    </div>
                                    <div class="input-group">
                                        <select name="status" class="form-control border-0 bg-light small">
                                            <option value="">Tất cả trạng thái</option>
                                            <option value="DRAFT" ${status eq 'DRAFT' ? 'selected' : ''}>Nháp</option>
                                            <option value="CONFIRMED" ${status eq 'CONFIRMED' ? 'selected' : ''}>Đã xuất</option>
                                            <option value="CANCELLED" ${status eq 'CANCELLED' ? 'selected' : ''}>Đã hủy</option>
                                        </select>
                                    </div>
                                    <button class="btn btn-primary" type="submit">
                                        <i class="fas fa-search fa-sm"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty issues}">
                                <div class="alert alert-info mb-0">Chưa có phiếu xuất phù hợp.</div>
                            </c:if>
                            <c:if test="${not empty issues}">
                                <div class="table-responsive inventory-flow-table-wrap">
                                    <table class="table table-bordered table-hover inventory-flow-table inventory-user-table inventory-issue-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Mã phiếu</th>
                                            <th>Kho</th>
                                            <th>Thông tin xuất</th>
                                            <th>Số lượng</th>
                                            <th>Trạng thái</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${issues}">
                                            <tr>
                                                <td>
                                                    <span class="admin-cell-main text-break">${item.issueCode}</span>
                                                    <span class="admin-cell-sub">Xác nhận: ${item.confirmedAt}</span>
                                                </td>
                                                <td class="text-break">${item.warehouseName}</td>
                                                <td>
                                                    <span class="admin-cell-main">${item.issueTypeLabel}</span>
                                                    <span class="admin-cell-sub">Mã đơn: ${item.billId}</span>
                                                    <span class="admin-cell-sub">Tạo bởi: ${item.createdByName}</span>
                                                </td>
                                                <td>
                                                    <div class="admin-metric-stack">
                                                        <span>Mặt hàng: <strong>${item.totalItems}</strong></span>
                                                        <span>Tổng SL: <strong>${item.totalQuantity}</strong></span>
                                                    </div>
                                                </td>
                                                <td><span class="status-pill ${item.issueStatusClass}">${item.issueStatusLabel}</span></td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>

                            <c:if test="${totalPages > 0}">
                                <nav aria-label="Phân trang phiếu xuất">
                                    <ul class="pagination justify-content-center">
                                        <li class="page-item">
                                            <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}" href="/admin/inventory/issues?page=${currentPage - 1}&keyword=${keyword}&status=${status}">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                            <li class="page-item">
                                                <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}" href="/admin/inventory/issues?page=${pageNumber}&keyword=${keyword}&status=${status}">
                                                    ${pageNumber}
                                                </a>
                                            </li>
                                        </c:forEach>
                                        <li class="page-item">
                                            <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}" href="/admin/inventory/issues?page=${currentPage + 1}&keyword=${keyword}&status=${status}">
                                                <span aria-hidden="true">&raquo;</span>
                                            </a>
                                        </li>
                                    </ul>
                                </nav>
                            </c:if>
                        </div>
                    </div>

                    <div class="row inventory-user-summary-row">
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Phiếu xuất nháp</div>
                                    <div class="value">${flowSummary.draftIssues}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Đã xuất</div>
                                    <div class="value text-success">${flowSummary.confirmedIssues}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Đã nhập</div>
                                    <div class="value text-primary">${flowSummary.confirmedReceipts}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Biến động tồn</div>
                                    <div class="value text-info">${flowSummary.totalTransactions}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-form-card inventory-flow-action-card inventory-user-form-card">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">Tạo phiếu xuất nhanh</h6>
                        </div>
                        <div class="card-body">
                            <form action="/admin/inventory/issues" method="post" class="inventory-flow-form">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                <div class="form-row">
                                    <div class="form-group col-lg-3 col-md-6">
                                        <label for="issueWarehouse">Kho xuất</label>
                                        <select id="issueWarehouse" name="warehouseId" class="form-control" required>
                                            <c:forEach var="warehouse" items="${warehouses}">
                                                <option value="${warehouse.id}">${warehouse.label} (${warehouse.meta})</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="form-group col-lg-4 col-md-6">
                                        <label for="issueProduct">Sản phẩm</label>
                                        <select id="issueProduct" name="productId" class="form-control" required>
                                            <c:forEach var="product" items="${products}">
                                                <option value="${product.id}">${product.label} - ${product.meta}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="form-group col-lg-2 col-md-4">
                                        <label for="issueType">Loại xuất</label>
                                        <select id="issueType" name="issueType" class="form-control" required>
                                            <option value="ADJUSTMENT">Điều chỉnh giảm</option>
                                            <option value="SALE">Bán hàng thủ công</option>
                                        </select>
                                    </div>
                                    <div class="form-group col-lg-1 col-md-4">
                                        <label for="issueQuantity">Số lượng</label>
                                        <input id="issueQuantity" type="number" min="1" name="quantity" class="form-control" required>
                                    </div>
                                    <div class="form-group col-lg-2 col-md-4 d-flex align-items-end">
                                        <button class="btn btn-danger btn-block" type="submit">
                                            <i class="fas fa-upload"></i> Xuất kho
                                        </button>
                                    </div>
                                    <div class="form-group col-12">
                                        <label for="issueNote">Lý do xuất kho</label>
                                        <input id="issueNote" type="text" name="note" class="form-control" maxlength="500" placeholder="Ví dụ: Hàng lỗi, kiểm kê thiếu, xuất bán trực tiếp" required>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>

                </div>
            </main>
        </div>
        <jsp:include page="../layout/footer.jsp" />
    </div>
</div>
<a class="scroll-to-top rounded" href="#page-top"><i class="fas fa-angle-up"></i></a>
<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
</body>
</html>


