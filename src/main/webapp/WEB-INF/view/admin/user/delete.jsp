<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Khóa tài khoản khách hàng" />
    <meta name="author" content="Web bán xe máy" />
    <title>Khóa tài khoản khách hàng - Admin</title>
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
                <div class="container-fluid px-4">
                    <h1 class="h3 mb-4 text-gray-800">Khóa tài khoản khách hàng</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item"><a href="/admin/user">Khách hàng</a></li>
                        <li class="breadcrumb-item active">Khóa tài khoản</li>
                    </ol>

                    <div class="row justify-content-center">
                        <div class="col-xl-7 col-lg-8">
                            <div class="card border-left-danger shadow mb-4 admin-delete-card">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-danger">Xác nhận khóa tài khoản</h6>
                                </div>
                                <div class="card-body">
                                    <p class="text-gray-800">
                                        Bạn có chắc muốn khóa tài khoản khách hàng <strong>${cus.email}</strong> không?
                                    </p>
                                    <p class="text-muted">
                                        Tài khoản bị khóa sẽ bị ẩn khỏi danh sách hoạt động và không nên đăng nhập tiếp.
                                    </p>
                                    <form:form method="post" action="/admin/user/delete" modelAttribute="newUser">
                                        <div class="d-none">
                                            <form:input value="${cus.customerId}" type="text" class="form-control" path="customerId" />
                                        </div>
                                        <div class="admin-form-actions">
                                            <a href="/admin/user" class="btn btn-secondary">Quay lại</a>
                                            <button type="submit" class="btn btn-danger">
                                                <i class="fas fa-lock"></i> Khóa tài khoản
                                            </button>
                                        </div>
                                    </form:form>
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
