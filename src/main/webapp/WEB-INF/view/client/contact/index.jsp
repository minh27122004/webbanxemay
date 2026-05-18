<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Liên hệ Web bán xe máy để được hỗ trợ kiểm tra sản phẩm, lịch nhận hàng, trả góp và đơn hàng.">
    <title>Liên hệ - Web bán xe máy</title>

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

<main class="page-shell">
    <section class="container client-sb2-strip" aria-label="Kênh hỗ trợ">
        <div class="row">
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="d-flex align-items-start justify-content-between gap-3">
                            <div>
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">Hotline</div>
                                <div class="h5 mb-1 font-weight-bold text-gray-800">0900 000 000</div>
                                <p class="mb-0 small text-gray-600">Gọi nhanh để kiểm tra sản phẩm, màu và lịch nhận hàng.</p>
                            </div>
                            <div class="client-sb2-icon bg-primary-soft text-primary">
                                <i class="fas fa-phone-alt" aria-hidden="true"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-success shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="d-flex align-items-start justify-content-between gap-3">
                            <div>
                                <div class="text-xs font-weight-bold text-success text-uppercase mb-1">Email</div>
                                <div class="h5 mb-1 font-weight-bold text-gray-800">maytinhpc@gmail.com</div>
                                <p class="mb-0 small text-gray-600">Gửi thông tin đơn hàng, thông tin hoặc yêu cầu hỗ trợ.</p>
                            </div>
                            <div class="client-sb2-icon bg-success-soft text-success">
                                <i class="fas fa-envelope" aria-hidden="true"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-info shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="d-flex align-items-start justify-content-between gap-3">
                            <div>
                                <div class="text-xs font-weight-bold text-info text-uppercase mb-1">Thời gian</div>
                                <div class="h5 mb-1 font-weight-bold text-gray-800">8:30 - 21:00</div>
                                <p class="mb-0 small text-gray-600">Hỗ trợ trước khi mua, xác nhận đơn và sau bàn giao.</p>
                            </div>
                            <div class="client-sb2-icon bg-info-soft text-info">
                                <i class="fas fa-headset" aria-hidden="true"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-warning shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="d-flex align-items-start justify-content-between gap-3">
                            <div>
                                <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">Chatbot</div>
                                <div class="h5 mb-1 font-weight-bold text-gray-800">Hỗ trợ nhanh</div>
                                <p class="mb-0 small text-gray-600">Hỏi nhanh giá bán, tồn kho và thông tin cơ bản của sản phẩm.</p>
                            </div>
                            <div class="client-sb2-icon bg-warning-soft text-warning">
                                <i class="fas fa-comments" aria-hidden="true"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="client-sb2-toolbar">
            <a class="btn btn-primary btn-icon-split" href="tel:0900000000">
                <span class="icon text-white-50"><i class="fas fa-phone-alt" aria-hidden="true"></i></span>
                <span class="text">Gọi hotline</span>
            </a>
            <a class="btn btn-outline-primary btn-icon-split" href="mailto:maytinhpc@gmail.com">
                <span class="icon"><i class="fas fa-envelope" aria-hidden="true"></i></span>
                <span class="text">Gửi email</span>
            </a>
            <a class="btn btn-outline-primary btn-icon-split" href="/products">
                <span class="icon"><i class="fas fa-store" aria-hidden="true"></i></span>
                <span class="text">Xem sản phẩm</span>
            </a>
        </div>
    </section>

    <nav class="container mb-4" aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
            <li class="breadcrumb-item active" aria-current="page">Liên hệ</li>
        </ol>
    </nav>

    <section class="container">
        <div class="section-heading product-list-heading">
            <div>
                <p class="section-kicker">Liên hệ Web bán xe máy</p>
                <h1 class="section-title">Chọn đúng kênh để xử lý nhanh trước và sau khi mua xe máy</h1>
                <p class="section-copy">
                    Hotline, email và chatbot luôn sẵn sàng cho nhu cầu kiểm tra sản phẩm, thủ tục trả góp, lịch giao hàng hoặc cập nhật đơn hàng.
                </p>
            </div>
            <div class="product-list-summary" aria-label="Kênh hỗ trợ">
                <span><strong>3</strong> kênh hỗ trợ chính</span>
                <span>Hotline, email và chatbot cho từng nhu cầu liên hệ</span>
            </div>
        </div>

        <div class="collection-ribbon" aria-label="Định hướng liên hệ">
            <article class="collection-spotlight">
                <span>Gọi hotline</span>
                <strong>Phù hợp khi cần kiểm tra sản phẩm còn hàng, màu sắc hoặc thời gian nhận hàng trong ngày.</strong>
                <p>Kênh phù hợp nhất cho các trường hợp cần phản hồi trực tiếp trước khi chốt đơn.</p>
            </article>
            <article class="collection-spotlight">
                <span>Gửi email</span>
                <strong>Dùng khi cần gửi thông tin chi tiết như mã đơn, thông tin hoặc yêu cầu hỗ trợ sau mua.</strong>
                <p>Email giúp lưu lại nội dung trao đổi đầy đủ và thuận tiện theo dõi hơn.</p>
            </article>
            <article class="collection-spotlight">
                <span>Dùng chatbot</span>
                <strong>Phù hợp khi cần hỏi nhanh giá bán, danh mục hoặc vài thông tin cơ bản của sản phẩm.</strong>
                <p>Hotline và email phù hợp hơn cho các trao đổi cần xác nhận trực tiếp với cửa hàng.</p>
            </article>
        </div>
    </section>

    <section class="container consulting-section">
        <div class="section-heading">
            <div>
                <p class="section-kicker">Kênh hỗ trợ</p>
                <h2 class="section-title">Liên hệ đúng chỗ để tiết kiệm thời gian</h2>
                <p class="section-copy">
                    Mỗi kênh phù hợp với một nhu cầu khác nhau: hỏi trước khi mua, xác nhận sau khi đặt hoặc cập nhật lịch giao hàng.
                </p>
            </div>
        </div>
        <div class="consulting-grid">
            <div class="consulting-visual consulting-visual-left" aria-hidden="true">
                <span>Hotline</span>
                <strong>0900 000 000</strong>
            </div>
            <div class="consulting-content">
                <h3>Thông tin nên chuẩn bị</h3>
                <ol>
                    <li>Tên sản phẩm, màu sắc hoặc phiên bản đang quan tâm.</li>
                    <li>Nhu cầu trả góp, hóa đơn cần kiểm tra hoặc khung giờ muốn nhận hàng.</li>
                    <li>Mã đơn hàng khi cần cập nhật trạng thái sau khi đã đặt.</li>
                </ol>
                <div class="client-sb2-toolbar compact">
                    <a class="btn btn-primary" href="tel:0900000000">Gọi ngay</a>
                    <a class="btn btn-outline-primary" href="mailto:maytinhpc@gmail.com">Gửi email</a>
                </div>
            </div>
            <div class="consulting-visual consulting-visual-right" aria-hidden="true">
                <span>Email hỗ trợ</span>
                <strong>maytinhpc@gmail.com</strong>
            </div>
        </div>
    </section>

    <section class="container">
        <div class="trust-strip">
            <div class="trust-item">
                <strong>Kênh liên hệ rõ ràng</strong>
                <span>Hotline, email và chatbot hỗ trợ từng nhu cầu trao đổi với cửa hàng.</span>
            </div>
            <div class="trust-item">
                <strong>Phản hồi theo nhu cầu</strong>
                <span>Hỗ trợ từ giai đoạn tham khảo sản phẩm đến cập nhật đơn hàng sau khi đặt.</span>
            </div>
            <div class="trust-item">
                <strong>Thông tin minh bạch</strong>
                <span>Lịch nhận hàng, hóa đơn, trả góp và hậu mãi được trao đổi rõ trước khi chốt.</span>
            </div>
        </div>
    </section>
</main>

<jsp:include page="../layout/chatbotWidget.jsp"/>
<jsp:include page="../layout/footer.jsp"/>

<a href="#" class="btn btn-primary back-to-top" aria-label="Lên đầu trang"><i class="bi bi-arrow-up"></i></a>

<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="/client/lib/easing/easing.min.js"></script>
<script src="/client/lib/waypoints/waypoints.min.js"></script>
<script src="/client/lib/owlcarousel/owl.carousel.min.js"></script>
<script src="/client/lib/lightbox/js/lightbox.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
<script src="/client/js/main.js"></script>
</body>
</html>
