<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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
</head>


<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
        <main>
            <div class="container-fluid px-4">
                <h1 class="h3 mb-4 text-gray-800">Đơn hàng</h1>
                <ol class="breadcrumb mb-4">
                    <li class="breadcrumb-item"><a href="/admin">Bảng điều khiển</a></li>
                    <li class="breadcrumb-item"><a href="/admin/order">Đơn Hàng</a></li>
                    <li class="breadcrumb-item active">Cập nhật</li>
                </ol>

                <div class="row justify-content-center">
                    <div class="col-xl-8 col-lg-9">
                        <div class="card shadow mb-4 admin-form-card">
                            <div class="card-header py-3">
                                <h6 class="m-0 font-weight-bold text-primary">Cập nhật đơn hàng</h6>
                            </div>
                            <div class="card-body">
                                <form:form method="post" action="/admin/order/update" modelAttribute="newBill">
                                    <div class="d-none">
                                        <form:input type="text" class="form-control" path="billId" />
                                    </div>
                                    <div class="row">
                                        <div class="form-group col-md-6">
                                            <label>Mã đơn hàng</label>
                                            <input type="text" class="form-control" value="${newBill.billId}" readonly>
                                        </div>
                                        <div class="form-group col-md-6">
                                            <label>Tổng tiền</label>
                                            <p class="form-control-plaintext font-weight-bold text-gray-800">
                                                <fmt:formatNumber type="number" value="${newBill.total}" /> đ
                                            </p>
                                        </div>
                                        <div class="form-group col-md-6">
                                            <label>Người dùng</label>
                                            <form:input type="text" class="form-control" disabled="true" path="customer.name" />
                                        </div>
                                        <div class="form-group col-md-6">
                                            <label>Trạng thái</label>
                                            <form:select class="form-select" path="status">
                                                <c:if test="${newBill.status == 'WAITING'}">
                                                    <form:option value="WAITING">Chờ xác nhận</form:option>
                                                    <form:option value="REJECTED">Từ chối</form:option>
                                                    <form:option value="CONFIRMED">Xác nhận</form:option>
                                                </c:if>
                                                <c:if test="${newBill.status == 'PAYMENT_PENDING'}">
                                                    <form:option value="PAYMENT_PENDING">Chờ thanh toán MoMo</form:option>
                                                    <form:option value="REJECTED">Từ chối</form:option>
                                                </c:if>
                                                <c:if test="${newBill.status == 'CONFIRMED'}">
                                                    <form:option value="CONFIRMED">Đã xác nhận</form:option>
                                                    <form:option value="PENDING">Đang giao hàng</form:option>
                                                    <form:option value="CANCELLED">Đã hủy</form:option>
                                                </c:if>
                                                <c:if test="${newBill.status == 'PENDING'}">
                                                    <form:option value="PENDING">Đang giao hàng</form:option>
                                                    <form:option value="COMPLETED">Giao hàng thành công</form:option>
                                                </c:if>
                                                <c:if test="${newBill.status == 'COMPLETED'}">
                                                    <form:option value="COMPLETED">Giao hàng thành công</form:option>
                                                </c:if>
                                                <c:if test="${newBill.status == 'CANCELLED'}">
                                                    <form:option value="CANCELLED">Đã hủy</form:option>
                                                </c:if>
                                                <c:if test="${newBill.status == 'REJECTED'}">
                                                    <form:option value="REJECTED">Từ chối</form:option>
                                                </c:if>
                                            </form:select>
                                        </div>
                                    </div>
                                    <div class="admin-form-actions">
                                        <a href="/admin/order" class="btn btn-secondary">Quay lại</a>
                                        <button type="submit" class="btn btn-warning">Cập nhật</button>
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
