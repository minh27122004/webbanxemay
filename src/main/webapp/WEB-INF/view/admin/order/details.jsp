<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content="DACN - Dự án shop"/>
    <meta name="author" content="DACN"/>
    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>
    <title>Web bán xe máy - Admin</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
</head>

<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
        <main>
            <div class="container-fluid px-4 admin-order-detail-page">
                <h1 class="h3 mb-4 text-gray-800">Chi tiết đơn hàng</h1>
                <ol class="breadcrumb mb-4">
                    <li class="breadcrumb-item"><a href="/admin/order">Đơn hàng</a></li>
                    <li class="breadcrumb-item active">Chi tiết đơn hàng</li>
                </ol>

                <div class="admin-order-timeline mb-4">
                    <c:set var="statusRank" value="0"/>
                    <c:choose>
                        <c:when test="${order.status == 'PAYMENT_PENDING'}"><c:set var="statusRank" value="1"/></c:when>
                        <c:when test="${order.status == 'WAITING'}"><c:set var="statusRank" value="2"/></c:when>
                        <c:when test="${order.status == 'CONFIRMED'}"><c:set var="statusRank" value="3"/></c:when>
                        <c:when test="${order.status == 'PENDING'}"><c:set var="statusRank" value="4"/></c:when>
                        <c:when test="${order.status == 'COMPLETED'}"><c:set var="statusRank" value="5"/></c:when>
                    </c:choose>
                    <div class="timeline-step ${statusRank >= 1 ? 'is-done' : ''}">
                        <span>1</span>
                        <strong>Thanh toán</strong>
                    </div>
                    <div class="timeline-step ${statusRank >= 2 ? 'is-done' : ''}">
                        <span>2</span>
                        <strong>Chờ xác nhận</strong>
                    </div>
                    <div class="timeline-step ${statusRank >= 3 ? 'is-done' : ''}">
                        <span>3</span>
                        <strong>Đã xác nhận</strong>
                    </div>
                    <div class="timeline-step ${statusRank >= 4 ? 'is-done' : ''}">
                        <span>4</span>
                        <strong>Đang giao</strong>
                    </div>
                    <div class="timeline-step ${statusRank >= 5 ? 'is-done' : ''}">
                        <span>5</span>
                        <strong>Hoàn thành</strong>
                    </div>
                    <c:if test="${order.status == 'CANCELLED' || order.status == 'REJECTED'}">
                        <div class="timeline-step is-stopped">
                            <span>!</span>
                            <strong>${statusLabels[order.status]}</strong>
                        </div>
                    </c:if>
                </div>

                <div class="row justify-content-center admin-order-detail-layout">
                    <div class="col-xl-5 col-12 admin-order-summary-col">
                        <div class="card shadow mb-4 admin-detail-card">
                            <div class="card-header py-3">
                                <h6 class="m-0 font-weight-bold text-primary">Thông tin đơn #${order.billId}</h6>
                            </div>
                            <div class="card-body">
                                <table class="table table-bordered admin-object-table order-summary-table" width="100%" cellspacing="0">
                                    <tr>
                                        <th>Người nhận</th>
                                        <td>${order.receiverName}</td>
                                    </tr>
                                    <tr>
                                        <th>Số điện thoại</th>
                                        <td>${order.receiverPhone}</td>
                                    </tr>
                                    <tr>
                                        <th>Địa chỉ</th>
                                        <td>${order.receiverAddress}</td>
                                    </tr>
                                    <tr>
                                        <th>Người đặt</th>
                                        <td>${order.customer.name}</td>
                                    </tr>
                                    <tr>
                                        <th>Ngày đặt</th>
                                        <td><fmt:formatDate value="${order.getCreatedAt()}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
                                    </tr>
                                    <tr>
                                        <th>Thanh toán</th>
                                        <td>
                                            <c:if test="${order.paymentMethod == 'COD'}">Thanh toán khi nhận hàng</c:if>
                                            <c:if test="${order.paymentMethod == 'BANK'}">Thanh toán trực tuyến</c:if>
                                            <c:if test="${order.paymentMethod == 'MOMO'}">Thanh toán MoMo</c:if>
                                        </td>
                                    </tr>
                                    <c:if test="${order.paymentMethod == 'MOMO'}">
                                        <tr>
                                            <th>Mã giao dịch MoMo</th>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty order.momoTransId}">${order.momoTransId}</c:when>
                                                    <c:otherwise>${order.momoOrderId}</c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:if>
                                    <tr>
                                        <th>Trạng thái</th>
                                        <td>
                                            <select id="orderStatus" name="orderStatus" class="form-select" onchange="changeStatus(${order.billId})">
                                                <c:forEach var="nextStatus" items="${availableStatuses}">
                                                    <option value="${nextStatus}" ${nextStatus == order.status ? 'selected' : ''}>${statusLabels[nextStatus]}</option>
                                                </c:forEach>
                                            </select>
                                        </td>
                                    </tr>
                                </table>
                                <div class="admin-form-actions">
                                    <a href="/admin/order" class="btn btn-secondary">Quay lại đơn hàng</a>
                                    <a href="/admin/order/update/${order.billId}" class="btn btn-warning">Sửa đơn hàng</a>
                                    <a href="/admin/order/delete/${order.billId}" class="btn btn-danger">Xóa đơn hàng</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-7 col-12 admin-order-items-col">
                        <div class="card shadow mb-4 admin-detail-card">
                            <div class="card-header py-3">
                                <h6 class="m-0 font-weight-bold text-primary">Sản phẩm trong đơn</h6>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover order-detail-items-table" width="100%" cellspacing="0">
                                        <thead>
                                            <tr>
                                                <th>Hình ảnh</th>
                                                <th>Tên sản phẩm</th>
                                                <th>Giá</th>
                                                <th>Số lượng</th>
                                                <th>Tổng</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:if test="${empty order.billDetails}">
                                                <tr>
                                                    <td colspan="5">Không có sản phẩm trong đơn hàng này.</td>
                                                </tr>
                                            </c:if>
                                            <c:forEach var="orderDetail" items="${order.billDetails}">
                                                <tr>
                                                    <td>
                                                        <img src="/images/products/${orderDetail.product.images[0].url}"
                                                             class="admin-product-image" alt="Ảnh sản phẩm">
                                                    </td>
                                                    <td>${orderDetail.product.name}</td>
                                                    <td><fmt:formatNumber type="number" value="${orderDetail.price}"/> đ</td>
                                                    <td>${orderDetail.quantity}</td>
                                                    <td>
                                                        <fmt:formatNumber type="number" value="${orderDetail.price * orderDetail.quantity}"/> đ
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="admin-order-total">
                                    <div>Phí ship: <strong><fmt:formatNumber type="number" value="${order.feeShip}"/> đ</strong></div>
                                    <div class="text-danger">Tổng tiền: <strong><fmt:formatNumber type="number" value="${order.total}"/> đ</strong></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        </div>
        <jsp:include page="../layout/footer.jsp" />
    </div>
</div>
<a class="scroll-to-top rounded" href="#page-top">
    <i class="fas fa-angle-up"></i>
</a>

<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>

<script>
    function changeStatus(billId) {
        const token = $("meta[name='_csrf']").attr("content");
        const header = $("meta[name='_csrf_header']").attr("content");
        var status = $('#orderStatus').val();
        $.ajax({
            url: '/admin/update-bill-status',
            type: 'POST',
            beforeSend: function (xhr) {
                xhr.setRequestHeader(header, token);
            },
            contentType: 'application/json',
            data: JSON.stringify({
                billId: billId,
                status: status
            }),
            success: function(response) {
                $.toast({
                    heading: 'Cập nhật trạng thái',
                    text: 'Cập nhật trạng thái thành công',
                    position: 'top-right',
                    icon: 'success'
                });
               // location.reload(); // Reload the page to reflect the updated status
            },
            error: function(error) {
                console.error('Error updating status:', error);
                $.toast({
                    heading: 'Cập nhật trạng thái',
                    text: 'Cập nhật trạng thái đơn hàng thất bại',
                    position: 'top-right',
                    icon: 'error'
                });
            }
        });
    }
</script>
</body>
</html>

