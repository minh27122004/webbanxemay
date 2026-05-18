<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Quản lý đơn hàng" />
    <meta name="author" content="Web bán xe máy" />
    <title>Quản lý đơn hàng - Admin</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
</head>

<body id="page-top" class="admin-order-page">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
            <main>
                <div class="container-fluid px-4">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">${pageTitle}</h1>
                            <p class="mb-0 text-muted">Xem đơn hàng, tìm kiếm và cập nhật trạng thái cơ bản.</p>
                        </div>
                        <a href="/admin/data-jobs/export/ORDER" class="btn btn-sm btn-outline-success shadow-sm mt-3 mt-sm-0">
                            <i class="fas fa-file-excel fa-sm"></i> Xuất Excel
                        </a>
                    </div>

                    <div class="admin-order-pipeline admin-product-summary-row mb-4">
                        <a class="pipeline-card ${empty selectedStatus ? 'is-active' : ''}" href="/admin/order">
                            <span>Tất cả</span>
                            <strong>
                                <c:set var="allOrders" value="${0}" />
                                <c:forEach var="summary" items="${statusSummaries}">
                                    <c:set var="allOrders" value="${allOrders + summary.count}" />
                                </c:forEach>
                                ${allOrders}
                            </strong>
                        </a>
                        <c:forEach var="summary" items="${statusSummaries}">
                            <a class="pipeline-card ${selectedStatus eq summary.statusName ? 'is-active' : ''}" href="/admin/order?status=${summary.statusName}">
                                <span>${summary.label}</span>
                                <strong>${summary.count}</strong>
                                <em class="status-pill ${summary.cssClass}">${summary.label}</em>
                            </a>
                        </c:forEach>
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
                                <h6 class="m-0 font-weight-bold text-primary">${cardTitle}</h6>
                                <form action="${listPath}" method="get" class="form-inline mt-3 mt-lg-0 admin-order-filter-form">
                                    <div class="input-group mr-2">
                                        <input type="text" name="keyword" value="${keyword}" class="form-control bg-light small" placeholder="Tìm mã đơn, tên, SĐT...">
                                    </div>
                                    <c:if test="${listPath eq '/admin/order'}">
                                        <div class="input-group mr-2">
                                            <select name="status" class="form-control bg-light small">
                                                <option value="">Tất cả trạng thái</option>
                                                <c:forEach var="summary" items="${statusSummaries}">
                                                    <option value="${summary.statusName}" ${selectedStatus eq summary.statusName ? 'selected' : ''}>${summary.label}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                    </c:if>
                                    <button class="btn btn-primary" type="submit">
                                        <i class="fas fa-search fa-sm"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty orders}">
                                <div class="alert alert-info mb-0">Không có đơn hàng phù hợp.</div>
                            </c:if>
                            <c:if test="${not empty orders}">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover order-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Đơn hàng</th>
                                            <th>Khách / Nhận hàng</th>
                                            <th>Tổng tiền / Trạng thái</th>
                                            <th>Chức năng</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="order" items="${orders}">
                                            <tr>
                                                <td>
                                                    <span class="admin-cell-main">#${order.billId}</span>
                                                    <span class="admin-cell-sub"><fmt:formatDate value="${order.getCreatedAt()}" pattern="yyyy-MM-dd HH:mm" /></span>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main">${order.receiverName}</span>
                                                    <span class="admin-cell-sub">${order.receiverPhone}</span>
                                                    <span class="admin-cell-sub">
                                                        <c:choose>
                                                            <c:when test="${not empty order.customer}">${order.customer.name} - ${order.customer.email}</c:when>
                                                            <c:otherwise>Khách chưa xác định</c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main"><fmt:formatNumber type="number" value="${order.total}" /> đ</span>
                                                    <span class="admin-cell-sub">Phương thức: ${order.paymentMethod}</span>
                                                    <c:choose>
                                                        <c:when test="${order.status == 'PAYMENT_PENDING'}"><span class="status-pill status-warning">Chờ thanh toán</span></c:when>
                                                        <c:when test="${order.status == 'WAITING'}"><span class="status-pill status-warning">Chờ xác nhận</span></c:when>
                                                        <c:when test="${order.status == 'CONFIRMED'}"><span class="status-pill status-info">Đã xác nhận</span></c:when>
                                                        <c:when test="${order.status == 'PENDING'}"><span class="status-pill status-primary">Đang giao</span></c:when>
                                                        <c:when test="${order.status == 'COMPLETED'}"><span class="status-pill status-success">Hoàn thành</span></c:when>
                                                        <c:when test="${order.status == 'CANCELLED'}"><span class="status-pill status-dark">Đã hủy</span></c:when>
                                                        <c:when test="${order.status == 'REJECTED'}"><span class="status-pill status-danger">Từ chối</span></c:when>
                                                        <c:otherwise><span class="status-pill status-dark">${order.status}</span></c:otherwise>
                                                    </c:choose>
                                                    <form action="/admin/order/${order.billId}/status" method="post" class="inline-status-form">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <input type="hidden" name="redirectUrl" value="${currentListUrl}"/>
                                                        <select name="status" class="form-control form-control-sm">
                                                            <c:forEach var="nextStatus" items="${availableStatusesByOrder[order.billId]}">
                                                                <option value="${nextStatus}" ${nextStatus == order.status ? 'selected' : ''}>${statusLabels[nextStatus]}</option>
                                                            </c:forEach>
                                                        </select>
                                                        <button class="btn btn-sm btn-primary mt-2" type="submit">
                                                            <i class="fas fa-save"></i> Lưu
                                                        </button>
                                                    </form>
                                                </td>
                                                <td class="admin-table-actions order-function-cell">
                                                    <a href="/admin/order/${order.billId}" class="btn btn-success btn-sm">
                                                        <i class="fas fa-eye"></i> Chi tiết
                                                    </a>
                                                    <div class="dropdown admin-row-actions">
                                                        <button class="btn btn-light btn-sm admin-more-button" type="button"
                                                                id="orderActions${order.billId}" data-toggle="dropdown"
                                                                aria-haspopup="true" aria-expanded="false" aria-label="Thao tác khác">
                                                            <i class="fas fa-ellipsis-h"></i>
                                                        </button>
                                                        <div class="dropdown-menu dropdown-menu-right" aria-labelledby="orderActions${order.billId}">
                                                            <a class="dropdown-item" href="/admin/order/update/${order.billId}">
                                                                <i class="fas fa-edit"></i> Sửa đơn
                                                            </a>
                                                            <a class="dropdown-item" href="/admin/order/${order.billId}">
                                                                <i class="fas fa-print"></i> In hóa đơn
                                                            </a>
                                                            <c:if test="${order.status != 'COMPLETED' && order.status != 'CANCELLED' && order.status != 'REJECTED'}">
                                                                <div class="dropdown-divider"></div>
                                                                <a class="dropdown-item text-danger" href="/admin/order/delete/${order.billId}">
                                                                    <i class="fas fa-ban"></i> Hủy đơn
                                                                </a>
                                                            </c:if>
                                                        </div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                                <c:if test="${totalPages > 0}">
                                    <nav aria-label="Phân trang đơn hàng">
                                        <ul class="pagination justify-content-center">
                                            <li class="page-item">
                                                <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                                   href="${listPath}?page=${currentPage - 1}&keyword=${keyword}&status=${selectedStatus}" aria-label="Previous">
                                                    <span aria-hidden="true">&laquo;</span>
                                                </a>
                                            </li>
                                            <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                                <li class="page-item">
                                                    <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}"
                                                       href="${listPath}?page=${pageNumber}&keyword=${keyword}&status=${selectedStatus}">
                                                        ${pageNumber}
                                                    </a>
                                                </li>
                                            </c:forEach>
                                            <li class="page-item">
                                                <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                                   href="${listPath}?page=${currentPage + 1}&keyword=${keyword}&status=${selectedStatus}" aria-label="Next">
                                                    <span aria-hidden="true">&raquo;</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </nav>
                                </c:if>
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

