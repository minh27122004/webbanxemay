<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8">
    <title>Giỏ hàng - Web bán xe máy</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta name="description" content="Xem lại sản phẩm, phiên bản, màu sắc và tổng thanh toán dự kiến tại Web bán xe máy.">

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

<body class="cart-page">
<div id="spinner"
     class="show w-100 vh-100 bg-white position-fixed translate-middle top-50 start-50 d-flex align-items-center justify-content-center">
    <div class="spinner-grow text-primary" role="status">
        <span class="visually-hidden">Đang tải...</span>
    </div>
</div>

<jsp:include page="../layout/header.jsp"/>

<main class="container page-shell cart-shell">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
            <li class="breadcrumb-item active" aria-current="page">Giỏ hàng</li>
        </ol>
    </nav>

    <c:if test="${empty cartDetails}">
        <div class="section-heading">
            <div>
                <p class="section-kicker">Giỏ hàng</p>
                <h1 class="section-title">Giỏ hàng đang trống</h1>
                <p class="section-copy">Chọn một sản phẩm phù hợp với nhu cầu di chuyển để bắt đầu đơn hàng.</p>
            </div>
            <a href="/products" class="btn btn-primary">Xem sản phẩm</a>
        </div>
        <div class="empty-state">
            <h2>Chưa có sản phẩm nào trong giỏ</h2>
            <p>Web bán xe máy hỗ trợ so sánh sản phẩm, phiên bản, màu sắc và phương án giao hàng trước khi đặt.</p>
            <a class="btn btn-primary" href="/products">Khám phá xe máy chính hãng</a>
        </div>
    </c:if>

    <c:if test="${not empty cartDetails}">
        <c:set var="shippingFee" value="30000"/>
        <c:set var="grandTotal" value="${totalPrice + shippingFee}"/>
        <c:set var="totalUnits" value="0"/>
        <c:forEach var="cartDetail" items="${cartDetails}">
            <c:set var="safeQuantity"
                   value="${cartDetail.quantity <= cartDetail.product.quantity ? cartDetail.quantity : cartDetail.product.quantity}"/>
            <c:set var="totalUnits" value="${totalUnits + safeQuantity}"/>
        </c:forEach>

        <section class="cart-hero">
            <div class="cart-hero-copy">
                <p class="section-kicker">Giỏ hàng</p>
                <h1 class="section-title">Xem lại lựa chọn sản phẩm trước khi nhập thông tin giao hàng</h1>
                <p class="section-copy">Kiểm tra sản phẩm, phiên bản, màu sắc và số lượng. Cửa hàng sẽ xác nhận tồn kho, hóa đơn và lịch giao hàng trước khi chốt đơn.</p>
                <div class="cart-hero-actions">
                    <a href="/products" class="btn btn-outline-primary">
                        <i class="fas fa-plus" aria-hidden="true"></i>
                        Thêm sản phẩm khác
                    </a>
                    <a href="/contact" class="cart-hero-link">
                        <i class="fas fa-headset" aria-hidden="true"></i>
                        Cần liên hệ hỗ trợ?
                    </a>
                </div>
            </div>
            <div class="cart-hero-trust" aria-label="Cam kết mua xe máy">
                <div class="cart-trust-flag">
                    <i class="fas fa-shield-alt" aria-hidden="true"></i>
                    <span>Xe máy chính hãng</span>
                </div>
                <div class="cart-trust-flag">
                    <i class="fas fa-store" aria-hidden="true"></i>
                    <span>Cửa hàng xác nhận trước khi giao</span>
                </div>
                <div class="cart-trust-flag">
                    <i class="fas fa-file-signature" aria-hidden="true"></i>
                    <span>Giấy tờ minh bạch</span>
                </div>
            </div>
        </section>

        <ol class="checkout-stepper" aria-label="Tiến trình đặt hàng">
            <li class="is-active">
                <span class="step-index">1</span>
                <span class="step-copy">
                    <strong>Giỏ hàng</strong>
                    <span>Kiểm tra sản phẩm</span>
                </span>
            </li>
            <li>
                <span class="step-index">2</span>
                <span class="step-copy">
                    <strong>Thông tin giao hàng</strong>
                    <span>Địa chỉ và liên hệ</span>
                </span>
            </li>
            <li>
                <span class="step-index">3</span>
                <span class="step-copy">
                    <strong>Xác nhận</strong>
                    <span>Cửa hàng gọi lại</span>
                </span>
            </li>
        </ol>

        <div class="cart-insights" aria-label="Tổng quan giỏ hàng">
            <article class="cart-insight-card">
                <span class="cart-insight-icon"><i class="fas fa-motorcycle" aria-hidden="true"></i></span>
                <div>
                    <span class="cart-insight-label">Sản phẩm đã chọn</span>
                    <strong>${cartDetails.size()} sản phẩm, ${totalUnits} món</strong>
                    <p>Danh sách đang chờ cửa hàng xác nhận.</p>
                </div>
            </article>
            <article class="cart-insight-card">
                <span class="cart-insight-icon"><i class="fas fa-receipt" aria-hidden="true"></i></span>
                <div>
                    <span class="cart-insight-label">Tạm tính hiện tại</span>
                    <strong data-cart-total-price="${totalPrice}">
                        <fmt:formatNumber type="number" value="${totalPrice}"/> đ
                    </strong>
                    <p>Giá sản phẩm sau ưu đãi, chưa gồm phí giao dự kiến.</p>
                </div>
            </article>
            <article class="cart-insight-card">
                <span class="cart-insight-icon"><i class="fas fa-user-check" aria-hidden="true"></i></span>
                <div>
                    <span class="cart-insight-label">Xác nhận từ cửa hàng</span>
                    <strong>Trong ngày làm việc</strong>
                    <p>Tư vấn 1:1 về màu, lịch giao hàng và trả góp.</p>
                </div>
            </article>
        </div>

        <div class="row g-4 align-items-start cart-layout">
            <section class="col-xl-8 col-lg-7">
                <div class="cart-items-panel">
                    <div class="cart-panel-head">
                        <div>
                            <p class="cart-panel-kicker">Sản phẩm đang chọn</p>
                            <h2>Danh sách sản phẩm trong giỏ</h2>
                        </div>
                        <span class="cart-panel-badge">Giữ thông tin sản phẩm trước khi sang bước giao hàng</span>
                    </div>

                    <div class="cart-item-list">
                        <c:forEach var="cartDetail" items="${cartDetails}" varStatus="status">
                            <c:set var="linePrice"
                                   value="${cartDetail.product.finalPrice > 0 ? cartDetail.product.finalPrice : cartDetail.product.price}"/>
                            <c:set var="safeQuantity"
                                   value="${cartDetail.quantity <= cartDetail.product.quantity ? cartDetail.quantity : cartDetail.product.quantity}"/>
                            <c:set var="productNameLower" value="${fn:toLowerCase(cartDetail.product.name)}"/>
                            <c:set var="brandName" value="${fn:substringBefore(cartDetail.product.name, ' ')}"/>
                            <c:set var="displayImage" value="/images/products/honda-vision-2026.png"/>
                            <c:if test="${not empty cartDetail.product.images}">
                                <c:set var="displayImage" value="/images/products/${cartDetail.product.images[0].url}"/>
                            </c:if>
                            <c:set var="displayVersion" value="Phiên bản xác nhận theo cửa hàng"/>
                            <c:set var="displayColor" value="Màu sắc xác nhận trước khi giao"/>
                            <c:set var="deliveryNote" value="Cửa hàng gọi xác nhận sản phẩm, màu sắc và lịch giao hàng."/>

                            <c:choose>
                                <c:when test="${fn:contains(productNameLower, 'dell')}">
                                    <c:set var="displayImage" value="/images/products/yamaha-janus-red.png"/>
                                    <c:set var="displayVersion" value="Phiên bản Tiêu chuẩn 2026"/>
                                    <c:set var="displayColor" value="Đỏ ánh kim"/>
                                </c:when>
                                <c:when test="${fn:contains(productNameLower, 'wave alpha')}">
                                    <c:set var="displayImage" value="/images/products/yamaha-janus-red.png"/>
                                    <c:set var="displayVersion" value="Phiên bản 110cc 2026"/>
                                    <c:set var="displayColor" value="Đen mờ"/>
                                </c:when>
                                <c:when test="${fn:contains(productNameLower, 'msi')}">
                                    <c:set var="displayImage" value="/images/products/honda-winner-x-red.png"/>
                                    <c:set var="displayVersion" value="Phiên bản Thể thao"/>
                                    <c:set var="displayColor" value="Đỏ GP phối xanh"/>
                                </c:when>
                                <c:when test="${fn:contains(productNameLower, 'lenovo')}">
                                    <c:set var="displayImage" value="/images/products/honda-adv-160-brown.png"/>
                                    <c:set var="displayVersion" value="Phiên bản ABS"/>
                                    <c:set var="displayColor" value="Xám nhám phối xanh"/>
                                    <c:set var="deliveryNote" value="Cửa hàng xác nhận lịch giao hàng theo khu vực."/>
                                </c:when>
                                <c:when test="${fn:contains(productNameLower, 'acer')}">
                                    <c:set var="displayImage" value="/images/products/honda-vision-2026.png"/>
                                    <c:set var="displayVersion" value="Phiên bản Adventure 160"/>
                                    <c:set var="displayColor" value="Nâu cát"/>
                                </c:when>
                            </c:choose>

                            <c:set var="stockClass" value="is-available"/>
                            <c:set var="stockText" value="Còn ${cartDetail.product.quantity} sản phẩm sẵn sàng xác nhận"/>
                            <c:if test="${cartDetail.product.quantity <= 10}">
                                <c:set var="stockClass" value="is-medium"/>
                                <c:set var="stockText" value="Còn ${cartDetail.product.quantity} sản phẩm trong hệ thống"/>
                            </c:if>
                            <c:if test="${cartDetail.product.quantity <= 5}">
                                <c:set var="stockClass" value="is-low"/>
                                <c:set var="stockText" value="Tồn kho ít, nên xác nhận sớm"/>
                            </c:if>

                            <article class="cart-item-card">
                                <div class="cart-item-media">
                                    <div class="cart-item-visual">
                                        <span class="cart-item-brand">${brandName}</span>
                                        <img src="${displayImage}"
                                             class="cart-product-img" alt="${cartDetail.product.name}" loading="lazy">
                                    </div>
                                </div>

                                <div class="cart-item-body">
                                    <div class="cart-item-main">
                                        <div class="cart-item-title-row">
                                            <div>
                                                <a class="cart-product-name" href="/product/${cartDetail.product.productId}">
                                                    ${cartDetail.product.name}
                                                </a>
                                                <p class="cart-item-description">${cartDetail.product.description}</p>
                                            </div>
                                            <form method="post" action="/delete-cart-product/${cartDetail.id}" class="cart-remove-form">
                                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                <button class="btn cart-remove-btn" type="submit"
                                                        aria-label="Xóa ${cartDetail.product.name} khỏi giỏ hàng">
                                                    <i class="far fa-trash-alt" aria-hidden="true"></i>
                                                </button>
                                            </form>
                                        </div>

                                        <div class="cart-item-meta" aria-label="Thông tin phiên bản">
                                            <span><i class="fas fa-tag" aria-hidden="true"></i>${displayVersion}</span>
                                            <span><i class="fas fa-palette" aria-hidden="true"></i>${displayColor}</span>
                                            <span><i class="fas fa-map-marker-alt" aria-hidden="true"></i>Bàn giao theo khu vực</span>
                                        </div>

                                        <div class="cart-item-status-row">
                                            <span class="cart-stock-pill ${stockClass}">
                                                <i class="fas fa-circle" aria-hidden="true"></i>${stockText}
                                            </span>
                                            <span class="cart-delivery-note">${deliveryNote}</span>
                                        </div>
                                    </div>

                                    <div class="cart-item-finance">
                                        <div class="cart-price-box">
                                            <span class="cart-price-label">Đơn giá</span>
                                            <strong><fmt:formatNumber type="number" value="${linePrice}"/> đ</strong>
                                            <c:if test="${cartDetail.product.price > linePrice}">
                                                <span class="cart-price-original">
                                                    <fmt:formatNumber type="number" value="${cartDetail.product.price}"/> đ
                                                </span>
                                            </c:if>
                                        </div>

                                        <div class="cart-quantity-box">
                                            <span class="cart-price-label">Số lượng</span>
                                            <div class="input-group quantity cart-quantity">
                                                <button class="btn btn-minus" type="button"
                                                        aria-label="Giảm số lượng ${cartDetail.product.name}">
                                                    <i class="fa fa-minus" aria-hidden="true"></i>
                                                </button>
                                                <input type="number" id="cartQuantity${status.index}"
                                                       class="form-control text-center cart-quantity-input"
                                                       value="${safeQuantity}"
                                                       min="1"
                                                       max="${cartDetail.product.quantity}"
                                                       data-cart-detail-id="${cartDetail.id}"
                                                       data-cart-detail-price="${linePrice}"
                                                       data-cart-detail-index="${status.index}">
                                                <button class="btn btn-plus" type="button"
                                                        aria-label="Tăng số lượng ${cartDetail.product.name}">
                                                    <i class="fa fa-plus" aria-hidden="true"></i>
                                                </button>
                                            </div>
                                        </div>

                                        <div class="cart-total-box">
                                            <span class="cart-price-label">Thành tiền</span>
                                            <strong data-cart-detail-id="${cartDetail.id}" class="cart-line-total">
                                                <fmt:formatNumber type="number" value="${linePrice * safeQuantity}"/> đ
                                            </strong>
                                            <c:if test="${cartDetail.product.price > linePrice}">
                                                <span class="cart-savings">
                                                    Tiết kiệm <fmt:formatNumber type="number"
                                                                                value="${cartDetail.product.price - linePrice}"/> đ / sản phẩm
                                                </span>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </div>

                <section class="cart-support-panel" aria-label="Hỗ trợ trước khi đặt">
                    <div class="cart-support-copy">
                        <p class="cart-panel-kicker">Hỗ trợ trước khi đặt</p>
                        <h2>Cần tư vấn thêm trước khi chốt đơn?</h2>
                        <p>Đội ngũ tư vấn hỗ trợ rà lại sản phẩm, màu sắc, địa chỉ giao hàng và phương án trả góp phù hợp.</p>
                    </div>
                    <ul class="cart-support-list">
                        <li><i class="fas fa-check-circle" aria-hidden="true"></i><span>Tư vấn chọn phiên bản và màu sắc.</span></li>
                        <li><i class="fas fa-check-circle" aria-hidden="true"></i><span>Xác nhận tồn kho tại cửa hàng trước khi giao.</span></li>
                        <li><i class="fas fa-check-circle" aria-hidden="true"></i><span>Hỗ trợ trả góp và thông tin nhận hàng.</span></li>
                        <li><i class="fas fa-check-circle" aria-hidden="true"></i><span>Minh bạch lịch giao hàng theo địa chỉ.</span></li>
                    </ul>
                    <div class="cart-support-actions">
                        <a class="btn btn-primary btn-icon-split" href="/contact">
                            <span class="icon"><i class="fas fa-comments" aria-hidden="true"></i></span>
                            <span class="text">Liên hệ tư vấn</span>
                        </a>
                        <a class="btn btn-outline-primary btn-icon-split" href="/products">
                            <span class="icon"><i class="fas fa-store" aria-hidden="true"></i></span>
                            <span class="text">Thêm sản phẩm khác</span>
                        </a>
                    </div>
                </section>
            </section>

            <aside class="col-xl-4 col-lg-5">
                <section class="summary-panel cart-summary cart-summary-card" aria-label="Tóm tắt đơn hàng">
                    <span class="cart-summary-kicker">Bước tiếp theo</span>
                    <h2>Chuẩn bị thanh toán</h2>
                    <p class="cart-summary-copy">Bước tiếp theo là nhập thông tin giao hàng. Cửa hàng vẫn xác nhận sản phẩm, màu sắc và lịch giao hàng trước khi chốt.</p>

                    <div class="summary-row">
                        <span>Tạm tính</span>
                        <strong data-cart-total-price="${totalPrice}">
                            <fmt:formatNumber type="number" value="${totalPrice}"/> đ
                        </strong>
                    </div>
                    <div class="summary-row">
                        <span>Phí giao dự kiến</span>
                        <strong><fmt:formatNumber type="number" value="${shippingFee}"/> đ</strong>
                    </div>
                    <div class="summary-row">
                        <span>Tư vấn mua hàng</span>
                        <strong>Miễn phí</strong>
                    </div>
                    <div class="summary-total">
                        <span>Tổng thanh toán dự kiến</span>
                        <strong data-cart-total-price-free="${grandTotal}">
                            <fmt:formatNumber type="number" value="${grandTotal}"/> đ
                        </strong>
                    </div>

                    <ul class="cart-summary-trust">
                        <li><i class="fas fa-certificate" aria-hidden="true"></i><span>Xe máy chính hãng, hóa đơn minh bạch.</span></li>
                        <li><i class="fas fa-phone-alt" aria-hidden="true"></i><span>Cửa hàng xác nhận sản phẩm và màu trước khi giao.</span></li>
                        <li><i class="fas fa-hand-holding-usd" aria-hidden="true"></i><span>Hỗ trợ trả góp nếu cần.</span></li>
                        <li><i class="fas fa-route" aria-hidden="true"></i><span>Quy trình bàn giao rõ ràng theo khu vực.</span></li>
                    </ul>

                    <div class="cart-summary-process">
                        <h3>Quy trình sau khi bấm xác nhận</h3>
                        <p><span>1</span> Nhập thông tin giao hàng và phương thức thanh toán.</p>
                        <p><span>2</span> Cửa hàng gọi lại xác nhận tồn kho, hóa đơn và lịch giao hàng.</p>
                        <p><span>3</span> Hoàn tất thanh toán theo hướng dẫn minh bạch.</p>
                    </div>

                    <form:form action="/confirm-checkout" method="post" modelAttribute="cart" id="submitConfirm">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        <div class="d-none">
                            <c:forEach var="cartDetail" items="${cartDetails}" varStatus="status">
                                <c:set var="safeQuantity"
                                       value="${cartDetail.quantity <= cartDetail.product.quantity ? cartDetail.quantity : cartDetail.product.quantity}"/>
                                <form:input class="form-control" type="text" value="${cartDetail.id}"
                                            path="cartDetails[${status.index}].id"/>
                                <form:input class="form-control cart-hidden-quantity" type="text"
                                            value="${safeQuantity}"
                                            path="cartDetails[${status.index}].quantity"/>
                            </c:forEach>
                        </div>
                        <button id="btn-confirm" class="btn btn-primary cart-checkout-btn w-100" type="submit">
                            <span>Xác nhận và thanh toán</span>
                            <i class="fas fa-arrow-right" aria-hidden="true"></i>
                        </button>
                    </form:form>

                    <p class="cart-summary-note">Giá, màu sắc và thời gian giao sẽ được xác nhận lại trước khi bàn giao thực tế.</p>
                </section>
            </aside>
        </div>

        <div class="mobile-checkout-bar" aria-label="Thanh toán nhanh">
            <div>
                <span>Tổng dự kiến</span>
                <strong data-cart-total-price-free="${grandTotal}">
                    <fmt:formatNumber type="number" value="${grandTotal}"/> đ
                </strong>
            </div>
            <button class="btn btn-primary" type="submit" form="submitConfirm">Thanh toán</button>
        </div>
    </c:if>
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
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
<script src="/client/js/main.js"></script>
</body>

</html>
