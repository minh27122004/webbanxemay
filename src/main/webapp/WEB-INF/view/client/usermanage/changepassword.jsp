<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Đổi mật khẩu tài khoản Web bán xe máy.">
    <title>Đổi mật khẩu - Web bán xe máy</title>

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
            <li class="breadcrumb-item"><a href="/client/user">Tài khoản</a></li>
            <li class="breadcrumb-item active" aria-current="page">Đổi mật khẩu</li>
        </ol>
    </nav>

    <div class="section-heading">
        <div>
            <p class="section-kicker">Bảo mật tài khoản</p>
            <h1 class="section-title">Đổi mật khẩu</h1>
            <p class="section-copy">Dùng mật khẩu mới đủ mạnh để bảo vệ thông tin đơn hàng và địa chỉ giao nhận.</p>
        </div>
    </div>

    <div class="row client-sb2-stats-row">
        <div class="col-xl-4 col-md-6 mb-4">
            <div class="card border-left-primary shadow h-100 py-2 client-sb2-stat-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">Tối thiểu nên có</div>
                    <div class="font-weight-bold text-gray-800">8 ký tự</div>
                    <p class="mb-0 small text-gray-600">Kết hợp chữ hoa, chữ thường và số để tăng độ an toàn.</p>
                </div>
            </div>
        </div>
        <div class="col-xl-4 col-md-6 mb-4">
            <div class="card border-left-success shadow h-100 py-2 client-sb2-stat-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-success text-uppercase mb-1">Nên tránh</div>
                    <div class="font-weight-bold text-gray-800">Tên, ngày sinh, số điện thoại</div>
                    <p class="mb-0 small text-gray-600">Các thông tin cá nhân dễ bị đoán và không nên dùng làm mật khẩu.</p>
                </div>
            </div>
        </div>
        <div class="col-xl-4 col-md-12 mb-4">
            <div class="card border-left-warning shadow h-100 py-2 client-sb2-stat-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">Sau khi đổi</div>
                    <div class="font-weight-bold text-gray-800">Đăng nhập lại nếu cần</div>
                    <p class="mb-0 small text-gray-600">Một số phiên đăng nhập cũ có thể cần được làm mới để đồng bộ bảo mật.</p>
                </div>
            </div>
        </div>
    </div>

    <div class="account-panel account-password-panel">
        <h2>Thông tin mật khẩu</h2>
        <c:if test="${not empty update}">
            <div class="alert alert-danger" role="alert">${update}</div>
        </c:if>

        <form:form action="/client/user/changepassword" method="post" modelAttribute="newPass" class="row g-3">
            <div class="col-12">
                <label class="form-label" for="currentPassword">Mật khẩu hiện tại</label>
                <form:input id="currentPassword" path="password" class="form-control" type="password"
                            autocomplete="current-password"/>
                <c:if test="${not empty errorOld}">
                    <div class="invalid-feedback d-block">${errorOld}</div>
                </c:if>
            </div>
            <div class="col-md-6">
                <label class="form-label" for="newPassword">Mật khẩu mới</label>
                <form:input id="newPassword" path="newpassword" class="form-control" type="password"
                            autocomplete="new-password"/>
                <c:if test="${not empty errorNew}">
                    <div class="invalid-feedback d-block">${errorNew}</div>
                </c:if>
                <form:errors path="newpassword" cssClass="invalid-feedback d-block"/>
            </div>
            <div class="col-md-6">
                <label class="form-label" for="confirmPassword">Nhập lại mật khẩu mới</label>
                <form:input id="confirmPassword" path="confirmpassword" class="form-control" type="password"
                            autocomplete="new-password"/>
                <c:if test="${not empty errorConfirm}">
                    <div class="invalid-feedback d-block">${errorConfirm}</div>
                </c:if>
                <form:errors path="confirmpassword" cssClass="invalid-feedback d-block"/>
            </div>
            <div class="col-12 d-flex flex-wrap gap-3">
                <button class="btn btn-primary btn-icon-split" type="submit">
                    <span class="icon text-white-50"><i class="fas fa-key" aria-hidden="true"></i></span>
                    <span class="text">Đổi mật khẩu</span>
                </button>
                <a class="btn btn-outline-primary btn-icon-split" href="/client/user">
                    <span class="icon"><i class="fas fa-arrow-left" aria-hidden="true"></i></span>
                    <span class="text">Quay lại tài khoản</span>
                </a>
            </div>
        </form:form>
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
