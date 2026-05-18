<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="DACN - Dự án shop" />
    <meta name="author" content="DACN" />
    <title>Web bán xe máy - Admin</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <link href="/admin/css/detail.css" rel="stylesheet" />
</head>

<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
        <main>
            <div class="container-fluid px-4">
                <h1 class="h3 mb-4 text-gray-800">Thông tin khách hàng</h1>
                <ol class="breadcrumb mb-4">
                    <li class="breadcrumb-item"><a href="/admin/user">Khách hàng</a></li>
                    <li class="breadcrumb-item active">Khách hàng</li>
                </ol>
                <div class="row justify-content-center">
                    <div class="col-xl-10 col-lg-11">
                        <div class="card shadow mb-4 admin-detail-card">
                            <div class="card-header py-3 d-sm-flex align-items-center justify-content-between">
                                <h6 class="m-0 font-weight-bold text-primary">Thông tin khách hàng</h6>
                                <div class="admin-table-actions">
                                    <a href="/admin/user" class="btn btn-secondary btn-sm">Quay lại</a>
                                    <a href="/admin/user/update/${userview.customerId}" class="btn btn-warning btn-sm">
                                        <i class="fas fa-edit"></i> Sửa
                                    </a>
                                    <a href="/admin/user/delete/${userview.customerId}" class="btn btn-danger btn-sm">
                                        <i class="fas fa-trash"></i> Xóa
                                    </a>
                                </div>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered admin-object-table" width="100%" cellspacing="0">
                                                <tr>
                                                    <th class="title-width1">ID</th>
                                                    <td><span>${userview.customerId}</span></td>
                                                </tr>
                                                <tr>
                                                    <th class="title-width1">Email</th>
                                                    <td><span>${userview.email}</span></td>
                                                </tr>
                                                <tr>
                                                    <th class="title-width1">Tên</th>
                                                    <td><span>${userview.name}</span></td>
                                                </tr>
                                                <tr>
                                                    <th class="title-width1">Địa chỉ</th>
                                                    <td><span>${userview.address}</span></td>
                                                </tr>
                                                <tr>
                                                    <th class="title-width1">Số điện thoại</th>
                                                    <td><span>${userview.phone}</span></td>
                                                </tr>
                                                <tr>
                                                    <th class="title-width1">Ngày sinh</th>
                                                    <td><span>${dateOfBirth}</span></td>
                                                </tr>
                                                <tr>
                                                    <th class="title-width1">Vai trò</th>
                                                    <td><span>${userview.role.roleName}</span></td>
                                                </tr>
                                            </table>
                                </div>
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
