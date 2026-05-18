<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="${not empty contentPage.seoDescription ? contentPage.seoDescription : contentPage.summary}">
    <title>${not empty contentPage.seoTitle ? contentPage.seoTitle : contentPage.title} - Web bán xe máy</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700&family=Raleway:wght@700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="/client/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="/client/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/client/css/style.css" rel="stylesheet">
    <style>
        .static-page-shell { padding-top: 150px; padding-bottom: 72px; }
        .page-breadcrumb { max-width: 1160px; margin: 0 auto 24px; }
        .page-hero {
            max-width: 1160px;
            margin: 0 auto 28px;
            display: grid;
            gap: 20px;
        }
        .page-hero--finance {
            grid-template-columns: minmax(0, 1fr) 320px;
            align-items: start;
        }
        .page-title {
            margin: 0;
            color: #18212f;
            font-size: clamp(2.4rem, 4vw, 4rem);
            line-height: 1.08;
        }
        .page-summary {
            margin: 16px 0 0;
            max-width: 62ch;
            font-size: 1.08rem;
            line-height: 1.75;
            color: #54606f;
        }
        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 24px;
        }
        .hero-highlights {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 18px;
        }
        .hero-highlight {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 14px;
            border: 1px solid #dce7dd;
            border-radius: 8px;
            background: #f8fbf8;
            color: #215c41;
            font-size: .95rem;
            font-weight: 600;
        }
        .support-rail {
            padding: 20px 22px;
            border: 1px solid #dce7dd;
            border-radius: 8px;
            background: linear-gradient(180deg, #f7fbf8, #eef6f0);
        }
        .support-rail h2 {
            margin: 0;
            font-size: 1.15rem;
            color: #18212f;
        }
        .support-rail p {
            margin: 12px 0 0;
            color: #566171;
            line-height: 1.7;
        }
        .support-rail__meta {
            display: grid;
            gap: 10px;
            margin: 18px 0;
        }
        .support-rail__meta span {
            color: #215c41;
            font-weight: 700;
        }
        .support-rail__actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .guide-nav {
            max-width: 1160px;
            margin: 0 auto 28px;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }
        .guide-nav a {
            display: inline-flex;
            align-items: center;
            padding: 10px 14px;
            border: 1px solid #dce5ef;
            border-radius: 8px;
            color: #31506e;
            font-weight: 600;
            background: #fff;
            text-decoration: none;
        }
        .guide-nav a:hover {
            color: #215c41;
            border-color: #b9d5c0;
        }
        .page-content {
            max-width: 1160px;
            margin: 0 auto;
        }
        .page-content__article {
            max-width: 880px;
            color: #3f4656;
            font-size: 1rem;
            line-height: 1.85;
        }
        .page-content__article > * + * {
            margin-top: 18px;
        }
        .page-content__article h2,
        .page-content__article h3 {
            color: #18212f;
            margin-top: 0;
        }
        .page-content__article p:last-child {
            margin-bottom: 0;
        }
        .guide-section {
            margin-top: 38px;
        }
        .guide-section h2 {
            margin-bottom: 12px;
            font-size: 1.65rem;
        }
        .guide-section p {
            color: #566171;
        }
        .guide-card-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
            margin-top: 18px;
        }
        .guide-card-grid--3 {
            grid-template-columns: repeat(3, minmax(0, 1fr));
        }
        .guide-card,
        .guide-step,
        .estimate-box {
            border: 1px solid #dfe7df;
            border-radius: 8px;
            background: #fff;
            padding: 20px;
        }
        .guide-card h3,
        .guide-step h3 {
            margin: 0 0 10px;
            font-size: 1.08rem;
        }
        .guide-checklist,
        .guide-card ul {
            margin: 0;
            padding-left: 18px;
        }
        .guide-checklist li,
        .guide-card li {
            margin-top: 8px;
        }
        .guide-step-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 16px;
            margin-top: 18px;
        }
        .guide-step__index {
            display: inline-flex;
            width: 34px;
            height: 34px;
            align-items: center;
            justify-content: center;
            margin-bottom: 12px;
            border-radius: 8px;
            background: #1f7a53;
            color: #fff;
            font-weight: 800;
        }
        .guide-note {
            margin-top: 18px;
            padding: 18px 20px;
            border-left: 4px solid #1f7a53;
            background: #f7fbf8;
            color: #4d5967;
            border-radius: 8px;
        }
        .content-banner {
            max-width: 1160px;
            margin: 36px auto 0;
            padding: 24px 28px;
            border: 1px solid #dfe7df;
            border-radius: 8px;
            background: linear-gradient(135deg, #f7fbf7, #eef6f0);
        }
        .content-banner__grid {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(280px, 420px);
            gap: 24px;
            align-items: center;
        }
        .content-banner__eyebrow {
            margin: 0 0 10px;
            color: #2f855a;
            font-size: .85rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .04em;
        }
        .content-banner__title {
            margin: 0;
            color: #1f2937;
            font-size: clamp(1.35rem, 2vw, 2rem);
            line-height: 1.25;
        }
        .content-banner__copy {
            margin: 14px 0 0;
            color: #5b6472;
            max-width: 52ch;
        }
        .content-banner__actions {
            margin-top: 18px;
        }
        .content-banner__media {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 220px;
            padding: 12px;
            border-radius: 8px;
            background: rgba(255, 255, 255, .72);
        }
        .content-banner__media-link {
            display: flex;
            width: 100%;
            justify-content: center;
        }
        .content-banner__image {
            width: 100%;
            max-height: 280px;
            object-fit: contain;
            display: block;
        }
        .finance-estimate {
            max-width: 1160px;
            margin: 42px auto 0;
            display: grid;
            grid-template-columns: minmax(0, 1fr) 320px;
            gap: 24px;
            align-items: start;
        }
        .estimate-box h2 {
            margin: 0 0 10px;
            color: #18212f;
        }
        .estimate-box p {
            color: #566171;
        }
        .estimate-table-wrap {
            overflow-x: auto;
            margin-top: 16px;
        }
        .estimate-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 720px;
        }
        .estimate-table th,
        .estimate-table td {
            padding: 14px 16px;
            border-bottom: 1px solid #e6edf5;
            text-align: left;
            vertical-align: top;
        }
        .estimate-table th {
            color: #31506e;
            font-size: .92rem;
            text-transform: uppercase;
            letter-spacing: .04em;
        }
        .estimate-table td strong {
            color: #18212f;
        }
        .estimate-side {
            padding: 20px 22px;
            border: 1px solid #dfe7df;
            border-radius: 8px;
            background: #fff;
        }
        .estimate-side h2 {
            margin: 0;
            color: #18212f;
            font-size: 1.1rem;
        }
        .estimate-side ul {
            margin: 16px 0 0;
            padding-left: 18px;
        }
        .estimate-side li {
            margin-top: 10px;
            color: #566171;
        }
        .estimate-side__actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-top: 18px;
        }
        .faq-section {
            max-width: 1160px;
            margin: 48px auto 0;
        }
        .faq-intro {
            margin: 10px 0 20px;
            color: #5b6472;
            max-width: 60ch;
        }
        .faq-list {
            display: grid;
            gap: 14px;
        }
        .faq-item {
            border: 1px solid #e3e6f0;
            border-radius: 8px;
            background: #fff;
            overflow: hidden;
        }
        .faq-question {
            list-style: none;
            cursor: pointer;
            padding: 18px 22px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            font-size: 1.05rem;
            font-weight: 700;
            color: #1f2937;
        }
        .faq-question::-webkit-details-marker {
            display: none;
        }
        .faq-icon {
            flex: 0 0 auto;
            color: #2f855a;
            transition: transform .2s ease;
        }
        .faq-item[open] .faq-icon {
            transform: rotate(180deg);
        }
        .faq-answer {
            padding: 0 22px 20px;
            color: #4b5563;
            line-height: 1.75;
        }
        .faq-answer p:last-child {
            margin-bottom: 0;
        }
        @media (max-width: 991.98px) {
            .static-page-shell { padding-top: 128px; }
            .page-hero--finance,
            .finance-estimate,
            .content-banner__grid,
            .guide-card-grid,
            .guide-card-grid--3,
            .guide-step-grid {
                grid-template-columns: 1fr;
            }
            .content-banner__media {
                order: -1;
                min-height: 180px;
            }
        }
    </style>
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

<c:set var="currentPagePath" value="${'/p/'.concat(contentPage.slug)}"/>
<c:set var="currentPageAltPath" value="${'/page/'.concat(contentPage.slug)}"/>
<c:set var="isFaqHubPage" value="${contentPage.slug == 'cau-hoi-thuong-gap'}"/>

<main class="container-fluid px-0 static-page-shell">
    <nav class="page-breadcrumb" aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
            <li class="breadcrumb-item active" aria-current="page">${contentPage.title}</li>
        </ol>
    </nav>

    <c:if test="${not empty pageBanners}">
        <c:forEach var="banner" items="${pageBanners}">
            <c:if test="${banner.pagePosition == 'TOP'}">
                <c:set var="isClientTarget"
                       value="${not empty banner.targetUrl and not fn:startsWith(banner.targetUrl, '/admin') and banner.targetUrl ne currentPagePath and banner.targetUrl ne currentPageAltPath}"/>
                <c:set var="displayTitle"
                       value="${fn:replace(fn:replace(fn:replace(banner.title, 'Banner Đầu - ', ''), 'Banner Giữa - ', ''), 'Banner Cuối - ', '')}"/>
                <c:set var="duplicateBanner"
                       value="${fn:toLowerCase(displayTitle) == fn:toLowerCase(contentPage.title) and empty banner.buttonText and not isClientTarget}"/>
                <c:if test="${not duplicateBanner}">
                    <section class="content-banner" aria-label="Nội dung nổi bật đầu trang">
                        <div class="content-banner__grid">
                            <div>
                                <p class="content-banner__eyebrow">Nội dung nổi bật</p>
                                <h2 class="content-banner__title">${displayTitle}</h2>
                                <c:if test="${not empty contentPage.summary}">
                                    <p class="content-banner__copy">${contentPage.summary}</p>
                                </c:if>
                                <c:if test="${isClientTarget and not empty banner.buttonText}">
                                    <div class="content-banner__actions">
                                        <a class="btn btn-primary" href="${banner.targetUrl}">${banner.buttonText}</a>
                                    </div>
                                </c:if>
                            </div>
                            <div class="content-banner__media">
                                <c:choose>
                                    <c:when test="${isClientTarget}">
                                        <a href="${banner.targetUrl}" class="content-banner__media-link">
                                            <img src="${banner.imageUrl}" alt="${displayTitle}" class="content-banner__image"/>
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${banner.imageUrl}" alt="${displayTitle}" class="content-banner__image"/>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </section>
                </c:if>
            </c:if>
        </c:forEach>
    </c:if>

    <section class="page-hero ${financePage ? 'page-hero--finance' : ''}">
        <div>
            <h1 class="page-title">${contentPage.title}</h1>
            <c:if test="${not empty contentPage.summary}">
                <p class="page-summary">${contentPage.summary}</p>
            </c:if>

            <c:if test="${financePage}">
                <div class="hero-actions">
                    <a class="btn btn-primary" href="/contact">Đăng ký tư vấn</a>
                    <a class="btn btn-outline-primary" href="#financeEstimate">Tính thử trả góp</a>
                </div>
                <div class="hero-highlights">
                    <span class="hero-highlight"><i class="fas fa-bolt" aria-hidden="true"></i>Duyệt thông tin nhanh</span>
                    <span class="hero-highlight"><i class="fas fa-credit-card" aria-hidden="true"></i>Nhiều hình thức thanh toán</span>
                    <span class="hero-highlight"><i class="fas fa-headset" aria-hidden="true"></i>Có nhân viên hỗ trợ</span>
                </div>
            </c:if>
        </div>

        <c:if test="${financePage}">
            <aside class="support-rail" aria-label="Hỗ trợ trả góp">
                <h2>Cần hỗ trợ ngay?</h2>
                <p>Đội ngũ tư vấn có thể rà nhanh hình thức phù hợp, mức trả trước và sản phẩm đang sẵn hàng.</p>
                <div class="support-rail__meta">
                    <div><span>Hotline:</span> 0900 000 000</div>
                    <div><span>Khung giờ:</span> 8:30 - 21:00</div>
                    <div><span>Kênh hỗ trợ:</span> Gọi điện, chat hoặc gửi form liên hệ</div>
                </div>
                <div class="support-rail__actions">
                    <a class="btn btn-primary" href="/contact">Nhận báo giá trả góp</a>
                    <a class="btn btn-outline-primary" href="/products">Xem sản phẩm đang có</a>
                </div>
            </aside>
        </c:if>
    </section>

    <c:if test="${financePage}">
        <nav class="guide-nav" aria-label="Mục lục nhanh">
            <a href="#loan-types">Hình thức trả góp</a>
            <a href="#documents">Hồ sơ</a>
            <a href="#process">Quy trình</a>
            <a href="#financeEstimate">Minh họa</a>
            <c:if test="${not empty faqItems}">
                <a href="#faqTitle">FAQ</a>
            </c:if>
        </nav>
    </c:if>

    <section class="page-content">
        <article class="page-content__article">
            <c:out value="${contentPage.contentHtml}" escapeXml="false"/>
        </article>
    </section>

    <c:if test="${financePage and not empty financeExamples}">
        <section id="financeEstimate" class="finance-estimate" aria-labelledby="financeEstimateTitle">
            <div class="estimate-box">
                <h2 id="financeEstimateTitle">Minh họa trả góp từ sản phẩm đang có trong hệ thống</h2>
                <p>Bảng dưới đây lấy giá trực tiếp từ dữ liệu sản phẩm hiện tại. Mức trả trước đang minh họa theo tỷ lệ 30% để người xem có một mốc tham chiếu nhanh.</p>
                <div class="estimate-table-wrap">
                    <table class="estimate-table">
                        <thead>
                        <tr>
                            <th>Sản phẩm</th>
                            <th>Giá đang áp dụng</th>
                            <th>Trả trước</th>
                            <th>Kỳ hạn</th>
                            <th>Ước tính mỗi tháng</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="example" items="${financeExamples}">
                            <tr>
                                <td><strong>${example.productName}</strong></td>
                                <td><fmt:formatNumber value="${example.finalPrice}" type="number"/> đ</td>
                                <td><fmt:formatNumber value="${example.downPaymentAmount}" type="number"/> đ (${example.downPaymentRate}%)</td>
                                <td>${example.termMonths} tháng</td>
                                <td><fmt:formatNumber value="${example.monthlyPaymentAmount}" type="number"/> đ/tháng</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
            <aside class="estimate-side" aria-label="Lưu ý minh họa">
                <h2>Lưu ý minh bạch</h2>
                <ul>
                    <li>Mức trả góp chỉ mang tính minh họa, chưa bao gồm chính sách của từng đối tác tài chính.</li>
                    <li>Khoản trả trước, lãi suất và phí thông tin có thể thay đổi theo thông tin thực tế.</li>
                    <li>Nhân viên sẽ xác nhận lại hóa đơn, khả năng duyệt và lịch nhận hàng trước khi chốt.</li>
                </ul>
                <div class="estimate-side__actions">
                    <a class="btn btn-primary" href="/contact">Liên hệ để nhận phương án</a>
                    <a class="btn btn-outline-primary" href="/products">Chọn sản phẩm trước</a>
                </div>
            </aside>
        </section>
    </c:if>

    <c:if test="${not empty pageBanners}">
        <c:forEach var="banner" items="${pageBanners}">
            <c:if test="${banner.pagePosition == 'MIDDLE'}">
                <c:set var="isClientTarget"
                       value="${not empty banner.targetUrl and not fn:startsWith(banner.targetUrl, '/admin') and banner.targetUrl ne currentPagePath and banner.targetUrl ne currentPageAltPath}"/>
                <c:set var="displayTitle"
                       value="${fn:replace(fn:replace(fn:replace(banner.title, 'Banner Đầu - ', ''), 'Banner Giữa - ', ''), 'Banner Cuối - ', '')}"/>
                <c:set var="duplicateBanner"
                       value="${fn:toLowerCase(displayTitle) == fn:toLowerCase(contentPage.title)}"/>
                <c:if test="${not duplicateBanner}">
                    <section class="content-banner" aria-label="Nội dung liên quan giữa trang">
                        <div class="content-banner__grid">
                            <div>
                                <p class="content-banner__eyebrow">Thông tin liên quan</p>
                                <h2 class="content-banner__title">${displayTitle}</h2>
                                <c:if test="${not empty contentPage.summary}">
                                    <p class="content-banner__copy">${contentPage.summary}</p>
                                </c:if>
                                <c:if test="${isClientTarget and not empty banner.buttonText}">
                                    <div class="content-banner__actions">
                                        <a class="btn btn-primary" href="${banner.targetUrl}">${banner.buttonText}</a>
                                    </div>
                                </c:if>
                            </div>
                            <div class="content-banner__media">
                                <c:choose>
                                    <c:when test="${isClientTarget}">
                                        <a href="${banner.targetUrl}" class="content-banner__media-link">
                                            <img src="${banner.imageUrl}" alt="${displayTitle}" class="content-banner__image"/>
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${banner.imageUrl}" alt="${displayTitle}" class="content-banner__image"/>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </section>
                </c:if>
            </c:if>
        </c:forEach>
    </c:if>

    <c:if test="${not empty faqItems}">
        <section class="faq-section" aria-labelledby="faqTitle">
            <div class="section-heading">
                <div>
                    <p class="section-kicker">FAQ</p>
                    <h2 id="faqTitle" class="section-title">${isFaqHubPage ? 'Giải đáp nhanh' : 'Câu hỏi thường gặp'}</h2>
                </div>
            </div>
            <p class="faq-intro">${isFaqHubPage ? 'Chọn câu hỏi để xem câu trả lời ngắn gọn và đúng trọng tâm.' : 'Các câu hỏi dưới đây được lấy từ dữ liệu FAQ đang gắn với nội dung này hoặc cùng chủ đề trong hệ thống.'}</p>
            <div class="faq-list">
                <c:forEach var="faq" items="${faqItems}" varStatus="status">
                    <details class="faq-item" <c:if test="${status.first}">open</c:if>>
                        <summary class="faq-question">
                            <span>${faq.question}</span>
                            <span class="faq-icon"><i class="fas fa-chevron-down"></i></span>
                        </summary>
                        <div class="faq-answer">
                            <c:out value="${faq.answerHtml}" escapeXml="false"/>
                        </div>
                    </details>
                </c:forEach>
            </div>
        </section>
    </c:if>

    <c:if test="${not empty pageBanners}">
        <c:forEach var="banner" items="${pageBanners}">
            <c:if test="${banner.pagePosition == 'BOTTOM'}">
                <c:set var="isClientTarget"
                       value="${not empty banner.targetUrl and not fn:startsWith(banner.targetUrl, '/admin') and banner.targetUrl ne currentPagePath and banner.targetUrl ne currentPageAltPath}"/>
                <c:set var="displayTitle"
                       value="${fn:replace(fn:replace(fn:replace(banner.title, 'Banner Đầu - ', ''), 'Banner Giữa - ', ''), 'Banner Cuối - ', '')}"/>
                <c:set var="duplicateBanner"
                       value="${fn:toLowerCase(displayTitle) == fn:toLowerCase(contentPage.title)}"/>
                <c:if test="${not duplicateBanner}">
                    <section class="content-banner" aria-label="Nội dung hỗ trợ cuối trang">
                        <div class="content-banner__grid">
                            <div>
                                <p class="content-banner__eyebrow">Hỗ trợ thêm</p>
                                <h2 class="content-banner__title">${displayTitle}</h2>
                                <c:if test="${not empty contentPage.summary}">
                                    <p class="content-banner__copy">${contentPage.summary}</p>
                                </c:if>
                                <c:if test="${isClientTarget and not empty banner.buttonText}">
                                    <div class="content-banner__actions">
                                        <a class="btn btn-primary" href="${banner.targetUrl}">${banner.buttonText}</a>
                                    </div>
                                </c:if>
                            </div>
                            <div class="content-banner__media">
                                <c:choose>
                                    <c:when test="${isClientTarget}">
                                        <a href="${banner.targetUrl}" class="content-banner__media-link">
                                            <img src="${banner.imageUrl}" alt="${displayTitle}" class="content-banner__image"/>
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${banner.imageUrl}" alt="${displayTitle}" class="content-banner__image"/>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </section>
                </c:if>
            </c:if>
        </c:forEach>
    </c:if>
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
<script src="/client/js/main.js"></script>
</body>
</html>
