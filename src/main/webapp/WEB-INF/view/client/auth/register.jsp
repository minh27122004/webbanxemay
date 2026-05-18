<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content="Đăng ký tài khoản Web bán xe máy để mua xe máy và theo dõi đơn hàng."/>
    <title>Đăng ký - Web bán xe máy</title>
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js" crossorigin="anonymous"></script>
</head>

<body class="auth-page">
<main class="auth-shell">
    <section class="auth-intro" aria-label="Lợi ích tài khoản">
        <a href="/" class="brand-lockup auth-brand">
            <span class="brand-mark">PC</span>
            <span>
                <span class="brand-name">Web bán xe máy</span>
                <span class="brand-tagline">Xe máy chính hãng</span>
            </span>
        </a>
        <h1>Tạo tài khoản để đặt hàng nhanh hơn</h1>
        <p>Lưu thông tin liên hệ, kiểm tra trạng thái đơn và gửi đánh giá sau khi nhận sản phẩm.</p>
    </section>

    <section class="auth-card" aria-labelledby="registerTitle">
        <h2 id="registerTitle">Đăng ký</h2>
        <p>Thông tin dùng để liên hệ xác nhận đơn, giao hàng và hỗ trợ sau mua.</p>

        <form:form action="/register" method="post" modelAttribute="registerUser">
            <div class="form-floating mb-3">
                <form:input class="form-control" path="name" id="name" placeholder="Họ tên" autocomplete="name"/>
                <label for="name">Họ tên</label>
                <form:errors path="name" cssClass="invalid-feedback d-block"/>
            </div>
            <div class="form-floating mb-3">
                <form:input class="form-control" path="phone" id="phone" placeholder="Số điện thoại" autocomplete="tel"/>
                <label for="phone">Số điện thoại</label>
                <form:errors path="phone" cssClass="invalid-feedback d-block"/>
            </div>
            <div class="form-floating mb-3">
                <form:input class="form-control" path="email" id="email" placeholder="Email" autocomplete="email"/>
                <label for="email">Email</label>
                <form:errors path="email" cssClass="invalid-feedback d-block"/>
            </div>
            <div class="form-floating mb-3 position-relative auth-password">
                <form:password class="form-control" path="password" id="password" placeholder="Mật khẩu" autocomplete="new-password"/>
                <label for="password">Mật khẩu</label>
                <button class="password-toggle" id="togglePasswordRe" type="button" aria-label="Hiện hoặc ẩn mật khẩu">
                    <i class="fa fa-eye-slash" aria-hidden="true"></i>
                </button>
                <form:errors path="password" cssClass="invalid-feedback d-block"/>
            </div>
            <div class="form-floating mb-3">
                <form:password class="form-control" path="rePassword" id="rePassword" placeholder="Nhập lại mật khẩu" autocomplete="new-password"/>
                <label for="rePassword">Nhập lại mật khẩu</label>
                <form:errors path="rePassword" cssClass="invalid-feedback d-block"/>
            </div>

            <button class="btn btn-primary w-100" type="submit">Tạo tài khoản</button>
        </form:form>

        <div class="auth-switch">
            Đã có tài khoản? <a href="/login">Đăng nhập</a>
        </div>
    </section>
</main>

<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
<script src="/client/lib/bootstrap/bootstrap.bundle.min.js"></script>
<script src="/js/scripts.js"></script>
<script>
    $('#togglePasswordRe').click(function () {
        const passwordRegister = $('#password');
        const passwordRepeatRegister = $('#rePassword');
        const showPassword = passwordRegister.attr('type') === 'password';
        const toggleIcon = $(this).find('i');
        passwordRegister.attr('type', showPassword ? 'text' : 'password');
        passwordRepeatRegister.attr('type', showPassword ? 'text' : 'password');
        toggleIcon.toggleClass('fa-eye-slash', !showPassword).toggleClass('fa-eye', showPassword);
    });
</script>
</body>

</html>
