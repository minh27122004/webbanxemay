<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="heroBanner" value="${not empty homeHeroBanners ? homeHeroBanners[0] : null}"/>
<section class="hero-header"
         aria-labelledby="heroTitle"
         <c:if test="${not empty heroBanner and not empty heroBanner.imageUrl}">style="--hero-banner-image: url('${heroBanner.imageUrl}');"</c:if>>
    <div class="hero-overlay"></div>
    <div class="container hero-shell">
        <div class="hero-content">
            <p class="eyebrow">Cửa hàng xe máy chính hãng</p>
            <h1 id="heroTitle" class="hero-title">
                <c:choose>
                    <c:when test="${not empty heroBanner}">${heroBanner.title}</c:when>
                    <c:otherwise>Chọn đúng sản phẩm, chốt nhanh hơn và an tâm từ lần xem đầu tiên</c:otherwise>
                </c:choose>
            </h1>
            <p class="hero-copy">
                <c:choose>
                    <c:when test="${not empty landingPage and not empty landingPage.summary}">${landingPage.summary}</c:when>
                    <c:otherwise>Từ xe tay ga, xe số đến xe côn tay và mô tô, showroom luôn có mẫu xe nổi bật, giá rõ ràng và hỗ trợ trả góp nhanh trong ngày.</c:otherwise>
                </c:choose>
            </p>

            <div class="hero-benefit-list" aria-label="Thông tin nổi bật">
                <span>Giá từ 18,6 triệu</span>
                <span>Hỗ trợ trả góp trong ngày</span>
                <span>Đặt lịch tư vấn nhanh</span>
            </div>

            <div class="hero-actions">
                <a class="btn btn-primary" href="#featured-products">Xem sản phẩm nổi bật</a>
                <a class="btn btn-outline-light" href="/contact">Đăng ký tư vấn</a>
            </div>

            <div class="hero-proof-row" aria-label="Cam kết mua hàng">
                <div>
                    <strong>500+</strong>
                    <span>đơn đã giao</span>
                </div>
                <div>
                    <strong>8:30 - 21:00</strong>
                    <span>cửa hàng hỗ trợ</span>
                </div>
                <div>
                    <strong>Chính hãng</strong>
                    <span>bảo hành minh bạch</span>
                </div>
            </div>
        </div>

        <aside class="hero-aside" aria-label="Thông tin hành động nhanh">
            <article class="hero-aside-card">
                <span>Giá khởi điểm</span>
                <strong>Từ 18,624,000 đ</strong>
                <p>Phù hợp nhu cầu đi học, đi làm và di chuyển hằng ngày trong phố.</p>
            </article>
            <article class="hero-aside-card">
                <span>Đặt lịch nhanh</span>
                <strong>Xem sản phẩm rồi chốt tư vấn ngay</strong>
                <p>Chọn mẫu xe bạn quan tâm, sau đó để lại thông tin để đội ngũ tư vấn gọi lại và giữ lịch xem xe phù hợp.</p>
            </article>
            <article class="hero-aside-card hero-aside-card-accent">
                <span>Hỗ trợ hôm nay</span>
                <strong>Trả góp, giữ hàng, đặt lịch tư vấn</strong>
                <p>Hotline và email luôn sẵn để xác nhận tồn kho và lịch hẹn trực tiếp.</p>
            </article>
        </aside>
    </div>
</section>
