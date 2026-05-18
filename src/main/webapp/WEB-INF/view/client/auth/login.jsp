<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content="Đăng nhập tài khoản Web bán xe máy để mua xe máy và theo dõi đơn hàng."/>
    <title>Đăng nhập - Web bán xe máy</title>
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js" crossorigin="anonymous"></script>
</head>

<body class="auth-page">
<c:if test="${not empty success}">
    <div id="PasswordAuthentication" class="auth-toast">
        <i class="fa-solid fa-circle-check" aria-hidden="true"></i>
        <span>Mật khẩu đã được thiết lập lại thành công</span>
    </div>
</c:if>

<main class="auth-shell">
    <section class="auth-intro" aria-label="Giới thiệu Web bán xe máy">
        <a href="/" class="brand-lockup auth-brand">
            <span class="brand-mark">PC</span>
            <span>
                <span class="brand-name">Web bán xe máy</span>
                <span class="brand-tagline">Xe máy chính hãng</span>
            </span>
        </a>
        <h1>Quay lại cửa hàng</h1>
        <p>Theo dõi giỏ hàng, lịch sử đặt hàng và đánh giá trải nghiệm sau khi nhận hàng.</p>
        <ul>
            <li>Giỏ hàng được đồng bộ theo tài khoản</li>
            <li>Thông tin đơn hàng lưu rõ trạng thái</li>
            <li>Hỗ trợ sau mua minh bạch</li>
        </ul>
    </section>

    <section class="auth-card" aria-labelledby="loginTitle">
        <h2 id="loginTitle">Đăng nhập</h2>
        <p>Nhập email và mật khẩu để tiếp tục.</p>
        <form method="post" action="/login">
            <div class="form-floating mb-3">
                <input class="form-control" id="username" type="email" placeholder="name@example.com"
                       name="username" autocomplete="email" required/>
                <label for="username">Email</label>
            </div>
            <div class="form-floating mb-3 position-relative auth-password">
                <input class="form-control" id="password" type="password" placeholder="Mật khẩu"
                       name="password" autocomplete="current-password" required/>
                <label for="password">Mật khẩu</label>
                <button class="password-toggle" id="togglePassword" type="button" aria-label="Hiện hoặc ẩn mật khẩu">
                    <i class="fa fa-eye-slash" aria-hidden="true"></i>
                </button>
            </div>

            <div class="auth-options">
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" value="true" id="loginCheck" name="remember-me"/>
                    <label class="form-check-label" for="loginCheck">Ghi nhớ đăng nhập</label>
                </div>
                <a href="/forget">Quên mật khẩu?</a>
            </div>

            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

            <c:if test="${param.error != null}">
                <div class="auth-error" role="alert">Sai email hoặc mật khẩu. Vui lòng kiểm tra lại.</div>
            </c:if>

            <button class="btn btn-primary w-100" type="submit">Đăng nhập</button>
        </form>
        <div class="auth-switch">
            Chưa có tài khoản? <a href="/register">Đăng ký</a>
        </div>
    </section>
</main>

<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
<script src="/client/lib/bootstrap/bootstrap.bundle.min.js"></script>
<script src="/js/scripts.js"></script>
<script>
    $(document).ready(function () {
        $('#togglePassword').click(function () {
            const passwordField = $('#password');
            const toggleIcon = $(this).find('i');
            const showPassword = passwordField.attr('type') === 'password';
            passwordField.attr('type', showPassword ? 'text' : 'password');
            toggleIcon.toggleClass('fa-eye-slash', !showPassword).toggleClass('fa-eye', showPassword);
        });
        $("#PasswordAuthentication").delay(3000).fadeOut("slow");
    });
</script>
</body>

</html>
