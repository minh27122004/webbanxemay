<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Quản lý thông tin tài khoản Web bán xe máy.">
    <title>Quản lý tài khoản - Web bán xe máy</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700&family=Raleway:wght@700;800&display=swap"
          rel="stylesheet">
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="/client/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="/client/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.css" rel="stylesheet">

    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>
</head>

<body>
<div id="spinner"
     class="show w-100 vh-100 bg-white position-fixed translate-middle top-50 start-50 d-flex align-items-center justify-content-center">
    <div class="spinner-grow text-primary" role="status">
        <span class="visually-hidden">Đang tải...</span>
    </div>
</div>

<jsp:include page="../layout/header.jsp"/>

<main class="container page-shell account-shell">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
            <li class="breadcrumb-item active" aria-current="page">Tài khoản</li>
        </ol>
    </nav>

    <div class="section-heading">
        <div>
            <p class="section-kicker">Tài khoản cá nhân</p>
            <h1 class="section-title">Thông tin nhận hàng</h1>
            <p class="section-copy">Cập nhật thông tin liên hệ để quá trình xác nhận đơn và giao hàng chính xác hơn.</p>
        </div>
        <a class="btn btn-outline-primary" href="/client/user/changepassword">Đổi mật khẩu</a>
    </div>

    <c:if test="${not empty update}">
        <div class="alert alert-success tb-cn" role="status">${update}</div>
    </c:if>

    <div class="row client-sb2-stats-row">
        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-primary shadow h-100 py-2 client-sb2-stat-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">Họ tên</div>
                    <div class="font-weight-bold text-gray-800">${empty customer.name ? 'Chưa cập nhật' : customer.name}</div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-success shadow h-100 py-2 client-sb2-stat-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-success text-uppercase mb-1">Email đăng nhập</div>
                    <div class="font-weight-bold text-gray-800">${customer.email}</div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-info shadow h-100 py-2 client-sb2-stat-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-info text-uppercase mb-1">Điện thoại</div>
                    <div class="font-weight-bold text-gray-800">${empty customer.phone ? 'Chưa cập nhật' : customer.phone}</div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-warning shadow h-100 py-2 client-sb2-stat-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">Ngày sinh</div>
                    <div class="font-weight-bold text-gray-800">${empty date ? 'Chưa cập nhật' : date}</div>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4 align-items-start">
        <aside class="col-lg-4">
            <section class="account-card">
                <div class="account-avatar" aria-hidden="true">
                    <i class="fa fa-user"></i>
                </div>
                <h2>${customer.name}</h2>
                <p>${customer.email}</p>
                <div class="account-meta">
                    <span>Số điện thoại</span>
                    <strong>${empty customer.phone ? 'Chưa cập nhật' : customer.phone}</strong>
                </div>
                <div class="account-meta">
                    <span>Địa chỉ</span>
                    <strong>${empty customer.address ? 'Chưa cập nhật' : customer.address}</strong>
                </div>

                <div class="client-sb2-toolbar compact mt-4">
                    <a class="btn btn-primary btn-icon-split" href="/order-history">
                        <span class="icon text-white-50"><i class="fas fa-receipt" aria-hidden="true"></i></span>
                        <span class="text">Lịch sử mua hàng</span>
                    </a>
                    <a class="btn btn-outline-primary btn-icon-split" href="/products">
                        <span class="icon"><i class="fas fa-store" aria-hidden="true"></i></span>
                        <span class="text">Tiếp tục mua sắm</span>
                    </a>
                </div>
            </section>
        </aside>

        <section class="col-lg-8">
            <div class="account-panel">
                <h2>Cập nhật thông tin</h2>
                <form:form action="/client/user/update" method="post" modelAttribute="newCustomer" class="row g-3">
                    <div class="col-12">
                        <label class="form-label" for="email">Email</label>
                        <input id="email" class="form-control" type="email" value="${customer.email}" disabled>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="name">Họ tên</label>
                        <form:input id="name" path="name" class="form-control" type="text" autocomplete="name"/>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="phone">Số điện thoại</label>
                        <form:input id="phone" path="phone" class="form-control" type="tel" autocomplete="tel"/>
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="address">Địa chỉ</label>
                        <form:input id="address" path="address" class="form-control" type="text" autocomplete="street-address"/>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="dob">Ngày sinh</label>
                        <input id="dob" name="dob" class="form-control" type="date" value="${date}">
                    </div>
                    <div class="col-12">
                        <div class="client-sb2-toolbar compact">
                            <button class="btn btn-primary btn-icon-split" type="submit">
                                <span class="icon text-white-50"><i class="fas fa-save" aria-hidden="true"></i></span>
                                <span class="text">Lưu thay đổi</span>
                            </button>
                            <a class="btn btn-outline-primary btn-icon-split" href="/client/user/changepassword">
                                <span class="icon"><i class="fas fa-lock" aria-hidden="true"></i></span>
                                <span class="text">Đổi mật khẩu</span>
                            </a>
                        </div>
                    </div>
                </form:form>
            </div>
        </section>
    </div>
</main>

<jsp:include page="../layout/footer.jsp"/>

<a href="#" class="btn btn-primary back-to-top" aria-label="Lên đầu trang">
    <i class="fa fa-arrow-up" aria-hidden="true"></i>
</a>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="/client/lib/easing/easing.min.js"></script>
<script src="/client/lib/waypoints/waypoints.min.js"></script>
<script src="/client/lib/lightbox/js/lightbox.min.js"></script>
<script src="/client/lib/owlcarousel/owl.carousel.min.js"></script>
<script src="/client/js/main.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
</body>

</html>
