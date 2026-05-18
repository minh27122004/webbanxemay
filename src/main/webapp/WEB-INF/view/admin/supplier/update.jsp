<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Supplier admin" />
    <meta name="author" content="Web bán xe máy" />
    <title>Cập nhật nhà cung cấp - Web bán xe máy</title>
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
                    <h1 class="h3 mb-4 text-gray-800">Quản lý nhà cung cấp</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item"><a href="/admin/supplier">Nhà cung cấp</a></li>
                        <li class="breadcrumb-item active">Cập nhật nhà cung cấp</li>
                    </ol>

                    <div class="row justify-content-center">
                        <div class="col-xl-10 col-lg-11">
                            <div class="card shadow mb-4 admin-form-card">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">Cập nhật nhà cung cấp</h6>
                                </div>
                                <div class="card-body">
                                    <form:form action="/admin/supplier/update/${newSupplier.supplierId}" method="post" modelAttribute="newSupplier">
                                        <div class="row">
                                            <div class="form-group col-md-6">
                                                <label>Mã nhà cung cấp</label>
                                                <form:input path="supplierCode" class="form-control" placeholder="Ví dụ: SUP-HONDA"/>
                                                <c:if test="${not empty errorSupplierCode}">
                                                    <div class="mt-1 text-danger">${errorSupplierCode}</div>
                                                </c:if>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Tên nhà cung cấp</label>
                                                <form:input path="supplierName" class="form-control" placeholder="Tên nhà cung cấp"/>
                                                <c:if test="${not empty errorSupplierName}">
                                                    <div class="mt-1 text-danger">${errorSupplierName}</div>
                                                </c:if>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Người liên hệ</label>
                                                <form:input path="contactName" class="form-control" placeholder="Người liên hệ"/>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Số điện thoại</label>
                                                <form:input path="phone" class="form-control" placeholder="0901000001"/>
                                                <c:if test="${not empty errorPhone}">
                                                    <div class="mt-1 text-danger">${errorPhone}</div>
                                                </c:if>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Email</label>
                                                <form:input path="email" class="form-control" placeholder="supplier@example.com"/>
                                                <c:if test="${not empty errorEmail}">
                                                    <div class="mt-1 text-danger">${errorEmail}</div>
                                                </c:if>
                                            </div>
                                            <div class="form-group col-md-6">
                                                <label>Mã số thuế</label>
                                                <form:input path="taxCode" class="form-control" placeholder="0100100001"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Địa chỉ</label>
                                                <form:input path="address" class="form-control" placeholder="Địa chỉ nhà cung cấp"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Ghi chú</label>
                                                <form:textarea path="note" class="form-control" rows="4" placeholder="Ghi chú thêm"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <div class="custom-control custom-switch mt-2">
                                                    <form:checkbox path="active" class="custom-control-input" id="supplierUpdateActive"/>
                                                    <label class="custom-control-label" for="supplierUpdateActive">Kích hoạt nhà cung cấp</label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="admin-form-actions">
                                            <a href="/admin/supplier" class="btn btn-secondary">Quay lại</a>
                                            <button class="btn btn-warning" type="submit">Cập nhật</button>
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
