<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Chi tiết danh mục" />
    <meta name="author" content="Web bán xe máy" />
    <title>Chi tiết danh mục - Admin</title>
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
                    <h1 class="h3 mb-4 text-gray-800">Chi tiết danh mục</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item"><a href="/admin/category">Danh mục</a></li>
                        <li class="breadcrumb-item active">Chi tiết</li>
                    </ol>

                    <div class="row justify-content-center">
                        <div class="col-xl-7 col-lg-8">
                            <div class="card shadow mb-4 admin-detail-card">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">Thông tin danh mục</h6>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-bordered mb-0">
                                            <tbody>
                                            <tr>
                                                <th style="width: 35%;">ID</th>
                                                <td>${cate.categoryId}</td>
                                            </tr>
                                            <tr>
                                                <th>Tên danh mục</th>
                                                <td>${cate.name}</td>
                                            </tr>
                                            <tr>
                                                <th>Loại</th>
                                                <td>Danh mục sản phẩm</td>
                                            </tr>
                                            <tr>
                                                <th>Trạng thái</th>
                                                <td><span class="badge badge-success">Đang hiển thị</span></td>
                                            </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                    <div class="admin-form-actions mt-4">
                                        <a href="/admin/category" class="btn btn-secondary">Quay lại</a>
                                        <a href="/admin/category/update/${cate.categoryId}" class="btn btn-warning">Sửa</a>
                                        <a href="/admin/category/delete/${cate.categoryId}" class="btn btn-danger">Xóa</a>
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
