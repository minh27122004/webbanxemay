<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content="Khôi phục mật khẩu tài khoản Web bán xe máy."/>
    <title>Quên mật khẩu - Web bán xe máy</title>
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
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
        <h1>Khôi phục quyền truy cập tài khoản</h1>
        <p>Nhập email đã đăng ký. Mã xác nhận sẽ được gửi để đặt lại mật khẩu.</p>
    </section>

    <section class="auth-card" aria-labelledby="forgotTitle">
        <h2 id="forgotTitle">Quên mật khẩu</h2>
        <p>Mã xác nhận sẽ được gửi đến email tài khoản.</p>

        <form:form action="/forget" method="post" modelAttribute="registerUser">
            <div class="form-floating mb-3">
                <form:input class="form-control" path="email" id="email" placeholder="Email" autocomplete="email"/>
                <label for="email">Email</label>
                <form:errors path="email" cssClass="invalid-feedback d-block"/>
            </div>
            <button class="btn btn-primary w-100" type="submit">Gửi mã xác nhận</button>
        </form:form>

        <div class="auth-switch">
            Nhớ mật khẩu? <a href="/login">Đăng nhập</a>
        </div>
    </section>
</main>

<script src="/client/lib/bootstrap/bootstrap.bundle.min.js"></script>
</body>

</html>
