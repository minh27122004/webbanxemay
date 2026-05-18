<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8">
    <title>Lịch sử mua hàng - Web bán xe máy</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta name="description" content="Theo dõi lịch sử đơn hàng và đánh giá trải nghiệm mua xe máy tại Web bán xe máy.">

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

<main class="container page-shell order-history-shell">
    <c:set var="waitingCount" value="${0}"/>
    <c:set var="completedCount" value="${0}"/>
    <c:set var="lifetimeSpend" value="${0}"/>
    <c:forEach var="orderSummary" items="${orders}">
        <c:set var="lifetimeSpend" value="${lifetimeSpend + orderSummary.total}"/>
        <c:if test="${orderSummary.status == 'WAITING'}">
            <c:set var="waitingCount" value="${waitingCount + 1}"/>
        </c:if>
        <c:if test="${orderSummary.status == 'COMPLETED'}">
            <c:set var="completedCount" value="${completedCount + 1}"/>
        </c:if>
    </c:forEach>

    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
            <li class="breadcrumb-item active" aria-current="page">Lịch sử mua hàng</li>
        </ol>
    </nav>

    <div class="section-heading">
        <div>
            <p class="section-kicker">Sau mua</p>
            <h1 class="section-title">Lịch sử mua hàng</h1>
            <p class="section-copy">Theo dõi trạng thái đơn, hủy đơn khi còn chờ xác nhận và đánh giá sản phẩm đã nhận.</p>
        </div>
        <a href="/products" class="btn btn-outline-primary">Mua thêm sản phẩm</a>
    </div>

    <c:if test="${not empty paymentError}">
        <div class="alert alert-danger" role="alert">${paymentError}</div>
    </c:if>

    <c:if test="${not empty orders}">
        <div class="row client-sb2-stats-row">
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">Tổng đơn hàng</div>
                        <div class="h5 mb-1 font-weight-bold text-gray-800">${fn:length(orders)}</div>
                        <p class="mb-0 small text-gray-600">Số đơn đã tạo trên tài khoản hiện tại.</p>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-warning shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">Chờ xác nhận</div>
                        <div class="h5 mb-1 font-weight-bold text-gray-800">${waitingCount}</div>
                        <p class="mb-0 small text-gray-600">Các đơn vẫn có thể hủy trước khi được duyệt.</p>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-success shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="text-xs font-weight-bold text-success text-uppercase mb-1">Hoàn tất</div>
                        <div class="h5 mb-1 font-weight-bold text-gray-800">${completedCount}</div>
                        <p class="mb-0 small text-gray-600">Các đơn đã giao xong và có thể gửi đánh giá.</p>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-info shadow h-100 py-2 client-sb2-stat-card">
                    <div class="card-body">
                        <div class="text-xs font-weight-bold text-info text-uppercase mb-1">Tổng chi tiêu</div>
                        <div class="h5 mb-1 font-weight-bold text-gray-800"><fmt:formatNumber type="number" value="${lifetimeSpend}"/> đ</div>
                        <p class="mb-0 small text-gray-600">Giá trị cộng dồn của tất cả đơn hàng đã tạo.</p>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <c:if test="${empty orders}">
        <div class="empty-state">
            <h2>Chưa có đơn hàng nào</h2>
            <p>Khi hoàn tất đặt hàng, đơn sẽ xuất hiện tại đây để theo dõi trạng thái.</p>
            <a class="btn btn-primary" href="/products">Xem sản phẩm</a>
        </div>
    </c:if>

    <div class="order-list">
        <c:forEach var="order" items="${orders}">
            <c:set var="orderStepRank" value="1"/>
            <c:set var="orderTimelineStopped" value="${order.status == 'CANCELLED' || order.status == 'REJECTED'}"/>
            <c:choose>
                <c:when test="${order.status == 'WAITING'}"><c:set var="orderStepRank" value="2"/></c:when>
                <c:when test="${order.status == 'CONFIRMED'}"><c:set var="orderStepRank" value="3"/></c:when>
                <c:when test="${order.status == 'PENDING'}"><c:set var="orderStepRank" value="4"/></c:when>
                <c:when test="${order.status == 'COMPLETED'}"><c:set var="orderStepRank" value="5"/></c:when>
            </c:choose>
            <article class="order-card">
                <header class="order-card-header">
                    <div>
                        <span class="order-code">Đơn #${order.billId}</span>
                        <h2>Đặt ngày ${order.createdDate}</h2>
                    </div>
                    <div class="order-status-area">
                        <span class="status-badge status-${order.status}">
                            <c:choose>
                                <c:when test="${order.status == 'PAYMENT_PENDING'}">Chờ thanh toán MoMo</c:when>
                                <c:when test="${order.status == 'PENDING'}">Đang giao</c:when>
                                <c:when test="${order.status == 'WAITING'}">Chờ xác nhận</c:when>
                                <c:when test="${order.status == 'CONFIRMED'}">Đã xác nhận</c:when>
                                <c:when test="${order.status == 'COMPLETED'}">Hoàn tất</c:when>
                                <c:when test="${order.status == 'CANCELLED'}">Đã hủy</c:when>
                                <c:when test="${order.status == 'REJECTED'}">Từ chối</c:when>
                                <c:otherwise>${order.status}</c:otherwise>
                            </c:choose>
                        </span>
                        <strong><fmt:formatNumber type="number" value="${order.total}"/> đ</strong>
                    </div>
                </header>

                <div class="order-timeline ${orderTimelineStopped ? 'is-stopped' : ''}" aria-label="Tiến trình đơn hàng">
                    <div class="order-timeline-line" aria-hidden="true">
                        <span class="order-timeline-fill order-timeline-fill-${orderStepRank}"></span>
                    </div>
                    <div class="order-timeline-step ${orderStepRank >= 1 ? 'is-active' : ''}">
                        <span class="order-timeline-dot">
                            <i class="fas fa-credit-card" aria-hidden="true"></i>
                        </span>
                        <strong>Thanh toán</strong>
                    </div>
                    <div class="order-timeline-step ${orderStepRank >= 2 ? 'is-active' : ''}">
                        <span class="order-timeline-dot">
                            <i class="fas fa-clipboard-check" aria-hidden="true"></i>
                        </span>
                        <strong>Chờ xác nhận</strong>
                    </div>
                    <div class="order-timeline-step ${orderStepRank >= 3 ? 'is-active' : ''}">
                        <span class="order-timeline-dot">
                            <i class="fas fa-check" aria-hidden="true"></i>
                        </span>
                        <strong>Đã xác nhận</strong>
                    </div>
                    <div class="order-timeline-step ${orderStepRank >= 4 ? 'is-active' : ''}">
                        <span class="order-timeline-dot">
                            <i class="fas fa-shipping-fast" aria-hidden="true"></i>
                        </span>
                        <strong>Đang giao</strong>
                    </div>
                    <div class="order-timeline-step ${orderStepRank >= 5 ? 'is-active' : ''}">
                        <span class="order-timeline-dot">
                            <i class="fas fa-check-circle" aria-hidden="true"></i>
                        </span>
                        <strong>Hoàn thành</strong>
                    </div>
                    <c:if test="${orderTimelineStopped}">
                        <p class="order-timeline-note">
                            <c:choose>
                                <c:when test="${order.status == 'REJECTED'}">Đơn hàng đã bị từ chối và không tiếp tục xử lý.</c:when>
                                <c:otherwise>Đơn hàng đã hủy và không tiếp tục xử lý.</c:otherwise>
                            </c:choose>
                        </p>
                    </c:if>
                </div>

                <div class="order-products">
                    <c:forEach var="orderDetail" items="${order.billDetails}">
                        <div class="order-product-row">
                            <img src="/images/products/${orderDetail.product.images[0].url}"
                                 class="order-product-img" alt="${orderDetail.product.name}" loading="lazy">
                            <div>
                                <a href="/product/${orderDetail.product.productId}">${orderDetail.product.name}</a>
                                <span>
                                    <fmt:formatNumber type="number" value="${orderDetail.price}"/> đ · Số lượng ${orderDetail.quantity}
                                </span>
                            </div>
                            <strong>
                                <fmt:formatNumber type="number" value="${orderDetail.price * orderDetail.quantity}"/> đ
                            </strong>
                            <c:if test="${order.status == 'COMPLETED' && orderDetail.feedback == false}">
                                <button class="btn btn-outline-primary btn-icon-split" type="button"
                                        data-bs-target="#feedback-modal" data-bs-toggle="modal"
                                        onclick="giveFeedback(${orderDetail.id})">
                                    <span class="icon"><i class="fas fa-star" aria-hidden="true"></i></span>
                                    <span class="text">Đánh giá</span>
                                </button>
                            </c:if>
                        </div>
                    </c:forEach>
                </div>

                <c:if test="${order.status == 'WAITING' || order.status == 'PAYMENT_PENDING'}">
                    <footer class="order-card-footer">
                        <form method="post" action="/cancel-bill/${order.billId}">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <button class="btn btn-outline-danger btn-icon-split" type="submit">
                                <span class="icon"><i class="fas fa-ban" aria-hidden="true"></i></span>
                                <span class="text">Hủy đơn hàng</span>
                            </button>
                        </form>
                    </footer>
                </c:if>
            </article>
        </c:forEach>
    </div>

    <c:if test="${not empty orders}">
        <div class="card shadow mt-4 client-sb2-action-card">
            <div class="card-body">
                <div class="text-xs font-weight-bold text-primary text-uppercase mb-2">Quản lý sau mua</div>
                <h2 class="client-sb2-card-title">Theo dõi đơn và phản hồi trải nghiệm</h2>
                <p class="mb-3 text-gray-600">Đơn đang chờ xác nhận có thể hủy ngay trên trang này. Sau khi hoàn tất, phần đánh giá sẽ ghi nhận lại trải nghiệm mua xe máy.</p>
                <div class="client-sb2-toolbar compact">
                    <a class="btn btn-primary btn-icon-split" href="/products">
                        <span class="icon text-white-50"><i class="fas fa-store" aria-hidden="true"></i></span>
                        <span class="text">Mua thêm sản phẩm</span>
                    </a>
                    <a class="btn btn-outline-primary btn-icon-split" href="/client/user">
                        <span class="icon"><i class="fas fa-user-cog" aria-hidden="true"></i></span>
                        <span class="text">Cập nhật tài khoản</span>
                    </a>
                </div>
            </div>
        </div>
    </c:if>
</main>

<div class="modal fade" id="feedback-modal" tabindex="-1" aria-labelledby="feedbackModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title fs-5" id="feedbackModalLabel">Đánh giá sản phẩm</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
            </div>
            <div class="modal-body">
                <form id="feedback-form">
                    <div class="mb-3">
                        <label for="feedback-content" class="form-label">Nội dung *</label>
                        <textarea class="form-control" id="feedback-content" name="feedback-content" rows="4"
                                  placeholder="Chia sẻ cảm nhận sau khi sử dụng sản phẩm" required></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Đánh giá sao *</label>
                        <div class="star-rating" id="star-rating" role="radiogroup" aria-label="Chọn số sao đánh giá">
                            <button type="button" class="star-button" data-rate="1" aria-label="1 sao"><i class="bi bi-star"></i></button>
                            <button type="button" class="star-button" data-rate="2" aria-label="2 sao"><i class="bi bi-star"></i></button>
                            <button type="button" class="star-button" data-rate="3" aria-label="3 sao"><i class="bi bi-star"></i></button>
                            <button type="button" class="star-button" data-rate="4" aria-label="4 sao"><i class="bi bi-star"></i></button>
                            <button type="button" class="star-button" data-rate="5" aria-label="5 sao"><i class="bi bi-star"></i></button>
                        </div>
                    </div>
                    <div class="modal-footer px-0 pb-0">
                        <button type="submit" class="btn btn-primary">Gửi đánh giá</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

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
<script>
    let selectedRating = 0;
    let currentBillId = null;

    function giveFeedback(billId) {
        currentBillId = billId;
        selectedRating = 0;
        $('#feedback-content').val('');
        $('.star-button').removeClass('selected');
    }

    $(document).ready(function () {
        $('.star-button').on('click', function () {
            selectedRating = Number($(this).attr('data-rate'));
            $('.star-button').removeClass('selected');
            $('.star-button').each(function () {
                if (Number($(this).attr('data-rate')) <= selectedRating) {
                    $(this).addClass('selected');
                }
            });
        });

        $('#feedback-form').on('submit', function (event) {
            event.preventDefault();

            if (!selectedRating) {
                $.toast({
                    heading: 'Đánh giá',
                    text: 'Vui lòng chọn số sao đánh giá.',
                    position: 'top-right',
                    icon: 'error'
                });
                return;
            }

            const token = $("meta[name='_csrf']").attr("content");
            const header = $("meta[name='_csrf_header']").attr("content");

            $.ajax({
                type: 'POST',
                url: `${window.location.origin}/api/give-feedback`,
                beforeSend: function (xhr) {
                    xhr.setRequestHeader(header, token);
                },
                contentType: 'application/json',
                data: JSON.stringify({
                    content: $('#feedback-content').val(),
                    rate: selectedRating,
                    billDetaiId: currentBillId
                }),
                success: function () {
                    $('#feedback-modal').modal('hide');
                    location.reload();
                },
                error: function () {
                    $.toast({
                        heading: 'Đánh giá',
                        text: 'Chưa gửi được đánh giá. Vui lòng thử lại.',
                        position: 'top-right',
                        icon: 'error'
                    });
                }
            });
        });
    });
</script>
</body>

</html>
