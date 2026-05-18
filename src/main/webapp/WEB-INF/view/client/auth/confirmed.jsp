<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content="Xác nhận mã khôi phục mật khẩu Web bán xe máy."/>
    <title>Xác nhận mã - Web bán xe máy</title>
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
        <h1>Kiểm tra email</h1>
        <p>Nhập mã xác nhận để tiếp tục đặt lại mật khẩu.</p>
    </section>

    <section class="auth-card" aria-labelledby="confirmTitle">
        <h2 id="confirmTitle">Xác nhận email</h2>
        <p>Mã gồm 6 chữ số đã được gửi đến email đăng ký.</p>

        <form:form action="/forget/confirmed" method="post" modelAttribute="registerUser">
            <div class="form-floating mb-3">
                <form:input path="confirmCode" class="form-control" id="confirmCode" placeholder="Mã xác nhận"
                            inputmode="numeric" autocomplete="one-time-code"/>
                <label for="confirmCode">Mã xác nhận</label>
                <c:if test="${not empty error}">
                    <div class="invalid-feedback d-block">${error}</div>
                </c:if>
            </div>
            <button class="btn btn-primary w-100" type="submit">Xác nhận</button>
        </form:form>

        <div class="auth-switch">
            <a href="/forget">Quay lại nhập email</a>
        </div>
    </section>
</main>

<script src="/client/lib/bootstrap/bootstrap.bundle.min.js"></script>
</body>

</html>
