<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Tổng quan module quản trị" />
    <meta name="author" content="Web bán xe máy" />
    <title>${pageTitle} - Admin - Web bán xe máy</title>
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

        .module-card {
            border: none;
            border-radius: 18px;
            overflow: hidden;
        }

        .module-card .card-header {
            background: #ffffff;
            border-bottom: 1px solid #edf2f8;
        }

        .module-card h6 {
            margin: 0;
            font-size: 1rem;
            font-weight: 800;
            color: #183153;
        }

        .module-list {
            margin: 0;
            padding-left: 18px;
            color: #4e5969;
        }

        .module-list li + li {
            margin-top: 10px;
        }

        .table-chip {
            display: inline-flex;
            align-items: center;
            padding: 8px 12px;
            margin: 0 8px 8px 0;
            border-radius: 999px;
            background: #f5f8ff;
            color: #224abe;
            font-weight: 700;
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
                        <span class="module-eyebrow">${pageBadge}</span>
                        <h1>${pageTitle}</h1>
                        <p>${pageSummary}</p>
                    </div>

                    <div class="row">
                        <div class="col-xl-4 mb-4">
                            <div class="card shadow module-card h-100">
                                <div class="card-header py-3">
                                    <h6>Năng lực cần có</h6>
                                </div>
                                <div class="card-body">
                                    <ul class="module-list">
                                        <c:forEach var="item" items="${capabilities}">
                                            <li>${item}</li>
                                        </c:forEach>
                                    </ul>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-4 mb-4">
                            <div class="card shadow module-card h-100">
                                <div class="card-header py-3">
                                    <h6>Bảng dữ liệu đang dùng</h6>
                                </div>
                                <div class="card-body">
                                    <c:forEach var="tableName" items="${databaseTables}">
                                        <span class="table-chip">${tableName}</span>
                                    </c:forEach>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-4 mb-4">
                            <div class="card shadow module-card h-100">
                                <div class="card-header py-3">
                                    <h6>Quy trình ưu tiên</h6>
                                </div>
                                <div class="card-body">
                                    <ol class="module-list">
                                        <c:forEach var="step" items="${processSteps}">
                                            <li>${step}</li>
                                        </c:forEach>
                                    </ol>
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
