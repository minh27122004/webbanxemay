<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Quản lý khách hàng" />
    <meta name="author" content="Web bán xe máy" />
    <title>Quản lý khách hàng - Admin</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <link href="/admin/css/show.css" rel="stylesheet"/>
</head>

<body id="page-top" class="admin-customer-page">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
            <main>
                <div class="container-fluid px-4">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar admin-customer-toolbar">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">Quản lý khách hàng</h1>
                            <p class="mb-0 text-muted">Theo dõi tài khoản, thông tin liên hệ và lịch sử mua hàng của khách.</p>
                        </div>
                        <div class="mt-3 mt-sm-0 customer-toolbar-actions">
                            <a href="/admin/data-jobs/export/CUSTOMER" class="btn btn-sm btn-outline-success shadow-sm mr-2">
                                <i class="fas fa-file-excel fa-sm"></i> Xuất danh sách
                            </a>
                            <a href="/admin/user/create" class="btn btn-sm btn-primary shadow-sm">
                                <i class="fas fa-plus-circle fa-sm"></i> Thêm khách hàng
                            </a>
                        </div>
                    </div>

                    <div class="row admin-product-summary-row admin-customer-summary-row">
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Tổng khách hàng</div>
                                    <div class="value">${customerSummary.totalCustomers}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Đang hoạt động</div>
                                    <div class="value text-success">${customerSummary.activeCustomers}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Bị khóa</div>
                                    <div class="value text-danger">${customerSummary.lockedCustomers}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Khách đã mua hàng</div>
                                    <div class="value text-info">${customerSummary.purchasedCustomers}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-list-card admin-customer-list-card">
                        <div class="card-header py-3">
                            <div class="d-lg-flex align-items-center justify-content-between">
                                <h6 class="m-0 font-weight-bold text-primary">Bảng khách hàng</h6>
                                <form action="/admin/user" method="get" class="form-inline mt-3 mt-lg-0 admin-customer-filter-form">
                                    <div class="input-group">
                                        <input type="text" name="keyword" value="${keyword}" class="form-control bg-light small" placeholder="Tìm tên, email, SĐT...">
                                    </div>
                                    <div class="input-group">
                                        <select name="status" class="form-control bg-light small">
                                            <option value="" ${empty status ? 'selected' : ''}>Tất cả trạng thái</option>
                                            <c:forEach var="option" items="${statusLabels}">
                                                <option value="${option.key}" ${status eq option.key ? 'selected' : ''}>${option.value}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="input-group">
                                        <select name="role" class="form-control bg-light small">
                                            <option value="" ${empty role ? 'selected' : ''}>Tất cả vai trò</option>
                                            <c:forEach var="roleOption" items="${roles}">
                                                <option value="${roleOption.roleName}" ${role eq roleOption.roleName ? 'selected' : ''}>${roleLabels[roleOption.roleName]}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="input-group">
                                        <select name="purchaseStatus" class="form-control bg-light small">
                                            <option value="" ${empty purchaseStatus ? 'selected' : ''}>Tất cả mua hàng</option>
                                            <c:forEach var="option" items="${purchaseStatusLabels}">
                                                <option value="${option.key}" ${purchaseStatus eq option.key ? 'selected' : ''}>${option.value}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <button class="btn btn-primary customer-search-btn" type="submit">
                                        <i class="fas fa-search fa-sm"></i> Tìm kiếm
                                    </button>
                                </form>
                            </div>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty users}">
                                <div class="alert alert-info mb-0">Không có khách hàng phù hợp.</div>
                            </c:if>

                            <c:if test="${not empty users}">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover customer-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Khách hàng</th>
                                            <th>Liên hệ</th>
                                            <th>Số đơn</th>
                                            <th>Tổng chi tiêu</th>
                                            <th>Trạng thái</th>
                                            <th>Ngày tạo</th>
                                            <th>Hành động</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="user" items="${users}">
                                            <tr>
                                                <td>
                                                    <span class="admin-cell-main">
                                                        <c:choose>
                                                            <c:when test="${not empty user.name}">${user.name}</c:when>
                                                            <c:otherwise>Chưa cập nhật tên</c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                    <span class="admin-cell-sub">ID: ${user.customerId}</span>
                                                    <span class="admin-cell-sub">${user.roleLabel}</span>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main">${user.email}</span>
                                                    <span class="admin-cell-sub">
                                                        SĐT:
                                                        <c:choose>
                                                            <c:when test="${not empty user.phone}">${user.phone}</c:when>
                                                            <c:otherwise>Chưa cập nhật</c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main">${user.orderCount}</span>
                                                    <span class="admin-cell-sub">Đơn gần nhất: ${user.lastOrderDateLabel}</span>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main"><fmt:formatNumber type="number" value="${user.totalSpent}" /> đ</span>
                                                    <span class="admin-cell-sub">Bỏ đơn chờ thanh toán/hủy/từ chối</span>
                                                </td>
                                                <td>
                                                    <span class="status-pill ${user.statusClass}">${user.statusLabel}</span>
                                                    <span class="admin-cell-sub">Cập nhật: ${user.createdDateLabel}</span>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main">${user.createdDateLabel}</span>
                                                </td>
                                                <td class="customer-action-cell">
                                                    <a href="/admin/user/${user.customerId}" class="btn btn-success btn-sm customer-detail-btn">
                                                        <i class="fas fa-eye"></i> Xem chi tiết
                                                    </a>
                                                    <div class="dropdown admin-row-actions customer-row-actions">
                                                        <button class="btn btn-light btn-sm admin-more-button" type="button"
                                                                id="customerActions${user.customerId}" data-toggle="dropdown"
                                                                aria-haspopup="true" aria-expanded="false" aria-label="Thao tác khác">
                                                            <i class="fas fa-ellipsis-h"></i>
                                                        </button>
                                                        <div class="dropdown-menu dropdown-menu-right" aria-labelledby="customerActions${user.customerId}">
                                                            <a class="dropdown-item" href="/admin/user/update/${user.customerId}">
                                                                <i class="fas fa-edit"></i> Sửa thông tin
                                                            </a>
                                                            <a class="dropdown-item" href="/admin/order?keyword=${user.email}">
                                                                <i class="fas fa-receipt"></i> Xem lịch sử đơn hàng
                                                            </a>
                                                            <div class="dropdown-divider"></div>
                                                            <c:choose>
                                                                <c:when test="${user.deleted}">
                                                                    <span class="dropdown-item disabled">
                                                                        <i class="fas fa-lock"></i> Tài khoản đã khóa
                                                                    </span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <a class="dropdown-item text-danger" href="/admin/user/delete/${user.customerId}">
                                                                        <i class="fas fa-lock"></i> Khóa tài khoản
                                                                    </a>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>

                                <c:if test="${totalPages > 0}">
                                    <nav aria-label="Phân trang khách hàng">
                                        <ul class="pagination justify-content-center">
                                            <c:url var="previousPageUrl" value="/admin/user">
                                                <c:param name="page" value="${currentPage - 1}" />
                                                <c:param name="keyword" value="${keyword}" />
                                                <c:param name="status" value="${status}" />
                                                <c:param name="role" value="${role}" />
                                                <c:param name="purchaseStatus" value="${purchaseStatus}" />
                                            </c:url>
                                            <li class="page-item">
                                                <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                                   href="${previousPageUrl}" aria-label="Trang trước">
                                                    <span aria-hidden="true">&laquo;</span>
                                                </a>
                                            </li>
                                            <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                                <c:url var="pageUrl" value="/admin/user">
                                                    <c:param name="page" value="${pageNumber}" />
                                                    <c:param name="keyword" value="${keyword}" />
                                                    <c:param name="status" value="${status}" />
                                                    <c:param name="role" value="${role}" />
                                                    <c:param name="purchaseStatus" value="${purchaseStatus}" />
                                                </c:url>
                                                <li class="page-item">
                                                    <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}" href="${pageUrl}">
                                                        ${pageNumber}
                                                    </a>
                                                </li>
                                            </c:forEach>
                                            <c:url var="nextPageUrl" value="/admin/user">
                                                <c:param name="page" value="${currentPage + 1}" />
                                                <c:param name="keyword" value="${keyword}" />
                                                <c:param name="status" value="${status}" />
                                                <c:param name="role" value="${role}" />
                                                <c:param name="purchaseStatus" value="${purchaseStatus}" />
                                            </c:url>
                                            <li class="page-item">
                                                <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                                   href="${nextPageUrl}" aria-label="Trang sau">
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
