<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8">
    <title>${product.name} - Web bán xe máy</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta name="description" content="Chi tiết sản phẩm ${product.name} tại Web bán xe máy.">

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

<main class="container page-shell product-detail-shell">
    <c:set var="salePrice" value="${product.price - (product.discount * product.price / 100)}"/>
    <c:set var="savingAmount" value="${product.price - salePrice}"/>
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="/products">Sản phẩm</a></li>
            <li class="breadcrumb-item active" aria-current="page">${product.name}</li>
        </ol>
    </nav>

    <div class="row g-4">
        <section class="col-lg-7" aria-label="Hình ảnh sản phẩm">
            <div class="detail-gallery">
                <div id="carouselId" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-inner" role="listbox">
                        <c:forEach var="image" items="${product.images}" varStatus="status">
                            <div class="carousel-item ${status.first ? 'active' : ''}">
                                <div class="detail-image-frame">
                                    <img src="/images/products/${image.url}" alt="${product.name} - ảnh ${status.index + 1}">
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    <button class="carousel-control-prev" type="button" data-bs-target="#carouselId" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">Ảnh trước</span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#carouselId" data-bs-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">Ảnh sau</span>
                    </button>
                </div>
            </div>
        </section>

        <aside class="col-lg-5">
            <section class="product-detail-panel">
                <p class="section-kicker">${product.category.name}</p>
                <h1 class="detail-title">${product.name}</h1>

                <div class="detail-rating" aria-label="Đánh giá trung bình">
                    <c:set var="fullStars" value="${rate div 1}"/>
                    <c:set var="halfStar" value="${rate % 1 > 0 ? 1 : 0}"/>
                    <c:forEach var="i" begin="1" end="${fullStars}">
                        <i class="fa fa-star text-secondary" aria-hidden="true"></i>
                    </c:forEach>
                    <c:if test="${halfStar == 1}">
                        <i class="fa fa-star-half-alt text-secondary" aria-hidden="true"></i>
                    </c:if>
                    <span><fmt:formatNumber type="number" maxFractionDigits="1" value="${rate}"/>/5</span>
                </div>

                <div class="detail-price product-price">
                    <c:if test="${product.discount > 0}">
                        <span class="original-price"><fmt:formatNumber type="number" value="${product.price}"/> đ</span>
                    </c:if>
                    <span class="discounted-price">
                        <fmt:formatNumber type="number" value="${salePrice}"/> đ
                    </span>
                </div>

                <div class="stock-line ${product.quantity > 0 ? 'is-available' : 'is-empty'}">
                    <i class="fa fa-box" aria-hidden="true"></i>
                    <span>Còn ${product.quantity} sản phẩm</span>
                </div>

                <div class="detail-benefits">
                    <div>
                        <strong>Tư vấn chọn xe máy</strong>
                        <span>Phù hợp nhu cầu di chuyển và ngân sách.</span>
                    </div>
                    <div>
                        <strong>Hỗ trợ thủ tục</strong>
                        <span>Tư vấn trả góp, bảo hành và lịch nhận hàng.</span>
                    </div>
                </div>

                <div class="row client-sb2-mini-grid">
                    <div class="col-sm-6">
                        <div class="card border-left-primary shadow-sm h-100 py-2 client-sb2-compact-card">
                            <div class="card-body">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">Danh mục</div>
                                <div class="font-weight-bold text-gray-800">${product.category.name}</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="card border-left-success shadow-sm h-100 py-2 client-sb2-compact-card">
                            <div class="card-body">
                                <div class="text-xs font-weight-bold text-success text-uppercase mb-1">Tồn kho</div>
                                <div class="font-weight-bold text-gray-800">${product.quantity} sản phẩm</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="card border-left-info shadow-sm h-100 py-2 client-sb2-compact-card">
                            <div class="card-body">
                                <div class="text-xs font-weight-bold text-info text-uppercase mb-1">Điểm đánh giá</div>
                                <div class="font-weight-bold text-gray-800"><fmt:formatNumber type="number" maxFractionDigits="1" value="${rate}"/> / 5</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="card border-left-warning shadow-sm h-100 py-2 client-sb2-compact-card">
                            <div class="card-body">
                                <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">Tiết kiệm</div>
                                <div class="font-weight-bold text-gray-800">
                                    <c:choose>
                                        <c:when test="${product.discount > 0}">
                                            <fmt:formatNumber type="number" value="${savingAmount}"/> đ
                                        </c:when>
                                        <c:otherwise>Không giảm giá</c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="detail-buybox">
                    <label class="form-label" for="quantityProduct">Số lượng</label>
                    <div class="input-group quantity detail-quantity">
                        <button class="btn btn-minus" type="button" aria-label="Giảm số lượng">
                            <i class="fa fa-minus" aria-hidden="true"></i>
                        </button>
                        <input type="number" class="form-control text-center" value="1" min="1" max="${product.quantity}"
                               data-cart-detail-index="0" id="quantityProduct">
                        <button class="btn btn-plus" type="button" aria-label="Tăng số lượng">
                            <i class="fa fa-plus" aria-hidden="true"></i>
                        </button>
                    </div>
                </div>

                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <input class="form-control d-none" type="text" value="${product.productId}" name="id"/>
                <input class="form-control d-none" type="text" name="quantity" id="cartDetails0.quantity" value="1"/>

                <button data-product-id="${product.productId}"
                        class="btn btn-primary btnAddToCartDetail detail-cta"
                        <c:if test="${product.quantity <= 0}">disabled</c:if>>
                    <i class="fa fa-shopping-bag" aria-hidden="true"></i>
                    ${product.quantity > 0 ? 'Thêm vào giỏ hàng' : 'Tạm hết hàng'}
                </button>

                <div class="client-sb2-toolbar detail-toolbar">
                    <a class="btn btn-outline-primary btn-icon-split" href="/products?category=${product.category.name}">
                        <span class="icon"><i class="fas fa-th-large" aria-hidden="true"></i></span>
                        <span class="text">Xem cùng danh mục</span>
                    </a>
                    <a class="btn btn-outline-primary btn-icon-split" href="/contact">
                        <span class="icon"><i class="fas fa-comments" aria-hidden="true"></i></span>
                        <span class="text">Liên hệ trước khi mua</span>
                    </a>
                </div>
            </section>
        </aside>
    </div>

    <div class="row g-4 mt-4">
        <section class="col-lg-8">
            <div class="row mb-4">
                <div class="col-md-6 mb-4 mb-md-0">
                    <div class="card border-left-warning shadow h-100 py-2 client-sb2-stat-card">
                        <div class="card-body">
                            <div class="d-flex align-items-start justify-content-between gap-3">
                                <div>
                                    <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">Đánh giá trung bình</div>
                                    <div class="h5 mb-1 font-weight-bold text-gray-800"><fmt:formatNumber type="number" maxFractionDigits="1" value="${rate}"/> / 5</div>
                                    <p class="mb-0 small text-gray-600">Điểm tổng hợp từ các phản hồi đã hoàn tất đơn hàng.</p>
                                </div>
                                <div class="client-sb2-icon bg-warning-soft text-warning">
                                    <i class="fas fa-star" aria-hidden="true"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card border-left-info shadow h-100 py-2 client-sb2-stat-card">
                        <div class="card-body">
                            <div class="d-flex align-items-start justify-content-between gap-3">
                                <div>
                                    <div class="text-xs font-weight-bold text-info text-uppercase mb-1">Cam kết giao hàng</div>
                                    <div class="h5 mb-1 font-weight-bold text-gray-800">Theo lịch hẹn</div>
                                    <p class="mb-0 small text-gray-600">Xác nhận tình trạng sản phẩm, thời gian bàn giao và hỗ trợ sau mua rõ ràng.</p>
                                </div>
                                <div class="client-sb2-icon bg-info-soft text-info">
                                    <i class="fas fa-truck-loading" aria-hidden="true"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="info-panel product-description">
                <h2>Thông tin sản phẩm</h2>
                <p>${product.description}</p>
            </div>

            <div class="review-panel mt-4">
                <div class="section-heading mb-4">
                    <div>
                        <p class="section-kicker">Trải nghiệm sau mua</p>
                        <h2 class="section-title">Đánh giá khách hàng</h2>
                    </div>
                </div>

                <c:if test="${empty feedbacks}">
                    <div class="empty-inline">
                        Chưa có đánh giá. Đơn hàng hoàn tất sẽ có thể gửi đánh giá tại trang lịch sử mua hàng.
                    </div>
                </c:if>

                <c:forEach var="feedback" items="${feedbacks}">
                    <article class="review-item">
                        <img src="/images/avatar.webp" alt="Ảnh đại diện ${feedback.createBy}" loading="lazy">
                        <div>
                            <div class="review-meta">
                                <strong>${feedback.createBy}</strong>
                                <span><fmt:formatDate value="${feedback.getCreateDate()}" pattern="dd/MM/yyyy"/></span>
                            </div>
                            <div class="review-stars" aria-label="${feedback.rate} sao">
                                <c:forEach var="i" begin="1" end="${feedback.rate}">
                                    <i class="fa fa-star text-secondary" aria-hidden="true"></i>
                                </c:forEach>
                            </div>
                            <p>${feedback.content}</p>
                        </div>
                    </article>
                </c:forEach>

                <c:if test="${totalPages > 0}">
                    <nav class="mt-4" aria-label="Phân trang đánh giá">
                        <ul class="pagination d-flex justify-content-center">
                            <li class="page-item">
                                <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                   href="/product/${product.productId}?pageNum=${currentPage - 1}" aria-label="Trang đánh giá trước">
                                    <span aria-hidden="true">&laquo;</span>
                                </a>
                            </li>
                            <c:forEach begin="0" end="${totalPages - 1}" varStatus="loop">
                                <li class="page-item ${(loop.index + 1) eq currentPage ? 'active' : ''}">
                                    <a class="page-link" href="/product/${product.productId}?pageNum=${loop.index + 1}">
                                        ${loop.index + 1}
                                    </a>
                                </li>
                            </c:forEach>
                            <li class="page-item">
                                <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                   href="/product/${product.productId}?pageNum=${currentPage + 1}" aria-label="Trang đánh giá sau">
                                    <span aria-hidden="true">&raquo;</span>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </c:if>
            </div>
        </section>

        <aside class="col-lg-4">
            <div class="category-panel">
                <h2>Danh mục sản phẩm và danh mục</h2>
                <ul class="category-list">
                    <c:forEach var="category" items="${categories}">
                        <li>
                            <a href="/products?category=${category.name}">
                                <span>${category.name}</span>
                                <span>${category.products.size()}</span>
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </div>

            <div class="card shadow mt-4 client-sb2-action-card">
                <div class="card-body">
                    <div class="text-xs font-weight-bold text-primary text-uppercase mb-2">Hỗ trợ thêm</div>
                    <h3 class="client-sb2-card-title">Cần liên hệ về sản phẩm hoặc trả góp?</h3>
                    <p class="mb-3 text-gray-600">Hotline và email hỗ trợ kiểm tra sản phẩm, tư vấn trả góp và lịch nhận hàng trước khi chốt đơn.</p>
                    <div class="client-sb2-toolbar compact">
                        <a class="btn btn-primary btn-icon-split" href="/contact">
                            <span class="icon text-white-50"><i class="fas fa-credit-card" aria-hidden="true"></i></span>
                            <span class="text">Mở trang liên hệ</span>
                        </a>
                        <a class="btn btn-outline-primary btn-icon-split" href="/products">
                            <span class="icon"><i class="fas fa-arrow-left" aria-hidden="true"></i></span>
                            <span class="text">Quay lại danh sách</span>
                        </a>
                    </div>
                </div>
            </div>
        </aside>
    </div>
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
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
<script src="/client/js/main.js"></script>
</body>

</html>
