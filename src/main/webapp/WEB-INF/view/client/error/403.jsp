<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <meta name="description" content="Cần đăng nhập đúng tài khoản để tiếp tục sử dụng chức năng này của Web bán xe máy."/>
    <title>Không có quyền truy cập - Web bán xe máy</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700&family=Raleway:wght@700;800&display=swap"
          rel="stylesheet">
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
</head>

<body>
<main class="status-shell">
    <section class="status-card" aria-labelledby="error-title">
        <div class="status-brand">Web bán xe máy</div>
        <p class="status-code">403</p>
        <h1 id="error-title">Không có quyền truy cập</h1>
        <p>Tài khoản hiện tại chưa có quyền thực hiện thao tác này. Vui lòng đăng nhập bằng tài khoản phù hợp hoặc quay lại trang chủ.</p>
        <div class="status-actions">
            <a class="btn btn-primary" href="/login">Đăng nhập</a>
            <a class="btn btn-outline-primary" href="/">Về trang chủ</a>
        </div>
    </section>
</main>
</body>

</html>
