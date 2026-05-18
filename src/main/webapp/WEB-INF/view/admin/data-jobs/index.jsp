<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Nhập xuất dữ liệu quản trị" />
    <meta name="author" content="Web bán xe máy" />
    <title>Nhập / Xuất dữ liệu - Admin - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <style>
        .module-hero {
            padding: 24px;
            border-radius: 18px;
            background: linear-gradient(135deg, rgba(78, 115, 223, 0.10), rgba(28, 200, 138, 0.10));
            border: 1px solid rgba(78, 115, 223, 0.12);
        }

        .module-eyebrow {
            display: inline-flex;
            align-items: center;
            padding: 6px 12px;
            border-radius: 999px;
            background: #ffffff;
            color: #4e73df;
            font-size: 0.78rem;
            font-weight: 800;
            letter-spacing: 0.06em;
            text-transform: uppercase;
        }

        .module-hero h1 {
            margin: 14px 0 10px;
            font-size: 1.8rem;
            font-weight: 800;
            color: #183153;
        }

        .module-hero p {
            margin: 0;
            max-width: 880px;
            color: #5a5c69;
        }

        .data-card {
            border: none;
            border-radius: 18px;
            overflow: hidden;
        }

        .data-card .card-header {
            background: #ffffff;
            border-bottom: 1px solid #edf2f8;
        }

        .data-card h6 {
            margin: 0;
            font-size: 1rem;
            font-weight: 800;
            color: #183153;
        }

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

        .status-warning {
            background: rgba(246, 194, 62, 0.18);
            color: #a76a00;
        }

        .status-danger {
            background: rgba(231, 74, 59, 0.14);
            color: #c0392b;
        }

        .status-info {
            background: rgba(54, 185, 204, 0.14);
            color: #247481;
        }

        .type-chip {
            display: inline-flex;
            align-items: center;
            padding: 7px 10px;
            margin: 0 6px 6px 0;
            border-radius: 999px;
            background: #f5f8ff;
            color: #224abe;
            font-weight: 700;
        }

        .export-actions .btn {
            margin: 0 8px 8px 0;
        }

        .error-table td {
            vertical-align: top;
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
                    <div class="module-hero shadow-sm mb-4">
                        <span class="module-eyebrow">Vận hành dữ liệu</span>
                        <h1>Nhập / Xuất dữ liệu</h1>
                        <p>Theo dõi lịch sử nhập xuất Excel, dòng thành công, dòng lỗi và kết quả xử lý theo từng file.</p>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success">${successMessage}</div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger">${errorMessage}</div>
                    </c:if>

                    <div class="row">
                        <div class="col-xl-5 mb-4">
                            <div class="card shadow data-card h-100">
                                <div class="card-header py-3">
                                    <h6>Nhập dữ liệu Excel</h6>
                                </div>
                                <div class="card-body">
                                    <form action="/admin/data-jobs/import" method="post" enctype="multipart/form-data">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                        <div class="form-group">
                                            <label class="font-weight-bold" for="dataType">Loại dữ liệu</label>
                                            <select id="dataType" name="dataType" class="form-control" required>
                                                <c:forEach var="type" items="${importTypes}">
                                                    <option value="${type.key}">${type.value}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label class="font-weight-bold" for="file">File .xlsx</label>
                                            <input id="file" name="file" type="file" class="form-control-file" accept=".xlsx" required>
                                        </div>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-upload fa-sm"></i> Tải file lên
                                        </button>
                                    </form>
                                    <hr>
                                    <div class="small text-muted mb-2">Tải file mẫu trước khi nhập dữ liệu:</div>
                                    <c:forEach var="type" items="${importTypes}">
                                        <a class="type-chip" href="/admin/data-jobs/template/${type.key}">
                                            <i class="fas fa-file-excel mr-1"></i> ${type.value}
                                        </a>
                                    </c:forEach>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-7 mb-4">
                            <div class="card shadow data-card h-100">
                                <div class="card-header py-3">
                                    <h6>Xuất dữ liệu</h6>
                                </div>
                                <div class="card-body">
                                    <p class="text-muted">Xuất file Excel cho các bảng nghiệp vụ đang cần theo dõi.</p>
                                    <div class="export-actions">
                                        <c:forEach var="type" items="${exportTypes}">
                                            <a class="btn btn-outline-success" href="/admin/data-jobs/export/${type.key}">
                                                <i class="fas fa-download fa-sm"></i> Xuất ${type.value}
                                            </a>
                                        </c:forEach>
                                    </div>
                                    <hr>
                                    <div class="row small">
                                        <div class="col-md-4 mb-3">
                                            <strong>Sản phẩm</strong>
                                            <div>sku, name, category, description, price, discount, quantity</div>
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <strong>Nhà cung cấp</strong>
                                            <div>supplier_code, supplier_name, phone, email, active</div>
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <strong>Tồn kho</strong>
                                            <div>warehouse_code, product_sku, on_hand_qty, reserved_qty</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow mb-4 data-card data-jobs-card">
                        <div class="card-header py-3">
                            <h6>Lịch sử xử lý file</h6>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty jobs}">
                                <div class="alert alert-info mb-0">Chưa có job import/export nào.</div>
                            </c:if>
                            <c:if test="${not empty jobs}">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover data-jobs-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Job</th>
                                            <th>File / Dữ liệu</th>
                                            <th>Kết quả</th>
                                            <th>Người tạo / Thời gian</th>
                                            <th>Action</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="job" items="${jobs}">
                                            <tr>
                                                <td>
                                                    <span class="admin-cell-main">#${job.dataJobId}</span>
                                                    <span class="admin-cell-sub">${job.jobType}</span>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main">${job.fileName}</span>
                                                    <span class="admin-cell-sub">${job.dataType}</span>
                                                </td>
                                                <td>
                                                    <div>Tổng: <strong>${job.totalRows}</strong></div>
                                                    <div>OK: <strong class="text-success">${job.successRows}</strong></div>
                                                    <div>Lỗi: <strong class="text-danger">${job.errorRows}</strong></div>
                                                
                                                    <c:choose>
                                                        <c:when test="${job.status eq 'SUCCESS'}">
                                                            <span class="status-pill status-success">SUCCESS</span>
                                                        </c:when>
                                                        <c:when test="${job.status eq 'PARTIAL_SUCCESS'}">
                                                            <span class="status-pill status-warning">PARTIAL</span>
                                                        </c:when>
                                                        <c:when test="${job.status eq 'PROCESSING'}">
                                                            <span class="status-pill status-info">PROCESSING</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="status-pill status-danger">${job.status}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <div class="small text-muted mt-1">${job.message}</div>
                                                </td>
                                                <td>
                                                    <span class="admin-cell-main">${job.createdBy}</span>
                                                    
                                                    <div>${job.startedAt}</div>
                                                    <div class="small text-muted">${job.finishedAt}</div>
                                                
                                                </td>
                                                <td class="admin-table-actions">
                                                    <a class="btn btn-info btn-sm" href="/admin/data-jobs?jobId=${job.dataJobId}">
                                                        <i class="fas fa-eye"></i> Lỗi
                                                    </a>
                                                    <c:if test="${job.errorRows > 0}">
                                                        <a class="btn btn-danger btn-sm" href="/admin/data-jobs/${job.dataJobId}/errors">
                                                            <i class="fas fa-download"></i> File lỗi
                                                        </a>
                                                    </c:if>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>

                            <c:if test="${totalPages > 0}">
                                <nav aria-label="Data jobs pagination">
                                    <ul class="pagination justify-content-center">
                                        <li class="page-item">
                                            <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                               href="/admin/data-jobs?page=${currentPage - 1}" aria-label="Previous">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="pageNumber">
                                            <li class="page-item">
                                                <a class="${pageNumber eq currentPage ? 'active page-link' : 'page-link'}"
                                                   href="/admin/data-jobs?page=${pageNumber}">
                                                    ${pageNumber}
                                                </a>
                                            </li>
                                        </c:forEach>
                                        <li class="page-item">
                                            <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                               href="/admin/data-jobs?page=${currentPage + 1}" aria-label="Next">
                                                <span aria-hidden="true">&raquo;</span>
                                            </a>
                                        </li>
                                    </ul>
                                </nav>
                            </c:if>
                        </div>
                    </div>

                    <c:if test="${not empty selectedJob}">
                        <div class="card shadow mb-4 data-card">
                            <div class="card-header py-3 d-flex align-items-center justify-content-between">
                                <h6>Chi tiết lỗi job #${selectedJob.dataJobId}</h6>
                                <c:if test="${selectedJob.errorRows > 0}">
                                    <a class="btn btn-sm btn-danger" href="/admin/data-jobs/${selectedJob.dataJobId}/errors">
                                        <i class="fas fa-download fa-sm"></i> Tải file lỗi
                                    </a>
                                </c:if>
                            </div>
                            <div class="card-body">
                                <c:if test="${empty selectedErrors}">
                                    <div class="alert alert-success mb-0">Job này không có dòng lỗi.</div>
                                </c:if>
                                <c:if test="${not empty selectedErrors}">
                                    <div class="table-responsive">
                                        <table class="table table-bordered error-table" width="100%" cellspacing="0">
                                            <thead>
                                            <tr>
                                                <th>Dòng</th>
                                                <th>Cột</th>
                                                <th>Lỗi</th>
                                                <th>Dữ liệu gốc</th>
                                                <th>Action</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <c:forEach var="error" items="${selectedErrors}">
                                                <tr>
                                                    <td>${error.rowNumber}</td>
                                                    <td>${error.fieldName}</td>
                                                    <td>${error.errorMessage}</td>
                                                    <td>${error.rawData}</td>
                                                    <td><a class="btn btn-info btn-sm" href="/admin/data-jobs?jobId=${selectedJob.dataJobId}"><i class="fas fa-eye"></i> Xem</a></td>
                                                </tr>
                                            </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </c:if>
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

