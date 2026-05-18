<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content="Cập nhật mật khẩu mới cho tài khoản Web bán xe máy."/>
    <title>Cập nhật mật khẩu - Web bán xe máy</title>
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js" crossorigin="anonymous"></script>
</head>

<body class="auth-page">
<main class="auth-shell">
    <section class="auth-intro">
        <a href="/" class="brand-lockup auth-brand">
            <span class="brand-mark">PC</span>
            <span>
                <span class="brand-name">Web bán xe máy</span>
                <span class="brand-tagline">Xe máy chính hãng</span>
            </span>
        </a>
        <h1>Tạo mật khẩu mới</h1>
        <p>Dùng mật khẩu đủ mạnh và không chia sẻ mã xác nhận cho người khác.</p>
    </section>

    <section class="auth-card" aria-labelledby="updatePasswordTitle">
        <h2 id="updatePasswordTitle">Cập nhật mật khẩu</h2>
        <p>Nhập mật khẩu mới để hoàn tất khôi phục tài khoản.</p>

        <form:form action="/forget/confirmed/updatepass" method="post" modelAttribute="registerUser">
            <div class="form-floating mb-3 position-relative auth-password">
                <form:password class="form-control" path="password" id="password" placeholder="Mật khẩu mới"
                               autocomplete="new-password"/>
                <label for="password">Mật khẩu mới</label>
                <button class="password-toggle" id="togglePasswordRe" type="button" aria-label="Hiện hoặc ẩn mật khẩu">
                    <i class="fa fa-eye-slash" aria-hidden="true"></i>
                </button>
                <form:errors path="password" cssClass="invalid-feedback d-block"/>
            </div>
            <div class="form-floating mb-3">
                <form:password class="form-control" path="rePassword" id="rePassword" placeholder="Nhập lại mật khẩu"
                               autocomplete="new-password"/>
                <label for="rePassword">Nhập lại mật khẩu</label>
                <form:errors path="rePassword" cssClass="invalid-feedback d-block"/>
            </div>
            <button class="btn btn-primary w-100" type="submit">Cập nhật mật khẩu</button>
        </form:form>

        <div class="auth-switch">
            <a href="/forget">Quay lại</a>
        </div>
    </section>
</main>

<script src="/client/lib/bootstrap/bootstrap.bundle.min.js"></script>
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
