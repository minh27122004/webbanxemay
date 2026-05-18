<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <meta name="description" content="Web bán xe máy đang gặp lỗi xử lý tạm thời."/>
    <title>Lỗi hệ thống - Web bán xe máy</title>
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
        <p class="status-code">500</p>
        <h1 id="error-title">Có lỗi xảy ra</h1>
        <p>Hệ thống chưa thể xử lý yêu cầu này. Vui lòng quay lại trang chủ hoặc thử lại sau ít phút.</p>
        <div class="status-actions">
            <a class="btn btn-primary" href="/">Về trang chủ</a>
            <a class="btn btn-outline-primary" href="/products">Xem sản phẩm</a>
        </div>
    </section>
</main>
</body>

</html>
