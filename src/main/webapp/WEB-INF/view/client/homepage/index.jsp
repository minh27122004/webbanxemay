<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Danh sách xe máy tại Web bán xe máy với bộ lọc theo danh mục, mức giá và sắp xếp.">
    <title>Sản phẩm - Web bán xe máy</title>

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

<main class="page-shell product-listing-page">

    <section class="container product-list-section" id="product-list">
        <c:set var="hasActiveFilter"
               value="${(not empty searchName) or (not empty selectedCategory and selectedCategory != ' ') or (not empty selectedPrice and selectedPrice != ' ') or (not empty selectedSortBy and selectedSortBy != ' ') or (not empty selectedStock and selectedStock != ' ')}"/>

        <c:url var="needCityUrl" value="/products">
            <c:param name="name" value=""/>
            <c:param name="sortBy" value=" "/>
            <c:param name="price" value=" "/>
            <c:param name="stock" value=" "/>
            <c:param name="category" value="Xe tay ga đô thị"/>
        </c:url>
        <c:url var="needSavingUrl" value="/products">
            <c:param name="name" value=""/>
            <c:param name="sortBy" value="asc"/>
            <c:param name="price" value="30-50-trieu"/>
            <c:param name="stock" value="in-stock"/>
            <c:param name="category" value="Xe thể thao"/>
        </c:url>
        <c:url var="needSportUrl" value="/products">
            <c:param name="name" value=""/>
            <c:param name="sortBy" value=" "/>
            <c:param name="price" value=" "/>
            <c:param name="stock" value="in-stock"/>
            <c:param name="category" value="Xe côn tay"/>
        </c:url>

        <nav class="listing-breadcrumb" aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
                <li class="breadcrumb-item active" aria-current="page">Sản phẩm</li>
            </ol>
        </nav>

        <header class="listing-hero">
            <div class="listing-title-group">
                <p class="section-kicker">Cửa hàng xe máy</p>
                <h1 class="section-title">Xe đang mở bán</h1>
                <p class="section-copy">
                    Lọc nhanh theo nhu cầu di chuyển, ngân sách và tình trạng còn hàng để chọn đúng mẫu xe dễ hơn.
                </p>
            </div>

            <div class="listing-header-actions" aria-label="Tổng quan và thao tác nhanh">
                <div class="listing-count-card">
                    <strong>${totalProducts}</strong>
                    <span>mẫu xe phù hợp</span>
                </div>

                <form class="listing-sort-form" method="get" action="/products">
                    <input type="hidden" name="name" value="${searchName}">
                    <input type="hidden" name="category" value="${selectedCategory}">
                    <input type="hidden" name="price" value="${selectedPrice}">
                    <input type="hidden" name="stock" value="${selectedStock}">
                    <label for="topSort">Sắp xếp</label>
                    <select id="topSort" class="form-select" name="sortBy" onchange="this.form.submit()">
                        <option value=" " <c:if test="${empty selectedSortBy or selectedSortBy == ' '}">selected</c:if>>Mới nhất</option>
                        <option value="asc" <c:if test="${selectedSortBy == 'asc'}">selected</c:if>>Giá tăng dần</option>
                        <option value="desc" <c:if test="${selectedSortBy == 'desc'}">selected</c:if>>Giá giảm dần</option>
                    </select>
                </form>

                <a class="btn btn-primary listing-help-btn" href="/contact">
                    <i class="fas fa-headset" aria-hidden="true"></i>
                    Nhận tư vấn
                </a>
            </div>
        </header>

        <div class="active-filter-row ${hasActiveFilter ? 'has-filters' : ''}" aria-label="Bộ lọc đang áp dụng">
            <c:choose>
                <c:when test="${hasActiveFilter}">
                    <span class="active-filter-label">Đang áp dụng</span>
                    <c:if test="${not empty searchName}">
                        <span class="active-filter-chip">"${searchName}"</span>
                    </c:if>
                    <c:if test="${not empty selectedCategory and selectedCategory != ' '}">
                        <span class="active-filter-chip">${selectedCategory}</span>
                    </c:if>
                    <c:if test="${not empty selectedPrice and selectedPrice != ' '}">
                        <span class="active-filter-chip">
                            <c:choose>
                                <c:when test="${selectedPrice == 'duoi-30-trieu'}">Dưới 30 triệu</c:when>
                                <c:when test="${selectedPrice == '30-50-trieu'}">30 - 50 triệu</c:when>
                                <c:when test="${selectedPrice == '50-80-trieu'}">50 - 80 triệu</c:when>
                                <c:when test="${selectedPrice == 'tren-80-trieu'}">Trên 80 triệu</c:when>
                            </c:choose>
                        </span>
                    </c:if>
                    <c:if test="${not empty selectedStock and selectedStock != ' '}">
                        <span class="active-filter-chip">
                            <c:choose>
                                <c:when test="${selectedStock == 'in-stock'}">Còn hàng</c:when>
                                <c:when test="${selectedStock == 'out-of-stock'}">Tạm hết hàng</c:when>
                            </c:choose>
                        </span>
                    </c:if>
                    <c:if test="${not empty selectedSortBy and selectedSortBy != ' '}">
                        <span class="active-filter-chip">
                            <c:choose>
                                <c:when test="${selectedSortBy == 'asc'}">Giá tăng dần</c:when>
                                <c:when test="${selectedSortBy == 'desc'}">Giá giảm dần</c:when>
                            </c:choose>
                        </span>
                    </c:if>
                    <a class="active-filter-clear" href="/products?clearFilters=true#product-list">Xóa tất cả bộ lọc</a>
                </c:when>
                <c:otherwise>
                    <span class="active-filter-label">Chưa áp dụng bộ lọc</span>
                    <span class="active-filter-note">Chọn nhu cầu hoặc mở bộ lọc để thu hẹp danh sách.</span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="need-chip-strip" aria-label="Chọn theo nhu cầu">
            <a class="need-chip" href="${needCityUrl}#product-list">
                <i class="fas fa-motorcycle" aria-hidden="true"></i>
                <span>Xe tay ga đô thị</span>
            </a>
            <a class="need-chip" href="${needSavingUrl}#product-list">
                <i class="fas fa-tags" aria-hidden="true"></i>
                <span>Xe thể thao giá tốt</span>
            </a>
            <a class="need-chip" href="${needSportUrl}#product-list">
                <i class="fas fa-motorcycle" aria-hidden="true"></i>
                <span>Xe côn tay hiệu năng</span>
            </a>
        </div>

        <section class="listing-conversion-bar" aria-label="Hỗ trợ mua xe máy">
            <div>
                <span>Hỗ trợ chọn xe máy trong 3 bước</span>
                <strong>Chọn mẫu xe, xem ưu đãi trả góp, đặt lịch tư vấn trực tiếp.</strong>
            </div>
            <div class="listing-conversion-actions">
                <a class="btn btn-primary" href="tel:0900000000">Gọi tư vấn</a>
                <a class="btn btn-outline-primary" href="/p/huong-dan-tra-gop">Tính trả góp</a>
                <a class="btn btn-outline-primary" href="/contact">Đặt lịch tư vấn</a>
            </div>
        </section>

        <div class="product-list-layout">
            <aside class="product-list-sidebar" aria-label="Bộ lọc sản phẩm">
                <form id="searchFilterForm" class="filter-panel filter-form" method="get" action="/products">
                    <div class="filter-panel-head">
                        <div>
                            <p class="filter-eyebrow">Bộ lọc mua hàng</p>
                            <h2>Tìm đúng mẫu xe</h2>
                        </div>
                        <a class="filter-reset-link" href="/products?clearFilters=true#product-list">Xóa bộ lọc</a>
                    </div>

                    <details class="filter-accordion" open>
                        <summary>Tìm kiếm tên mẫu xe</summary>
                        <div class="filter-accordion-body">
                            <label for="productSearch" class="form-label">Tên mẫu xe</label>
                            <div class="filter-search-control">
                                <i class="fas fa-search" aria-hidden="true"></i>
                                <input id="productSearch" class="form-control" type="search" name="name"
                                       placeholder="Xe thể thao, Honda, phụ kiện..." value="${searchName}">
                            </div>
                        </div>
                    </details>

                    <details class="filter-accordion" open>
                        <summary>Danh mục</summary>
                        <div class="filter-accordion-body">
                            <div class="filter-choice-group filter-choice-stack">
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="category" id="categoryAll" value=" "
                                           <c:if test="${empty selectedCategory or selectedCategory == ' '}">checked</c:if>>
                                    <label class="form-check-label" for="categoryAll">Tất cả dòng xe</label>
                                </div>
                                <c:forEach var="category" items="${categories}" varStatus="status">
                                    <div class="form-check filter-choice">
                                        <input class="form-check-input" type="radio" name="category" id="category${status.index}" value="${category.name}"
                                               <c:if test="${category.name == selectedCategory}">checked</c:if>>
                                        <label class="form-check-label" for="category${status.index}">${category.name}</label>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                    </details>

                    <details class="filter-accordion" open>
                        <summary>Khoảng giá</summary>
                        <div class="filter-accordion-body">
                            <div class="filter-choice-group">
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="price" id="priceRangeDefault" value=" "
                                           <c:if test="${empty selectedPrice or selectedPrice == ' '}">checked</c:if>>
                                    <label class="form-check-label" for="priceRangeDefault">Tất cả</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="price" id="priceRange1" value="duoi-30-trieu"
                                           <c:if test="${selectedPrice == 'duoi-30-trieu'}">checked</c:if>>
                                    <label class="form-check-label" for="priceRange1">Dưới 30 triệu</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="price" id="priceRange2" value="30-50-trieu"
                                           <c:if test="${selectedPrice == '30-50-trieu'}">checked</c:if>>
                                    <label class="form-check-label" for="priceRange2">30 - 50 triệu</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="price" id="priceRange3" value="50-80-trieu"
                                           <c:if test="${selectedPrice == '50-80-trieu'}">checked</c:if>>
                                    <label class="form-check-label" for="priceRange3">50 - 80 triệu</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="price" id="priceRange4" value="tren-80-trieu"
                                           <c:if test="${selectedPrice == 'tren-80-trieu'}">checked</c:if>>
                                    <label class="form-check-label" for="priceRange4">Trên 80 triệu</label>
                                </div>
                            </div>
                        </div>
                    </details>

                    <details class="filter-accordion">
                        <summary>Sắp xếp</summary>
                        <div class="filter-accordion-body">
                            <div class="filter-choice-group">
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="sortBy" id="sortDefault" value=" "
                                           <c:if test="${empty selectedSortBy or selectedSortBy == ' '}">checked</c:if>>
                                    <label class="form-check-label" for="sortDefault">Mới nhất</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="sortBy" id="sortAsc" value="asc"
                                           <c:if test="${selectedSortBy == 'asc'}">checked</c:if>>
                                    <label class="form-check-label" for="sortAsc">Giá tăng dần</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="sortBy" id="sortDesc" value="desc"
                                           <c:if test="${selectedSortBy == 'desc'}">checked</c:if>>
                                    <label class="form-check-label" for="sortDesc">Giá giảm dần</label>
                                </div>
                            </div>
                        </div>
                    </details>

                    <details class="filter-accordion">
                        <summary>Tình trạng</summary>
                        <div class="filter-accordion-body">
                            <div class="filter-choice-group">
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="stock" id="stockAll" value=" "
                                           <c:if test="${empty selectedStock or selectedStock == ' '}">checked</c:if>>
                                    <label class="form-check-label" for="stockAll">Tất cả</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="stock" id="stockAvailable" value="in-stock"
                                           <c:if test="${selectedStock == 'in-stock'}">checked</c:if>>
                                    <label class="form-check-label" for="stockAvailable">Còn hàng</label>
                                </div>
                                <div class="form-check filter-choice">
                                    <input class="form-check-input" type="radio" name="stock" id="stockEmpty" value="out-of-stock"
                                           <c:if test="${selectedStock == 'out-of-stock'}">checked</c:if>>
                                    <label class="form-check-label" for="stockEmpty">Tạm hết hàng</label>
                                </div>
                            </div>
                        </div>
                    </details>

                    <div class="filter-actions">
                        <button type="submit" class="btn btn-primary w-100">Lọc xe</button>
                    </div>
                </form>

                <aside class="filter-assist" aria-label="Checklist trước khi chốt">
                    <span class="filter-assist-kicker">Checklist mua xe máy</span>
                    <h3>Ưu tiên đúng nhu cầu trước khi chốt màu.</h3>
                    <div class="filter-assist-points">
                        <div class="filter-assist-item">
                            <i class="fas fa-motorcycle" aria-hidden="true"></i>
                            <div>
                                <strong>Nhu cầu</strong>
                                <span>Đi làm, đi học, đi phố hay đi xa để chọn mẫu xe phù hợp.</span>
                            </div>
                        </div>
                        <div class="filter-assist-item">
                            <i class="fas fa-wallet" aria-hidden="true"></i>
                            <div>
                                <strong>Ngân sách</strong>
                                <span>So giá sau ưu đãi và khoản trả góp dự kiến.</span>
                            </div>
                        </div>
                        <div class="filter-assist-item">
                            <i class="fas fa-box-open" aria-hidden="true"></i>
                            <div>
                                <strong>Tồn kho</strong>
                                <span>Ưu tiên sản phẩm sẵn hàng nếu cần nhận hàng sớm.</span>
                            </div>
                        </div>
                    </div>
                    <a class="btn btn-outline-primary w-100" href="/contact">Liên hệ tư vấn</a>
                </aside>
            </aside>

            <div class="product-list-main">
                <div class="product-results-bar" aria-live="polite">
                    <div>
                        <span>Đang hiển thị</span>
                        <strong>${products.size()}</strong>
                        <span>mẫu xe trên trang</span>
                    </div>
                    <span class="results-hint">
                        <i class="fas fa-tags" aria-hidden="true"></i>
                        Giá đã trừ ưu đãi để so sánh nhanh.
                    </span>
                </div>

                <div class="row product-grid">
                    <c:if test="${totalPages == 0}">
                        <div class="col-12">
                            <div class="empty-state">
                                <h2>Chưa tìm thấy mẫu xe phù hợp</h2>
                                <p>Hãy thử đổi danh mục, nới khoảng giá hoặc tìm bằng tên xe ngắn hơn.</p>
                                <a class="btn btn-primary" href="/products?clearFilters=true#product-list">Xem tất cả xe</a>
                            </div>
                        </div>
                    </c:if>

                    <c:forEach var="product" items="${products}">
                        <c:set var="salePrice" value="${product.price - (product.discount * product.price / 100)}"/>
                        <c:set var="savingAmount" value="${product.price - salePrice}"/>
                        <c:set var="categoryNameLower" value="${not empty product.category ? fn:toLowerCase(product.category.name) : ''}"/>
                        <c:set var="featureTag" value="Sẵn sàng tư vấn"/>
                        <c:choose>
                            <c:when test="${fn:contains(categoryNameLower, 'tay ga') or fn:contains(categoryNameLower, 'đô thị')}">
                                <c:set var="featureTag" value="Đô thị"/>
                            </c:when>
                            <c:when test="${fn:contains(categoryNameLower, 'xe thể thao')}">
                                <c:set var="featureTag" value="Xe thể thao"/>
                            </c:when>
                            <c:when test="${fn:contains(categoryNameLower, 'mô tô') or fn:contains(categoryNameLower, 'mo to')}">
                                <c:set var="featureTag" value="Mô tô / touring"/>
                            </c:when>
                            <c:when test="${fn:contains(categoryNameLower, 'xe dien') or fn:contains(categoryNameLower, 'xe điện')}">
                                <c:set var="featureTag" value="Xe điện"/>
                            </c:when>
                            <c:when test="${fn:contains(categoryNameLower, 'phụ kiện') or fn:contains(categoryNameLower, 'linh kien')}">
                                <c:set var="featureTag" value="Phụ kiện"/>
                            </c:when>
                            <c:when test="${fn:contains(categoryNameLower, 'phụ kiện') or fn:contains(categoryNameLower, 'man hinh') or fn:contains(categoryNameLower, 'phụ kiện') or fn:contains(categoryNameLower, 'phu kien')}">
                                <c:set var="featureTag" value="Phụ kiện"/>
                            </c:when>
                            <c:when test="${product.discount >= 5}">
                                <c:set var="featureTag" value="Ưu đãi tốt"/>
                            </c:when>
                        </c:choose>

                        <div class="col-sm-6 col-xl-4">
                            <article class="product-card position-relative">
                                <div class="product-card-tools" aria-label="So sánh và lưu sản phẩm">
                                    <label class="product-compare-control">
                                        <input type="checkbox" name="compareProduct" value="${product.productId}">
                                        <span>So sánh</span>
                                    </label>
                                    <button class="product-favorite-btn" type="button" aria-label="Lưu ${product.name}">
                                        <i class="far fa-heart" aria-hidden="true"></i>
                                    </button>
                                </div>

                                <a class="product-media" href="/product/${product.productId}" aria-label="Xem ${product.name}">
                                    <c:choose>
                                        <c:when test="${not empty product.images}">
                                            <img src="/images/products/${product.images[0].url}" alt="${product.name}" loading="lazy">
                                        </c:when>
                                        <c:otherwise>
                                            <span class="product-image-placeholder">Chưa có ảnh</span>
                                        </c:otherwise>
                                    </c:choose>
                                </a>
                                <c:if test="${product.discount > 0}">
                                    <div class="product-badge position-absolute" aria-label="Mức giảm giá">
                                        -<fmt:formatNumber type="number" value="${product.discount}"/>%
                                    </div>
                                </c:if>
                                <div class="product-card-body">
                                    <div class="product-card-meta">
                                        <c:if test="${not empty product.category}">
                                            <span class="product-card-category">${product.category.name}</span>
                                        </c:if>
                                        <c:choose>
                                            <c:when test="${product.quantity > 0}">
                                                <span class="stock-pill is-available">Còn ${product.quantity}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="stock-pill is-empty">Hết hàng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <h3 class="product-card-title">
                                        <a href="/product/${product.productId}">${product.name}</a>
                                    </h3>
                                    <div class="product-feature-line" aria-label="Điểm nổi bật">
                                        <span class="product-feature-tag">${featureTag}</span>
                                        <span>Trả góp từ <fmt:formatNumber type="number" maxFractionDigits="0" value="${salePrice / 12}"/> đ/tháng</span>
                                    </div>
                                    <div class="product-price" aria-label="Giá bán">
                                        <span class="price-label">Giá bán</span>
                                        <c:if test="${product.discount > 0}">
                                            <span class="original-price">
                                                <fmt:formatNumber type="number" value="${product.price}"/> đ
                                            </span>
                                        </c:if>
                                        <span class="discounted-price">
                                            <fmt:formatNumber type="number" value="${salePrice}"/> đ
                                        </span>
                                        <c:if test="${product.discount > 0}">
                                            <span class="saving-line">
                                                Tiết kiệm <fmt:formatNumber type="number" value="${savingAmount}"/> đ
                                            </span>
                                        </c:if>
                                    </div>
                                    <div class="product-card-highlights" aria-label="Thông tin nhanh">
                                        <span><i class="fas fa-shield-alt" aria-hidden="true"></i> Bảo hành chính hãng</span>
                                        <span><i class="fas fa-credit-card" aria-hidden="true"></i> Hỗ trợ trả góp</span>
                                    </div>
                                </div>
                                <div class="product-card-actions">
                                    <a href="/product/${product.productId}" class="btn btn-primary product-card-primary-btn" aria-label="Xem chi tiết ${product.name}">
                                        <span class="product-card-btn-label">Xem chi tiết</span>
                                        <i class="fas fa-arrow-right" aria-hidden="true"></i>
                                    </a>
                                    <c:choose>
                                        <c:when test="${product.quantity > 0}">
                                            <form action="/add-product-to-cart/${product.productId}" method="post">
                                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                <button class="btn btn-outline-primary btnAddToCartDefault product-card-secondary-btn"
                                                        data-product-id="${product.productId}" type="submit">
                                                    <i class="fa fa-shopping-bag" aria-hidden="true"></i>
                                                    <span class="product-card-btn-label">Thêm giỏ</span>
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="/contact" class="btn btn-outline-primary product-card-secondary-btn">
                                                <span class="product-card-btn-label">Nhận tư vấn</span>
                                            </a>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </article>
                        </div>
                    </c:forEach>
                </div>

                <c:if test="${totalPages > 0}">
                    <nav class="d-flex justify-content-center mt-5" aria-label="Phân trang sản phẩm">
                        <ul class="pagination">
                            <li class="page-item">
                                <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                   href="/products?pageNum=${currentPage - 1}#product-list" aria-label="Trang trước">
                                    <span aria-hidden="true">&laquo;</span>
                                </a>
                            </li>
                            <c:forEach var="i" begin="1" end="${totalPages}">
                                <li class="page-item ${i eq currentPage ? 'active' : ''}">
                                    <a class="page-link" href="/products?pageNum=${i}#product-list">${i}</a>
                                </li>
                            </c:forEach>
                            <li class="page-item">
                                <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                   href="/products?pageNum=${currentPage + 1}#product-list" aria-label="Trang sau">
                                    <span aria-hidden="true">&raquo;</span>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </c:if>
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
