<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <meta name="description" content="Phiên đăng nhập Web bán xe máy đã hết hạn."/>
    <title>Phiên đăng nhập hết hạn - Web bán xe máy</title>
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
        <p class="status-code">401</p>
        <h1 id="error-title">Phiên đăng nhập đã hết hạn</h1>
        <p>Đăng nhập lại để tiếp tục sử dụng hệ thống.</p>
        <div class="status-actions">
            <a class="btn btn-primary" href="/login">Đăng nhập lại</a>
            <a class="btn btn-outline-primary" href="/">Về trang chủ</a>
        </div>
    </section>
</main>
</body>

</html>
