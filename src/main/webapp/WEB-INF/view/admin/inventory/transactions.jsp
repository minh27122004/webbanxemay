<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Lịch sử biến động tồn kho" />
    <meta name="author" content="Web bán xe máy" />
    <title>Lịch sử biến động tồn - Web bán xe máy</title>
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
                <div class="container-fluid px-4 inventory-flow-page inventory-transaction-page">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">Lịch sử biến động tồn</h1>
                            <p class="mb-0 text-muted">Theo dõi mọi thay đổi tồn thực và giữ chỗ theo từng SKU.</p>
                        </div>
                        <div class="mt-3 mt-sm-0">
                            <a href="/admin/inventory/receipts" class="btn btn-sm btn-outline-success shadow-sm mr-2">
                                <i class="fas fa-download fa-sm"></i> Tạo phiếu nhập
                            </a>
                            <a href="/admin/inventory/issues" class="btn btn-sm btn-outline-danger shadow-sm mr-2">
                                <i class="fas fa-upload fa-sm"></i> Tạo phiếu xuất
                            </a>
                            <a href="/admin/inventory" class="btn btn-sm btn-outline-primary shadow-sm">
                                <i class="fas fa-arrow-left fa-sm"></i> Về kho hàng
                            </a>
                        </div>
                    </div>

                    <div class="row inventory-flow-summary-row">
                        <div class="col-xl-2 col-md-4 col-sm-6 mb-3">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Tổng giao dịch</div>
                                    <div class="value">${flowSummary.totalTransactions}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6 mb-3">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Nhập kho</div>
                                    <div class="value text-success">${flowSummary.receiptTransactions}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6 mb-3">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Xuất kho</div>
                                    <div class="value text-danger">${flowSummary.issueTransactions}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6 mb-3">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Giữ chỗ / hủy</div>
                                    <div class="summary-split-value text-warning">
                                        <span><strong>${flowSummary.reserveTransactions}</strong><small>Giữ chỗ</small></span>
                                        <span><strong>${flowSummary.releaseTransactions}</strong><small>Hủy</small></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6 mb-3">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">SKU biến động hôm nay</div>
                                    <div class="value text-primary">${flowSummary.changedSkuToday}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6 mb-3">
                            <div class="card shadow h-100 py-2 summary-card">
                                <div class="card-body">
                                    <div class="label">Bất thường</div>
                                    <div class="value text-danger">${flowSummary.abnormalTransactions}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-list-card inventory-transaction-card">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">Lịch sử giao dịch tồn kho</h6>
                            <form action="/admin/inventory/transactions" method="get" class="inventory-transaction-filter mt-3">
                                <div class="filter-field filter-keyword-field${not empty keyword ? ' has-value' : ''}">
                                    <input type="text" name="keyword" value="${keyword}" class="form-control bg-light small" placeholder="Tìm sản phẩm, SKU, kho, tham chiếu...">
                                    <c:if test="${not empty keyword}">
                                        <a class="filter-clear-button" href="/admin/inventory/transactions?type=${type}&warehouseId=${warehouseId}&createdById=${createdById}&fromDate=${fromDate}&toDate=${toDate}" aria-label="Xóa từ khóa">&times;</a>
                                    </c:if>
                                </div>
                                <select name="type" class="form-control bg-light small">
                                    <option value="">Tất cả loại giao dịch</option>
                                    <option value="RECEIPT" ${type eq 'RECEIPT' ? 'selected' : ''}>Nhập kho</option>
                                    <option value="ISSUE" ${type eq 'ISSUE' ? 'selected' : ''}>Xuất kho</option>
                                    <option value="RESERVE" ${type eq 'RESERVE' ? 'selected' : ''}>Giữ chỗ</option>
                                    <option value="RELEASE" ${type eq 'RELEASE' ? 'selected' : ''}>Hủy giữ chỗ</option>
                                    <option value="ADJUSTMENT" ${type eq 'ADJUSTMENT' ? 'selected' : ''}>Điều chỉnh tồn</option>
                                </select>
                                <select name="warehouseId" class="form-control bg-light small">
                                    <option value="">Tất cả kho</option>
                                    <c:forEach var="warehouse" items="${warehouses}">
                                        <option value="${warehouse.id}" ${warehouseId eq warehouse.id ? 'selected' : ''}>${warehouse.label}</option>
                                    </c:forEach>
                                </select>
                                <select name="createdById" class="form-control bg-light small">
                                    <option value="">Tất cả người tạo</option>
                                    <c:forEach var="creator" items="${creators}">
                                        <option value="${creator.id}" ${createdById eq creator.id ? 'selected' : ''}>${creator.label}</option>
                                    </c:forEach>
                                </select>
                                <input type="date" name="fromDate" value="${fromDate}" class="form-control bg-light small" aria-label="Từ ngày">
                                <input type="date" name="toDate" value="${toDate}" class="form-control bg-light small" aria-label="Đến ngày">
                                <button class="btn btn-primary filter-submit-button" type="submit">
                                    <i class="fas fa-search fa-sm"></i>
                                    <span>Tìm kiếm</span>
                                </button>
                            </form>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty transactions}">
                                <div class="alert alert-info mb-0">Chưa có giao dịch tồn kho phù hợp.</div>
                            </c:if>
                            <c:if test="${not empty transactions}">
                                <div class="table-responsive inventory-flow-table-wrap">
                                    <table class="table table-sm table-bordered table-hover inventory-flow-table inventory-transaction-table">
                                        <colgroup>
                                            <col style="width: 10%">
                                            <col style="width: 23%">
                                            <col style="width: 19%">
                                            <col style="width: 13%">
                                            <col style="width: 17%">
                                            <col style="width: 18%">
                                        </colgroup>
                                        <thead>
                                        <tr>
                                            <th>Thời gian</th>
                                            <th>Sản phẩm</th>
                                            <th>Giao dịch</th>
                                            <th>Thay đổi</th>
                                            <th>Tồn sau</th>
                                            <th>Ghi chú</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${transactions}">
                                            <tr>
                                                <td class="transaction-time">
                                                    <span>${item.createdDate}</span>
                                                    <strong>${item.createdTime}</strong>
                                                </td>
                                                <td>
                                                    <div class="admin-cell-main text-break">${item.productName}</div>
                                                    <div class="small text-primary text-break">
                                                        <c:choose>
                                                            <c:when test="${not empty item.sku}">${item.sku}</c:when>
                                                            <c:otherwise>SKU chưa cập nhật</c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                    <span class="admin-cell-sub text-break">${item.warehouseName}</span>
                                                </td>
                                                <td>
                                                    <span class="status-pill ${item.transactionTypeClass}">${item.transactionTypeLabel}</span>
                                                    <span class="admin-cell-sub text-break">
                                                        Tham chiếu:
                                                        <c:choose>
                                                            <c:when test="${item.referenceType eq 'BILL' && item.referenceId > 0}">
                                                                <a href="/admin/order/${item.referenceId}" class="transaction-reference-code">Đơn hàng #${item.referenceId}</a>
                                                            </c:when>
                                                            <c:when test="${item.referenceType eq 'STOCK_RECEIPT'}">
                                                                <span class="transaction-reference-code">Phiếu nhập #${item.referenceId}</span>
                                                            </c:when>
                                                            <c:when test="${item.referenceType eq 'STOCK_ISSUE'}">
                                                                <span class="transaction-reference-code">Phiếu xuất #${item.referenceId}</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="transaction-reference-code">${item.referenceType} #${item.referenceId}</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                    <span class="admin-cell-sub text-break">Người tạo: ${item.createdByName}</span>
                                                </td>
                                                <td>
                                                    <div class="transaction-delta-stack">
                                                        <c:if test="${item.changeOnHand ne 0}">
                                                            <div class="transaction-delta-item">
                                                                <strong class="${item.changeOnHand >= 0 ? 'delta-positive' : 'delta-negative'}">${item.changeOnHand > 0 ? '+' : ''}${item.changeOnHand}</strong>
                                                                <span>Tồn thực</span>
                                                            </div>
                                                        </c:if>
                                                        <c:if test="${item.changeReserved ne 0}">
                                                            <div class="transaction-delta-item">
                                                                <strong class="${item.changeReserved >= 0 ? 'delta-positive' : 'delta-negative'}">${item.changeReserved > 0 ? '+' : ''}${item.changeReserved}</strong>
                                                                <span>Giữ chỗ</span>
                                                            </div>
                                                        </c:if>
                                                        <c:if test="${item.changeOnHand eq 0 && item.changeReserved eq 0}">
                                                            <div class="transaction-delta-item">
                                                                <strong>0</strong>
                                                                <span>Không đổi</span>
                                                            </div>
                                                        </c:if>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="stock-after-lines">
                                                        <div><span>Tồn thực:</span><strong>${item.beforeOnHand} &rarr; ${item.afterOnHand}</strong></div>
                                                        <div><span>Giữ chỗ:</span><strong>${item.beforeReserved} &rarr; ${item.afterReserved}</strong></div>
                                                    </div>
                                                </td>
                                                <td class="text-left">
                                                    <span class="transaction-note text-break">${item.note}</span>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>

                            <c:if test="${totalPages > 0}">
                                <nav aria-label="Phân trang lịch sử tồn kho">
                                    <ul class="pagination justify-content-center">
                                        <li class="page-item">
                                            <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}" href="/admin/inventory/transactions?page=${currentPage - 1}&keyword=${keyword}&type=${type}&warehouseId=${warehouseId}&createdById=${createdById}&fromDate=${fromDate}&toDate=${toDate}">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                            <li class="page-item">
                                                <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}" href="/admin/inventory/transactions?page=${pageNumber}&keyword=${keyword}&type=${type}&warehouseId=${warehouseId}&createdById=${createdById}&fromDate=${fromDate}&toDate=${toDate}">
                                                    ${pageNumber}
                                                </a>
                                            </li>
                                        </c:forEach>
                                        <li class="page-item">
                                            <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}" href="/admin/inventory/transactions?page=${currentPage + 1}&keyword=${keyword}&type=${type}&warehouseId=${warehouseId}&createdById=${createdById}&fromDate=${fromDate}&toDate=${toDate}">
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
<a class="scroll-to-top rounded" href="#page-top"><i class="fas fa-angle-up"></i></a>
<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
</body>
</html>
