<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Đơn hàng xe máy đã được ghi nhận tại Web bán xe máy.">
    <title>Đặt hàng thành công - Web bán xe máy</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700&family=Raleway:wght@700;800&display=swap"
          rel="stylesheet">
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="/client/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="/client/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="/client/css/bootstrap.min.css" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
</head>

<body>
<div id="spinner"
     class="show w-100 vh-100 bg-white position-fixed translate-middle top-50 start-50 d-flex align-items-center justify-content-center">
    <div class="spinner-grow text-primary" role="status">
        <span class="visually-hidden">Đang tải...</span>
    </div>
</div>

<jsp:include page="../layout/header.jsp"/>

<main class="container page-shell">
    <section class="success-panel">
        <div class="success-icon">
            <i class="fa fa-check" aria-hidden="true"></i>
        </div>
        <p class="section-kicker">Đơn hàng đã được ghi nhận</p>
        <h1>Đơn hàng đã được gửi thành công</h1>
        <p>
            Web bán xe máy sẽ kiểm tra thông tin và liên hệ xác nhận lịch giao hàng. Trạng thái đơn được cập nhật trong lịch sử mua hàng.
        </p>
        <div class="hero-actions justify-content-center">
            <a class="btn btn-primary" href="/order-history">Xem lịch sử mua hàng</a>
            <a class="btn btn-outline-primary" href="/products">Tiếp tục mua sắm</a>
        </div>
    </section>

    <section class="client-sb2-strip">
        <div class="row">
            <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">Bước tiếp theo</div>
                        <div class="font-weight-bold text-gray-800">Chờ xác nhận đơn</div>
                        <p class="mb-0 small text-gray-600">Shop sẽ kiểm tra sản phẩm và liên hệ để chốt lại thời gian giao hoặc nhận tại cửa hàng.</p>
                    </div>
                </div>
            </div>
            <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-success shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="text-xs font-weight-bold text-success text-uppercase mb-1">Theo dõi trạng thái</div>
                        <div class="font-weight-bold text-gray-800">Trong lịch sử mua hàng</div>
                        <p class="mb-0 small text-gray-600">Theo dõi tiến độ, hủy đơn đang chờ xác nhận và đánh giá sau mua.</p>
                    </div>
                </div>
            </div>
            <div class="col-xl-4 col-md-12 mb-4">
                <div class="card border-left-info shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="text-xs font-weight-bold text-info text-uppercase mb-1">Cần hỗ trợ thêm?</div>
                        <div class="font-weight-bold text-gray-800">Hotline 0900 000 000</div>
                        <p class="mb-0 small text-gray-600">Liên hệ khi cần cập nhật địa chỉ, thời gian nhận hàng hoặc phương thức thanh toán.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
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
</body>

</html>
