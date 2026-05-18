<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8">
    <title>Thanh toán - Web bán xe máy</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta name="description" content="Nhập thông tin giao hàng và chọn phương thức thanh toán cho đơn hàng xe máy tại Web bán xe máy.">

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

<main class="container page-shell checkout-shell">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="/cart">Giỏ hàng</a></li>
            <li class="breadcrumb-item active" aria-current="page">Thanh toán</li>
        </ol>
    </nav>

    <div class="section-heading">
        <div>
            <p class="section-kicker">Hoàn tất đơn hàng</p>
            <h1 class="section-title">Thông tin giao hàng và thanh toán</h1>
            <p class="section-copy">Kiểm tra lại sản phẩm, điền thông tin nhận hàng và chọn phương thức thanh toán phù hợp.</p>
        </div>
    </div>

    <c:if test="${not empty checkoutError}">
        <div class="alert alert-danger" role="alert">${checkoutError}</div>
    </c:if>

    <c:if test="${empty cartDetails}">
        <div class="empty-state">
            <h2>Không có sản phẩm để thanh toán</h2>
            <p>Giỏ hàng đang trống hoặc đã được cập nhật ở phiên khác.</p>
            <a class="btn btn-primary" href="/products">Quay lại mua sắm</a>
        </div>
    </c:if>

    <c:if test="${not empty cartDetails}">
        <form:form id="formSubmit" action="/place-order" method="post" modelAttribute="cart">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

            <div class="row client-sb2-stats-row">
                <div class="col-xl-4 col-md-6 mb-4">
                    <div class="card border-left-primary shadow h-100 py-2 client-sb2-stat-card">
                        <div class="card-body">
                            <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">Bước 1</div>
                            <div class="h5 mb-1 font-weight-bold text-gray-800">Kiểm tra giỏ hàng</div>
                            <p class="mb-0 small text-gray-600">Đã hoàn tất ở bước trước với ${cartDetails.size()} dòng sản phẩm.</p>
                        </div>
                    </div>
                </div>
                <div class="col-xl-4 col-md-6 mb-4">
                    <div class="card border-left-success shadow h-100 py-2 client-sb2-stat-card">
                        <div class="card-body">
                            <div class="text-xs font-weight-bold text-success text-uppercase mb-1">Bước 2</div>
                            <div class="h5 mb-1 font-weight-bold text-gray-800">Nhập thông tin nhận hàng</div>
                            <p class="mb-0 small text-gray-600">Điền số điện thoại, địa chỉ và chọn cách thanh toán phù hợp.</p>
                        </div>
                    </div>
                </div>
                <div class="col-xl-4 col-md-12 mb-4">
                    <div class="card border-left-warning shadow h-100 py-2 client-sb2-stat-card">
                        <div class="card-body">
                            <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">Bước 3</div>
                            <div class="h5 mb-1 font-weight-bold text-gray-800">Chờ xác nhận giao hàng</div>
                            <p class="mb-0 small text-gray-600">Đơn sẽ được gọi xác nhận tình trạng sản phẩm và lịch giao hàng cụ thể.</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4 align-items-start">
                <section class="col-lg-7">
                    <div class="checkout-panel">
                        <h2>Người nhận</h2>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="receiverName" class="form-label">Tên người nhận *</label>
                                <input id="receiverName" class="form-control" name="receiverName" autocomplete="name" required/>
                            </div>
                            <div class="col-md-6">
                                <label for="receiverPhone" class="form-label">Số điện thoại *</label>
                                <input class="form-control" id="receiverPhone" name="receiverPhone" type="tel"
                                       inputmode="numeric" autocomplete="tel" pattern="^[0-9]{10}$" required>
                                <div id="phoneError" class="invalid-feedback">Vui lòng nhập số điện thoại 10 chữ số.</div>
                            </div>
                            <div class="col-12">
                                <label for="receiverAddress" class="form-label">Địa chỉ giao hàng *</label>
                                <input id="receiverAddress" class="form-control" name="receiverAddress"
                                       autocomplete="street-address" required/>
                            </div>
                        </div>

                        <div class="checkout-note">
                            <strong>Lưu ý khi mua xe máy</strong>
                            <span>Vui lòng ghi địa chỉ đầy đủ và thông tin liên hệ chính xác để cửa hàng xác nhận giao hàng hoặc hỗ trợ thủ tục nhận hàng.</span>
                        </div>

                        <a class="back-link" href="/cart">
                            <i class="fas fa-arrow-left" aria-hidden="true"></i>
                            Quay lại giỏ hàng
                        </a>
                    </div>

                    <div class="checkout-panel mt-4">
                        <h2>Sản phẩm trong đơn</h2>
                        <div class="checkout-items">
                            <c:forEach var="cartDetail" items="${cartDetails}">
                                <c:set var="linePrice" value="${cartDetail.product.finalPrice > 0 ? cartDetail.product.finalPrice : cartDetail.product.price}"/>
                                <div class="checkout-item">
                                    <img src="/images/products/${cartDetail.product.images[0].url}"
                                         alt="${cartDetail.product.name}" loading="lazy">
                                    <div>
                                        <a href="/product/${cartDetail.product.productId}">${cartDetail.product.name}</a>
                                        <span>Số lượng: ${cartDetail.quantity}</span>
                                    </div>
                                    <strong>
                                        <fmt:formatNumber type="number" value="${linePrice * cartDetail.quantity}"/> đ
                                    </strong>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </section>

                <aside class="col-lg-5">
                    <section class="summary-panel checkout-summary">
                        <h2>Thanh toán</h2>
                        <div class="summary-row">
                            <span>Tạm tính</span>
                            <strong><fmt:formatNumber type="number" value="${totalPrice - 30000}"/> đ</strong>
                        </div>
                        <div class="summary-row">
                            <span>Phí vận chuyển</span>
                            <strong>30,000 đ</strong>
                        </div>
                        <div class="summary-total">
                            <span>Tổng thanh toán</span>
                            <strong id="totalPriceDisplay" data-cart-total-price="${totalPrice}">
                                <fmt:formatNumber type="number" value="${totalPrice}"/> đ
                            </strong>
                        </div>

                        <div class="mb-4">
                            <label for="paymentMethod" class="form-label">Hình thức thanh toán</label>
                            <select class="form-select" name="paymentMethod" id="paymentMethod">
                                <option value="COD">Thanh toán khi nhận hàng (COD)</option>
                                <option value="BANK">Chuyển khoản ngân hàng</option>
                                <option value="MOMO">Thanh toán online qua MoMo</option>
                            </select>
                        </div>

                    <div id="bankDetails" class="bank-details" hidden>
                            <p class="bank-copy">Chuyển khoản đúng số tiền và nội dung để đơn được đối soát nhanh.</p>
                            <div class="row g-3">
                                <div class="col-12">
                                    <label for="bankId" class="form-label">Ngân hàng</label>
                                    <input type="text" id="bankId" class="form-control" readonly>
                                </div>
                                <div class="col-12">
                                    <label for="accountNo" class="form-label">Số tài khoản</label>
                                    <input type="text" id="accountNo" class="form-control" readonly>
                                </div>
                                <div class="col-12">
                                    <label for="accountName" class="form-label">Tên chủ tài khoản</label>
                                    <input type="text" id="accountName" class="form-control" readonly>
                                </div>
                                <div class="col-12">
                                    <label for="amountBank" class="form-label">Số tiền</label>
                                    <input type="text" id="amountBank" class="form-control" readonly>
                                </div>
                                <div class="col-12">
                                    <label for="descriptionBank" class="form-label">Nội dung chuyển khoản</label>
                                    <input type="text" id="descriptionBank" class="form-control" readonly>
                                </div>
                            </div>

                            <div id="qrCodeContainer" class="qr-panel">
                                <img id="qrImage" src="" alt="Mã QR chuyển khoản" class="img-fluid">
                                <p>Quét mã QR hoặc chuyển khoản thủ công theo thông tin trên.</p>
                            </div>
                        </div>

                        <div id="momoDetails" class="bank-details" hidden>
                            <p class="bank-copy">Sau khi xác nhận, bạn sẽ được chuyển sang cổng thanh toán MoMo để hoàn tất giao dịch.</p>
                        </div>

                        <button id="confirmPaymentBtn" class="btn btn-primary w-100" type="submit">
                            Xác nhận đặt hàng
                        </button>
                    </section>

                    <div class="card shadow mt-4 client-sb2-action-card">
                        <div class="card-body">
                            <div class="text-xs font-weight-bold text-info text-uppercase mb-2">Cần chuẩn bị gì?</div>
                            <ul class="client-sb2-list mb-4">
                                <li>Ghi rõ số nhà, phường/xã hoặc điểm nhận để giao hàng thuận lợi.</li>
                                <li>Nếu chuyển khoản, dùng đúng nội dung để đơn được đối soát nhanh.</li>
                                <li>Giữ điện thoại sẵn sàng để xác nhận lịch giao hàng sau khi đặt thành công.</li>
                            </ul>
                            <div class="client-sb2-toolbar compact">
                                <a class="btn btn-outline-primary btn-icon-split" href="/cart">
                                    <span class="icon"><i class="fas fa-arrow-left" aria-hidden="true"></i></span>
                                    <span class="text">Quay lại giỏ hàng</span>
                                </a>
                                <a class="btn btn-outline-primary btn-icon-split" href="/contact">
                                    <span class="icon"><i class="fas fa-headset" aria-hidden="true"></i></span>
                                    <span class="text">Liên hệ tư vấn</span>
                                </a>
                            </div>
                        </div>
                    </div>
                </aside>
            </div>
        </form:form>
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

<script>
    const paymentMethod = document.getElementById('paymentMethod');
    const bankDetails = document.getElementById('bankDetails');
    const momoDetails = document.getElementById('momoDetails');
    const qrImage = document.getElementById('qrImage');
    const formSubmit = document.getElementById('formSubmit');
    const receiverPhone = document.getElementById('receiverPhone');
    const phoneError = document.getElementById('phoneError');
    const confirmPaymentBtn = document.getElementById('confirmPaymentBtn');

    function formatVnd(value) {
        return new Intl.NumberFormat('vi-VN').format(value) + ' đ';
    }

    function fetchPaymentInfo() {
        const totalPriceElement = document.getElementById('totalPriceDisplay');
        const totalPrice = totalPriceElement.dataset.cartTotalPrice;

        fetch('/checkout/payment-info')
            .then(response => response.json())
            .then(data => {
                const encodedDescription = encodeURIComponent(data.description);
                const encodedAccountName = encodeURIComponent(data.accountName);
                document.getElementById('bankId').value = data.bankId;
                document.getElementById('accountNo').value = data.accountNo;
                document.getElementById('amountBank').value = formatVnd(totalPrice);
                document.getElementById('descriptionBank').value = data.description;
                document.getElementById('accountName').value = data.accountName;
                qrImage.src = 'https://img.vietqr.io/image/' + data.bankId + '-' + data.accountNo
                    + '-compact2.png?amount=' + totalPrice
                    + '&addInfo=' + encodedDescription
                    + '&accountName=' + encodedAccountName;
            })
            .catch(() => {
                $.toast({
                    heading: 'Thanh toán',
                    text: 'Chưa tải được thông tin chuyển khoản. Vui lòng chọn COD hoặc thử lại.',
                    position: 'top-right',
                    icon: 'error'
                });
            });
    }

    function syncPaymentMethod() {
        if (!paymentMethod) {
            return;
        }
        const isBank = paymentMethod.value === 'BANK';
        const isMomo = paymentMethod.value === 'MOMO';
        bankDetails.hidden = !isBank;
        momoDetails.hidden = !isMomo;
        confirmPaymentBtn.textContent = isMomo ? 'Thanh toán qua MoMo' : 'Xác nhận đặt hàng';
        if (isBank && !qrImage.src) {
            fetchPaymentInfo();
        }
    }

    paymentMethod?.addEventListener('change', syncPaymentMethod);

    receiverPhone?.addEventListener('keydown', function (event) {
        if (!/[0-9]/.test(event.key) && !['Backspace', 'Delete', 'ArrowLeft', 'ArrowRight', 'Tab'].includes(event.key)) {
            event.preventDefault();
        }
    });

    formSubmit?.addEventListener('submit', function (event) {
        const phoneRegex = /^[0-9]{10}$/;
        if (!phoneRegex.test(receiverPhone.value)) {
            event.preventDefault();
            phoneError.style.display = 'block';
            receiverPhone.classList.add('is-invalid');
            receiverPhone.focus();
            return;
        }

        phoneError.style.display = 'none';
        receiverPhone.classList.remove('is-invalid');
        confirmPaymentBtn.disabled = true;
        confirmPaymentBtn.textContent = paymentMethod.value === 'MOMO' ? 'Đang chuyển sang MoMo...' : 'Đang gửi đơn hàng...';
    });

    document.addEventListener('DOMContentLoaded', syncPaymentMethod);
</script>
</body>

</html>
