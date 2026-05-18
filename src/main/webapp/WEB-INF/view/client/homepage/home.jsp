<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Web bán xe máy - cửa hàng xe máy chính hãng, cập nhật sản phẩm nổi bật, giá bán và hỗ trợ trả góp minh bạch.">
    <title>Trang chủ - Web bán xe máy</title>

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

<body class="home-page">
<div id="spinner"
     class="show w-100 vh-100 bg-white position-fixed translate-middle top-50 start-50 d-flex align-items-center justify-content-center">
    <div class="spinner-grow text-primary" role="status">
        <span class="visually-hidden">Đang tải...</span>
    </div>
</div>

<jsp:include page="../layout/header.jsp"/>
<jsp:include page="../layout/banner.jsp"/>

<main class="home-main">
    <section class="container home-quick-access-section" aria-label="Truy cập nhanh">
        <div class="quick-access-grid">
            <a class="quick-access-card" href="#featured-products" data-home-filter-link="all">
                <span class="quick-access-icon"><i class="fas fa-motorcycle" aria-hidden="true"></i></span>
                <strong>Xe mới</strong>
                <small>Khám phá các mẫu xe nổi bật mới cập nhật</small>
            </a>
            <a class="quick-access-card" href="#featured-products" data-home-filter-link="office">
                <span class="quick-access-icon"><i class="fas fa-city" aria-hidden="true"></i></span>
                <strong>Xe tay ga đô thị</strong>
                <small>Gọn nhẹ, tiết kiệm xăng, phù hợp đi làm và đi học hằng ngày</small>
            </a>
            <a class="quick-access-card" href="#featured-products" data-home-filter-link="gaming">
                <span class="quick-access-icon"><i class="fas fa-road" aria-hidden="true"></i></span>
                <strong>Xe thể thao</strong>
                <small>Tăng tốc tốt, dáng thể thao, phù hợp đi phố lẫn đi xa</small>
            </a>
            <a class="quick-access-card" href="#services">
                <span class="quick-access-icon"><i class="fas fa-credit-card" aria-hidden="true"></i></span>
                <strong>Trả góp</strong>
                <small>Ước tính nhanh và được tư vấn thông tin trong ngày</small>
            </a>
            <a class="quick-access-card" href="/contact">
                <span class="quick-access-icon"><i class="fas fa-map-marker-alt" aria-hidden="true"></i></span>
                <strong>Liên hệ tư vấn</strong>
                <small>Đặt lịch tư vấn, chỉ đường hoặc gọi trực tiếp</small>
            </a>
        </div>
    </section>

    <section class="container home-reasons-section" aria-labelledby="reasonsTitle">
        <div class="section-heading section-heading-centered">
            <div>
                <p class="section-kicker">Lý do chọn Web bán xe máy</p>
                <h2 id="reasonsTitle" class="section-title">Chọn xe máy chính hãng dễ hơn, rõ giá hơn và yên tâm hơn</h2>
                <p class="section-copy">
                    Mẫu xe mới được cập nhật liên tục, giá bán rõ ràng, hỗ trợ trả góp nhanh và tư vấn theo đúng nhu cầu.
                </p>
            </div>
        </div>

        <div class="reasons-grid">
            <article class="reason-card">
                <span class="reason-icon"><i class="fas fa-check-circle" aria-hidden="true"></i></span>
                <h3>Xe máy chính hãng, hóa đơn minh bạch</h3>
                <p>Thông tin phiên bản, bảo hành và thủ tục bàn giao được trình bày rõ trước khi chốt đơn.</p>
            </article>
            <article class="reason-card">
                <span class="reason-icon"><i class="fas fa-comments-dollar" aria-hidden="true"></i></span>
                <h3>Tư vấn đúng nhu cầu, đúng ngân sách</h3>
                <p>Gợi ý theo nhu cầu đi phố, đi làm, đi học hoặc đi xa để bạn chọn đúng mẫu xe nhanh hơn.</p>
            </article>
            <article class="reason-card">
                <span class="reason-icon"><i class="fas fa-credit-card" aria-hidden="true"></i></span>
                <h3>Hỗ trợ trả góp trong ngày</h3>
                <p>Kiểm tra thông tin nhanh, báo chi phí rõ ràng và chủ động hẹn lịch nhận hàng phù hợp.</p>
            </article>
            <article class="reason-card">
                <span class="reason-icon"><i class="fas fa-headset" aria-hidden="true"></i></span>
                <h3>Cửa hàng mở cửa 8:30 - 21:00</h3>
                <p>Hotline, email và chatbot luôn sẵn để đặt lịch tư vấn, giữ hàng hoặc xác nhận tồn kho.</p>
            </article>
        </div>
    </section>

   

  

    <section class="container home-featured-shell" id="featured-products">
        <div class="section-heading section-heading-spacious">
            <div>
                <p class="section-kicker">Mẫu xe nổi bật</p>
                <h2 class="section-title">Những mẫu xe đang được quan tâm nhất</h2>
                <p class="section-copy">Xem nhanh hình ảnh, giá bán, ưu đãi và tình trạng còn hàng trước khi đặt lịch xem xe.</p>
            </div>
            <div class="product-list-summary">
                <span><strong>${featuredTotal}</strong> mẫu xe đang mở bán</span>
                <a class="btn btn-primary" href="/products">Xem toàn bộ</a>
            </div>
        </div>

        <div class="home-filter-tabs" role="tablist" aria-label="Lọc nhanh sản phẩm nổi bật">
            <button class="home-filter-tab is-active" type="button" data-home-filter="all">Tất cả</button>
            <button class="home-filter-tab" type="button" data-home-filter="office">Xe tay ga đô thị</button>
            <button class="home-filter-tab" type="button" data-home-filter="gaming">Xe thể thao</button>
            <button class="home-filter-tab" type="button" data-home-filter="component">Phụ kiện</button>
            <button class="home-filter-tab" type="button" data-home-filter="desktop">Xe điện</button>
        </div>

        <c:if test="${empty featuredProducts}">
            <div class="empty-state">
                <h2>Chưa có mẫu xe để hiển thị</h2>
                <p>Dữ liệu xe đang được cập nhật. Các mẫu xe mới sẽ sớm hiển thị tại đây.</p>
                <a class="btn btn-primary" href="/products">Đi tới trang xe máy</a>
            </div>
        </c:if>

        <div class="row g-4 featured-grid" data-featured-grid>
            <c:forEach var="product" items="${featuredProducts}">
                <c:set var="salePrice" value="${product.price - (product.discount * product.price / 100)}"/>
                <c:set var="savingAmount" value="${product.price - salePrice}"/>
                <c:set var="categoryNameLower" value="${not empty product.category ? fn:toLowerCase(product.category.name) : ''}"/>
                <c:set var="productSegment" value="other"/>
                <c:choose>
                    <c:when test="${fn:contains(categoryNameLower, 'van phong') or fn:contains(categoryNameLower, 'văn phòng')}">
                        <c:set var="productSegment" value="office"/>
                    </c:when>
                    <c:when test="${fn:contains(categoryNameLower, 'gaming')}">
                        <c:set var="productSegment" value="gaming"/>
                    </c:when>
                    <c:when test="${fn:contains(categoryNameLower, 'linh kien') or fn:contains(categoryNameLower, 'phụ kiện')}">
                        <c:set var="productSegment" value="component"/>
                    </c:when>
                    <c:when test="${fn:contains(categoryNameLower, 'xe dien') or fn:contains(categoryNameLower, 'xe điện')}">
                        <c:set var="productSegment" value="desktop"/>
                    </c:when>
                </c:choose>
                <div class="col-sm-6 col-xl-4" data-product-filter-item data-product-filter="${productSegment}">
                    <article class="feature-product-card">
                        <a class="feature-product-media" href="/product/${product.productId}" aria-label="Xem ${product.name}">
                            <c:choose>
                                <c:when test="${not empty product.images}">
                                    <img src="/images/products/${product.images[0].url}" alt="${product.name}" loading="lazy">
                                </c:when>
                                <c:otherwise>
                                    <span class="product-image-placeholder">Chưa có ảnh</span>
                                </c:otherwise>
                            </c:choose>
                        </a>

                        <div class="feature-product-body">
                            <div class="feature-product-meta">
                                <span class="feature-product-category">
                                    <c:choose>
                                        <c:when test="${not empty product.category}">${product.category.name}</c:when>
                                        <c:otherwise>Mẫu xe nổi bật</c:otherwise>
                                    </c:choose>
                                </span>
                                <c:if test="${product.discount > 0}">
                                    <span class="feature-product-sale">Ưu đãi <fmt:formatNumber type="number" value="${product.discount}"/>%</span>
                                </c:if>
                            </div>

                            <h3 class="feature-product-title">
                                <a href="/product/${product.productId}">${product.name}</a>
                            </h3>

                            <div class="feature-product-price" aria-label="Giá bán">
                                <strong><fmt:formatNumber type="number" value="${salePrice}"/> đ</strong>
                                <c:if test="${product.discount > 0}">
                                    <span><fmt:formatNumber type="number" value="${product.price}"/> đ</span>
                                </c:if>
                            </div>

                            <div class="feature-product-support">
                                <span><i class="fas fa-shield-alt" aria-hidden="true"></i> Chính hãng</span>
                                <span><i class="fas fa-wallet" aria-hidden="true"></i> Trả góp nhanh</span>
                                <c:if test="${product.discount > 0}">
                                    <span><i class="fas fa-tag" aria-hidden="true"></i> Tiết kiệm <fmt:formatNumber type="number" value="${savingAmount}"/> đ</span>
                                </c:if>
                                <c:if test="${product.discount <= 0}">
                                    <span><i class="fas fa-headset" aria-hidden="true"></i> Tư vấn 1:1</span>
                                </c:if>
                            </div>

                            <div class="feature-product-actions">
                                <a href="/product/${product.productId}" class="btn btn-primary">Xem chi tiết</a>
                                <form action="/add-product-to-cart/${product.productId}" method="post">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <c:choose>
                                        <c:when test="${product.quantity > 0}">
                                            <button class="btn btn-outline-primary btnAddToCartDefault" data-product-id="${product.productId}" type="submit">
                                                Thêm vào giỏ
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <button class="btn btn-outline-primary" type="button" disabled>Hết hàng</button>
                                        </c:otherwise>
                                    </c:choose>
                                </form>
                            </div>
                        </div>
                    </article>
                </div>
            </c:forEach>
        </div>

        <div class="empty-state product-filter-empty" data-product-filter-empty hidden>
            <h2>Chưa có sản phẩm phù hợp bộ lọc này</h2>
            <p>Hãy chuyển sang nhóm khác hoặc xem toàn bộ danh sách mẫu xe đang mở bán.</p>
            <button class="btn btn-primary" type="button" data-home-filter="all">Xem tất cả sản phẩm</button>
        </div>
    </section>

  

    <section class="container social-proof-section" aria-labelledby="socialProofTitle">
        <div class="section-heading">
            <div>
                <p class="section-kicker">Social proof</p>
                <h2 id="socialProofTitle" class="section-title">Khách hàng tin chọn vì xe đúng thông tin, tư vấn nhanh và hỗ trợ rõ ràng</h2>
                <p class="section-copy">Những con số và đánh giá thực tế cho thấy vì sao nhiều khách chốt đơn ngay sau khi được tư vấn trực tiếp.</p>
            </div>
        </div>

        <div class="proof-metrics-grid">
            <article class="proof-metric-card">
                <strong>500+</strong>
                <span>đơn đã giao</span>
            </article>
            <article class="proof-metric-card">
                <strong>98%</strong>
                <span>khách hàng hài lòng sau tư vấn</span>
            </article>
            <article class="proof-metric-card">
                <strong>8:30 - 21:00</strong>
                <span>cửa hàng hỗ trợ mỗi ngày</span>
            </article>
            <article class="proof-metric-card">
                <strong>Trong ngày</strong>
                <span>hỗ trợ trả góp nhanh</span>
            </article>
        </div>

        <div class="proof-badges">
            <span>Honda chính hãng</span>
            <span>Kawasaki chính hãng</span>
            <span>VinFast / Xe điện</span>
            <span>Hỗ trợ tài chính nhanh</span>
            <span>Bảo hành minh bạch</span>
        </div>

        <div class="testimonial-grid">
            <article class="testimonial-card">
                <div class="testimonial-stars" aria-label="5 sao">
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                </div>
                <p>"Tư vấn rất nhanh, báo rõ khác biệt từng phiên bản và chủ động giữ đúng màu sắc tôi cần."</p>
                <strong>Minh Anh</strong>
                <span>Khách mua xe</span>
            </article>
            <article class="testimonial-card">
                <div class="testimonial-stars" aria-label="5 sao">
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                </div>
                <p>"Phần trả góp dễ hiểu, nhân viên hướng dẫn thông tin gọn và báo tiến độ rất rõ trong ngày."</p>
                <strong>Quang Duy</strong>
                <span>Khách mua xe trả góp</span>
            </article>
            <article class="testimonial-card">
                <div class="testimonial-stars" aria-label="5 sao">
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                    <i class="fas fa-star" aria-hidden="true"></i>
                </div>
                <p>"Tôi xem vài phút là chọn được mẫu xe phù hợp và đặt lịch tư vấn luôn, rất nhanh."</p>
                <strong>Thanh Tùng</strong>
                <span>Khách đặt lịch tư vấn</span>
            </article>
        </div>
    </section>

    <c:if test="${not empty homeMiddleBanners}">
        <section class="container promo-banner-section" aria-labelledby="promoBannerTitle">
            <div class="section-heading">
                <div>
                    <p class="section-kicker">Ưu đãi nổi bật</p>
                    <h2 id="promoBannerTitle" class="section-title">Thông tin khuyến mại và chương trình đang áp dụng</h2>
                </div>
            </div>

            <div class="promo-banner-grid">
                <c:forEach var="banner" items="${homeMiddleBanners}">
                    <article class="promo-banner-card">
                        <div class="promo-banner-copy">
                            <span>Ưu đãi đang chạy</span>
                            <h3>${banner.title}</h3>
                            <c:if test="${not empty banner.buttonText or not empty banner.targetUrl}">
                                <a class="btn btn-outline-primary" href="${not empty banner.targetUrl ? banner.targetUrl : '/products'}">
                                    <c:choose>
                                        <c:when test="${not empty banner.buttonText}">${banner.buttonText}</c:when>
                                        <c:otherwise>Xem thêm</c:otherwise>
                                    </c:choose>
                                </a>
                            </c:if>
                        </div>
                        <c:if test="${not empty banner.imageUrl}">
                            <img src="${banner.imageUrl}" alt="${banner.title}">
                        </c:if>
                    </article>
                </c:forEach>
            </div>
        </section>
    </c:if>

    <c:if test="${not empty landingPage}">
        <section class="container editorial-section" aria-labelledby="editorialTitle">
            <div class="editorial-card">
                <div class="editorial-copy">
                    <p class="section-kicker">${landingPage.pageType}</p>
                    <h2 id="editorialTitle" class="section-title">${landingPage.title}</h2>
                    <c:if test="${not empty landingPage.summary}">
                        <p class="section-copy">${landingPage.summary}</p>
                    </c:if>
                    <a class="btn btn-primary" href="/p/${landingPage.slug}">Xem nội dung chi tiết</a>
                </div>
                <c:if test="${not empty landingFaqItems}">
                    <div class="editorial-faqs">
                        <c:forEach var="faq" items="${landingFaqItems}" end="1">
                            <article class="editorial-faq-card">
                                <span>FAQ</span>
                                <strong>${faq.question}</strong>
                                <div><c:out value="${faq.answerHtml}" escapeXml="false"/></div>
                            </article>
                        </c:forEach>
                    </div>
                </c:if>
            </div>
        </section>
    </c:if>

    <section class="container contact-section" id="contact-consulting">
        <div class="contact-shell">
            <div class="contact-copy">
                <p class="section-kicker">Tư vấn / liên hệ</p>
                <h2 class="section-title">Gọi ngay để giữ hàng, đặt lịch tư vấn hoặc kiểm tra trả góp</h2>
                <p class="section-copy">Cửa hàng luôn sẵn sàng xác nhận tồn kho, báo giá nhanh và chốt lịch xem xe phù hợp cho bạn trong ngày.</p>

                <div class="contact-info-grid">
                    <article class="contact-info-card">
                        <span>Hotline</span>
                        <strong>0900 000 000</strong>
                    </article>
                    <article class="contact-info-card">
                        <span>Email</span>
                        <strong>support@webbanxemay.vn</strong>
                    </article>
                    <article class="contact-info-card">
                        <span>Giờ mở cửa</span>
                        <strong>8:30 - 21:00</strong>
                    </article>
                    <article class="contact-info-card">
                        <span>Địa chỉ</span>
                        <strong>12 Nguyễn Văn Linh, TP. Hồ Chí Minh</strong>
                    </article>
                </div>

                <div class="contact-actions">
                    <a class="btn btn-primary" href="tel:0900000000">Gọi ngay</a>
                    <a class="btn btn-outline-primary" href="/contact">Đặt lịch tư vấn</a>
                    <a class="btn btn-outline-primary" href="https://maps.google.com/?q=12+Nguyen+Van+Linh+TP+Ho+Chi+Minh" target="_blank" rel="noopener">Chỉ đường</a>
                </div>
            </div>

            <div class="contact-panel">
                <div class="contact-panel-top">
                    <span class="contact-panel-label">Tư vấn trong 3 bước</span>
                    <h3>Đặt lịch nhanh, chốt đúng mẫu xe cần xem</h3>
                </div>
                <ol class="contact-steps">
                    <li>Chọn mẫu xe, màu sắc hoặc nhu cầu di chuyển bạn đang quan tâm.</li>
                    <li>Để lại số điện thoại hoặc gọi hotline để cửa hàng xác nhận tồn kho.</li>
                    <li>Nhận lịch hẹn xem xe, tư vấn trả góp hoặc lịch bàn giao phù hợp.</li>
                </ol>
                <div class="contact-map-card">
                    <strong>Web bán xe máy</strong>
                    <span>Không gian xem xe trực tiếp, hỗ trợ tư vấn và hậu mãi tại chỗ.</span>
                </div>
            </div>
        </div>
    </section>

   
</main>

<jsp:include page="../layout/chatbotWidget.jsp"/>
<jsp:include page="../layout/footer.jsp"/>

<div class="mobile-action-bar d-md-none">
    <a href="tel:0900000000">
        <i class="fas fa-phone-alt" aria-hidden="true"></i>
        <span>Gọi ngay</span>
    </a>
    <a href="#" onclick="toggleChat(); return false;">
        <i class="fas fa-comments" aria-hidden="true"></i>
        <span>Chat</span>
    </a>
    <a href="#services">
        <i class="fas fa-credit-card" aria-hidden="true"></i>
        <span>Trả góp</span>
    </a>
</div>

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
