<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="${contentPage.seoDescription}">
    <title>${contentPage.seoTitle} - Web bán xe máy</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700&family=Raleway:wght@700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="/client/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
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

<main>
    <section class="breadcrumb-section">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
                    <li class="breadcrumb-item active" aria-current="page">${contentPage.title}</li>
                </ol>
            </nav>
        </div>
    </section>

    <section class="container content-page-section">
        <article class="content-article">
            <header class="content-header">
                <span class="content-type-badge">${contentPage.pageType}</span>
                <h1 class="content-title">${contentPage.title}</h1>
                <c:if test="${not empty contentPage.summary}">
                    <p class="content-summary">${contentPage.summary}</p>
                </c:if>
                <div class="content-meta">
                    <span class="meta-date">
                        <i class="fas fa-calendar-alt"></i>
                        <fmt:formatDate value="${contentPage.publishedAt}" pattern="dd/MM/yyyy"/>
                    </span>
                </div>
            </header>

            <div class="content-body">
                <c:out value="${contentPage.contentHtml}" escapeXml="false"/>
            </div>

            <c:if test="${not empty faqs}">
                <section class="faq-section">
                    <h2>Câu hỏi thường gặp</h2>
                    <div class="faq-list">
                        <c:forEach var="faq" items="${faqs}">
                            <details class="faq-item">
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
        </article>

        <aside class="content-sidebar">
            <div class="sidebar-widget">
                <h3>Liên hệ hỗ trợ</h3>
                <p>Có câu hỏi? Liên hệ ngay cửa hàng để được tư vấn nhanh chóng.</p>
                <div class="sidebar-actions">
                    <a href="tel:0900000000" class="btn btn-primary btn-block mb-2">
                        <i class="fas fa-phone"></i> Gọi ngay
                    </a>
                    <a href="/contact" class="btn btn-outline-primary btn-block">
                        <i class="fas fa-envelope"></i> Gửi tin nhắn
                    </a>
                </div>
            </div>

            <div class="sidebar-widget">
                <h3>Thông tin khác</h3>
                <ul class="sidebar-links">
                    <li><a href="/p/chinh-sach-bao-hanh">Chính sách bảo hành</a></li>
                    <li><a href="/p/huong-dan-tra-gop">Hướng dẫn trả góp</a></li>
                    <li><a href="/contact">Thủ tục nhận hàng</a></li>
                    <li><a href="/p/bao-duong-dinh-ky">Bảo dưỡng định kỳ</a></li>
                    <li><a href="/p/cau-hoi-thuong-gap">Câu hỏi thường gặp</a></li>
                </ul>
            </div>
        </aside>
    </section>
</main>

<jsp:include page="../layout/footer.jsp"/>

<a href="#" class="btn btn-primary back-to-top" aria-label="Lên đầu trang"><i class="bi bi-arrow-up"></i></a>

<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="/client/lib/easing/easing.min.js"></script>
<script src="/client/lib/waypoints/waypoints.min.js"></script>
<script src="/client/lib/lightbox/js/lightbox.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
<script src="/client/js/main.js"></script>
<style>
    .breadcrumb-section {
        background: #f8f9fa;
        padding: 20px 0;
        border-bottom: 1px solid #dee2e6;
    }

    .content-page-section {
        display: grid;
        grid-template-columns: 1fr 300px;
        gap: 40px;
        padding: 60px 0;
    }

    .content-header {
        margin-bottom: 40px;
    }

    .content-type-badge {
        display: inline-block;
        padding: 6px 12px;
        background: rgba(31, 111, 85, 0.1);
        color: #1f6f55;
        font-size: 12px;
        font-weight: bold;
        text-transform: uppercase;
        border-radius: 4px;
        margin-bottom: 16px;
    }

    .content-title {
        font-size: 36px;
        font-weight: 700;
        margin-bottom: 16px;
        color: #0c121c;
    }

    .content-summary {
        font-size: 18px;
        color: #6c757d;
        margin-bottom: 20px;
    }

    .content-meta {
        display: flex;
        gap: 20px;
        color: #6c757d;
        font-size: 14px;
    }

    .content-body {
        font-size: 16px;
        line-height: 1.8;
        color: #333;
        margin-bottom: 60px;
    }

    .content-body p {
        margin-bottom: 16px;
    }

    .content-body h2 {
        font-size: 24px;
        margin: 40px 0 20px 0;
        color: #0c121c;
    }

    .content-body h3 {
        font-size: 20px;
        margin: 30px 0 15px 0;
        color: #0c121c;
    }

    .faq-section {
        margin-top: 60px;
        padding-top: 60px;
        border-top: 1px solid #dee2e6;
    }

    .faq-section h2 {
        font-size: 28px;
        margin-bottom: 30px;
    }

    .faq-list {
        display: flex;
        flex-direction: column;
        gap: 12px;
    }

    .faq-item {
        border: 1px solid #dee2e6;
        border-radius: 8px;
        padding: 0;
    }

    .faq-question {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 18px;
        cursor: pointer;
        font-weight: 600;
        color: #0c121c;
        user-select: none;
    }

    .faq-item[open] .faq-question {
        background: #f8f9fa;
    }

    .faq-answer {
        padding: 18px;
        border-top: 1px solid #dee2e6;
        color: #666;
        line-height: 1.7;
    }

    .sidebar-widget {
        background: #f8f9fa;
        padding: 24px;
        border-radius: 8px;
        margin-bottom: 24px;
    }

    .sidebar-widget h3 {
        font-size: 18px;
        margin-bottom: 12px;
        color: #0c121c;
    }

    .sidebar-widget p {
        font-size: 14px;
        color: #666;
        margin-bottom: 20px;
    }

    .sidebar-links {
        list-style: none;
        padding: 0;
    }

    .sidebar-links li {
        margin-bottom: 8px;
    }

    .sidebar-links a {
        color: #1f6f55;
        text-decoration: none;
        font-size: 14px;
        transition: color 0.3s;
    }

    .sidebar-links a:hover {
        color: #0c121c;
        text-decoration: underline;
    }

    @media (max-width: 768px) {
        .content-page-section {
            grid-template-columns: 1fr;
        }

        .content-title {
            font-size: 24px;
        }
    }
</style>
</body>
</html>
