<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="Bảng điều khiển quản trị Web bán xe máy" />
    <meta name="author" content="Web bán xe máy" />
    <title>Quản trị - Bảng điều khiển - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&family=Space+Grotesk:wght@500;700&display=swap" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <link href="/admin/css/dashboard-bi.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/style.min.css" rel="stylesheet" crossorigin="anonymous">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/4.4.0/apexcharts.min.js"></script>
</head>

<body id="page-top" class="bi-admin-dashboard">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />

    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />

            <main>
                <div class="container-fluid px-4 bi-dashboard">
                    <section class="bi-hero">
                        <div class="bi-hero-copy">
                            <p class="bi-eyebrow">Không gian phân tích quản trị</p>
                 
                            <p class="bi-hero-description">
                                 Phân tích doanh thu, theo dõi điểm nghẽn vận hành, thao tác nhanh và báo cáo chi tiết trên cùng một bảng điều khiển.
                               
                            </p>

                            <div class="bi-tag-row">
                                <span class="bi-tag"><i class="fas fa-chart-line"></i> Phân tích doanh thu</span>
                                <span class="bi-tag"><i class="fas fa-layer-group"></i> ${analysisMonths} tháng gần nhất</span>
                                <span class="bi-tag"><i class="fas fa-bolt"></i> Bảng quyết định</span>
                            </div>

                    <div class="bi-status-row">
                                <div class="bi-status-card">
                                    <span>Kỳ theo dõi gần nhất</span>
                                    <strong id="hero-latest-month">--</strong>
                                    <span id="hero-latest-revenue">--</span>
                                </div>
                                <div class="bi-status-card">
                                    <span>Hàng chờ đơn</span>
                                    <strong id="hero-waiting-queue">--</strong>
                                    <span id="hero-waiting-rate">--</span>
                                </div>
                                <div class="bi-status-card">
                                    <span>Tỷ lệ quay lại</span>
                                    <strong id="hero-repeat-rate">--</strong>
                                    <span id="hero-repeat-caption">--</span>
                                </div>
                            </div>
                        </div>

                        <aside class="bi-command-panel searchable-section" data-search="bảng điều khiển tìm kiếm thao tác nhanh doanh thu đơn hàng khách hàng báo cáo">
                            <div class="bi-command-top">
                                <div>
                                    <h2>Trung tâm điều hành</h2>
                                    <span>Dùng như bảng lệnh cho toàn bộ khu quản trị.</span>
                                </div>
                                <span class="bi-pill"><i class="fas fa-satellite-dish"></i> Quản trị trực tiếp</span>
                            </div>

                            <label class="bi-command-search" for="dashboard-search">
                                <i class="fas fa-search"></i>
                                <input id="dashboard-search" type="search" placeholder="Tìm nhanh: doanh thu, COD, khách quay lại, SKU dẫn đầu..." />
                            </label>
                            <p id="dashboard-search-status" class="bi-command-status">Tìm theo tên biểu đồ, loại nhận định, báo cáo hoặc nghiệp vụ quản trị.</p>

                            <div class="bi-command-actions">
                                <button id="dashboard-focus-toggle" class="bi-command-button" type="button">
                                    <i class="fas fa-expand"></i>
                                    <span class="bi-focus-label">Chế độ tập trung</span>
                                </button>
                                <button id="dashboard-refresh" class="bi-command-button" type="button">
                                    <i class="fas fa-rotate-right"></i>
                                    <span>Làm mới biểu đồ</span>
                                </button>
                                <button id="dashboard-export" class="bi-command-button" type="button">
                                    <i class="fas fa-file-export"></i>
                                    <span>Xuất PDF</span>
                                </button>
                            </div>

                            <div class="bi-shortcut-list">
                                <a class="bi-shortcut" href="#revenue-lab"><i class="fas fa-wave-square"></i> Phân tích doanh thu</a>
                                <a class="bi-shortcut" href="#decision-board"><i class="fas fa-bullseye"></i> Bảng quyết định</a>
                                <a class="bi-shortcut" href="#action-hub"><i class="fas fa-rocket"></i> Trung tâm xử lý</a>
                                <a class="bi-shortcut" href="#product-ranking"><i class="fas fa-ranking-star"></i> Xếp hạng sản phẩm</a>
                            </div>
                        </aside>
                    </section>

                    <section class="bi-kpi-grid">
                        <article class="bi-metric-card tone-emerald searchable-section" data-search="doanh thu tổng doanh thu revenue finance">
                            <div class="bi-card-topline">
                                <span>Tài chính</span>
                                <i class="fas fa-coins"></i>
                            </div>
                            <div class="bi-card-label">Doanh thu toàn hệ thống</div>
                            <div class="bi-card-value" id="metric-total-revenue">--</div>
                            <p class="bi-card-text">Chỉ số gốc cho góc nhìn điều hành, được hỗ trợ bằng đường xu hướng doanh thu theo tháng.</p>
                            <div id="sparkline-revenue" class="bi-sparkline"></div>
                        </article>

                        <article class="bi-metric-card tone-cobalt searchable-section" data-search="khách hàng customers hồ sơ người mua">
                            <div class="bi-card-topline">
                                <span>Khách hàng</span>
                                <i class="fas fa-users"></i>
                            </div>
                            <div class="bi-card-label">Tổng hồ sơ khách hàng</div>
                            <div class="bi-card-value" id="metric-total-customer">--</div>
                            <p class="bi-card-text">Nhịp tăng khách hoạt động được nén thành một dải xu hướng ngay trên KPI.</p>
                            <div id="sparkline-customers" class="bi-sparkline"></div>
                        </article>

                        <article class="bi-metric-card tone-amber searchable-section" data-search="đơn hàng orders total orders vận hành">
                            <div class="bi-card-topline">
                                <span>Vận hành</span>
                                <i class="fas fa-receipt"></i>
                            </div>
                            <div class="bi-card-label">Tổng đơn hàng</div>
                            <div class="bi-card-value" id="metric-total-order">--</div>
                            <p class="bi-card-text">Theo dõi lượng đơn toàn hệ thống trước khi phân tích sâu theo trạng thái hoặc cơ cấu thanh toán.</p>
                            <div id="sparkline-orders" class="bi-sparkline"></div>
                        </article>

                        <article class="bi-metric-card tone-slate searchable-section" data-search="sản phẩm products sku catalog danh mục">
                            <div class="bi-card-topline">
                                <span>Danh mục</span>
                                <i class="fas fa-box-open"></i>
                            </div>
                            <div class="bi-card-label">Tổng SKU hiện có</div>
                            <div class="bi-card-value" id="metric-total-product">--</div>
                            <p class="bi-card-text">Đường xu hướng phụ dùng giá trị đơn trung bình để nối danh mục với chất lượng đơn thay vì chỉ đếm số lượng.</p>
                            <div id="sparkline-products" class="bi-sparkline"></div>
                        </article>
                    </section>

                    <section class="bi-pulse-grid">
                        <article class="bi-pulse-card searchable-section" data-search="aov average order value giá trị đơn trung bình">
                            <div class="bi-pulse-label">Giá trị đơn TB toàn hệ thống</div>
                            <div id="pulse-aov-value" class="bi-pulse-value">--</div>
                            <div id="pulse-aov-meta" class="bi-pulse-meta">--</div>
                        </article>

                        <article class="bi-pulse-card searchable-section" data-search="completion rate hoàn tất tỷ lệ hoàn tất">
                            <div class="bi-pulse-label">Tỷ lệ hoàn tất</div>
                            <div id="pulse-completion-value" class="bi-pulse-value">--</div>
                            <div id="pulse-completion-meta" class="bi-pulse-meta">--</div>
                        </article>

                        <article class="bi-pulse-card searchable-section" data-search="hàng chờ đơn chờ xác nhận">
                            <div class="bi-pulse-label">Đơn chờ xác nhận</div>
                            <div id="pulse-waiting-value" class="bi-pulse-value">--</div>
                            <div id="pulse-waiting-meta" class="bi-pulse-meta">--</div>
                        </article>

                        <article class="bi-pulse-card searchable-section" data-search="khách quay lại khách hàng cũ">
                            <div class="bi-pulse-label">Khách quay lại gần nhất</div>
                            <div id="pulse-retention-value" class="bi-pulse-value">--</div>
                            <div id="pulse-retention-meta" class="bi-pulse-meta">--</div>
                        </article>
                    </section>

                    <section class="bi-workspace-grid">
                        <article id="revenue-lab" class="bi-panel searchable-section" data-search="phân tích doanh thu 7 ngày 30 ngày 90 ngày từ đầu năm">
                            <div class="bi-panel-header">
                                <div class="bi-panel-title">
                                    <h2>Phân tích doanh thu</h2>
                                    <p>Đổi góc nhìn nhanh giữa 7 ngày, 30 ngày, 90 ngày và từ đầu năm mà không rời bảng điều khiển chính.</p>
                                </div>
                                <div class="bi-panel-badges">
                                    <span class="bi-panel-badge"><i class="fas fa-chart-area"></i> Dò xu hướng</span>
                                </div>
                            </div>

                            <div class="bi-range-switch">
                                <button class="bi-range-button" type="button" data-range="7d">7 ngày</button>
                                <button class="bi-range-button is-active" type="button" data-range="30d">30 ngày</button>
                                <button class="bi-range-button" type="button" data-range="90d">90 ngày</button>
                                <button class="bi-range-button" type="button" data-range="ytd">Từ đầu năm</button>
                            </div>

                            <div id="revenue-chart" class="bi-chart"></div>

                            <div class="bi-summary-grid">
                                <div class="bi-summary-card">
                                    <span>Tổng doanh thu</span>
                                    <strong id="revenue-highlight-total">--</strong>
                                </div>
                                <div class="bi-summary-card">
                                    <span>Số mốc theo dõi</span>
                                    <strong id="revenue-highlight-points">--</strong>
                                </div>
                                <div class="bi-summary-card">
                                    <span>Trung bình mỗi mốc</span>
                                    <strong id="revenue-highlight-avg">--</strong>
                                </div>
                            </div>

                            <p id="revenue-summary-text" class="bi-table-helper">--</p>
                        </article>

                        <div class="bi-right-stack">
                            <article id="decision-board" class="bi-panel searchable-section" data-search="bảng quyết định theo dõi cảnh báo ưu tiên hàng chờ cod khách quay lại hủy đơn">
                                <div class="bi-panel-header">
                                    <div class="bi-panel-title">
                                        <h2>Bảng quyết định</h2>
                                        <p>Tự động chốt vài hành động nên ưu tiên từ snapshot hiện tại.</p>
                                    </div>
                                    <span class="bi-panel-badge"><i class="fas fa-bell"></i> Ưu tiên</span>
                                </div>
                                <ul id="decision-list" class="bi-decision-list">
                                    <li class="bi-empty-state">Đang tải danh sách ưu tiên...</li>
                                </ul>
                            </article>

                            <article id="action-hub" class="bi-panel searchable-section" data-search="thao tác nhanh xử lý xác nhận đơn đơn hàng sản phẩm khách hàng báo cáo tháng báo cáo ngày">
                                <div class="bi-panel-header">
                                    <div class="bi-panel-title">
                                        <h2>Trung tâm xử lý</h2>
                                        <p>Đi thẳng từ nhận định sang thao tác cần xử lý thay vì tự lần menu.</p>
                                    </div>
                                    <span class="bi-panel-badge"><i class="fas fa-arrow-up-right-from-square"></i> Lối tắt</span>
                                </div>

                                <div class="bi-action-grid">
                                    <a class="bi-action-link" href="/admin/confirm-order?page=1">
                                        <span class="bi-action-icon"><i class="fas fa-clipboard-check"></i></span>
                                        <div>
                                            <strong>Đơn chờ xác nhận</strong>
                                            <span id="action-waiting-meta">--</span>
                                        </div>
                                    </a>

                                    <a class="bi-action-link" href="/admin/order?page=1">
                                        <span class="bi-action-icon"><i class="fas fa-receipt"></i></span>
                                        <div>
                                            <strong>Quản lý đơn hàng</strong>
                                            <span id="action-order-meta">--</span>
                                        </div>
                                    </a>

                                    <a class="bi-action-link" href="/admin/product?page=1">
                                        <span class="bi-action-icon"><i class="fas fa-boxes-stacked"></i></span>
                                        <div>
                                            <strong>Quản lý sản phẩm</strong>
                                            <span id="action-product-meta">--</span>
                                        </div>
                                    </a>

                                    <a class="bi-action-link" href="/admin/user?page=1">
                                        <span class="bi-action-icon"><i class="fas fa-user-gear"></i></span>
                                        <div>
                                            <strong>Khách hàng</strong>
                                            <span id="action-user-meta">--</span>
                                        </div>
                                    </a>

                                    <a class="bi-action-link" href="/admin/month/${currentMonth}/${currentYear}">
                                        <span class="bi-action-icon"><i class="fas fa-calendar-alt"></i></span>
                                        <div>
                                            <strong>Báo cáo tháng</strong>
                                            <span id="action-month-meta">--</span>
                                        </div>
                                    </a>

                                    <a class="bi-action-link" href="/admin/day/${today}">
                                        <span class="bi-action-icon"><i class="fas fa-calendar-day"></i></span>
                                        <div>
                                            <strong>Báo cáo ngày</strong>
                                            <span id="action-day-meta">--</span>
                                        </div>
                                    </a>
                                </div>
                            </article>

                            <article class="bi-panel searchable-section" data-search="danh sách theo dõi danh mục dẫn đầu cơ cấu thanh toán tháng gần nhất rủi ro hủy">
                                <div class="bi-panel-header">
                                    <div class="bi-panel-title">
                                        <h2>Danh sách theo dõi</h2>
                                        <p>Gói nhanh các chỉ báo nền để đọc bối cảnh trước khi phân tích sâu.</p>
                                    </div>
                                    <span class="bi-panel-badge"><i class="fas fa-binoculars"></i> Ảnh chụp nhanh</span>
                                </div>
                                <ul id="watch-list" class="bi-watch-list">
                                    <li class="bi-empty-state">Đang tải danh sách theo dõi...</li>
                                </ul>
                            </article>
                        </div>
                    </section>

                    <section class="bi-visual-grid">
                        <article class="bi-panel searchable-section" data-search="thị phần cơ cấu danh mục donut">
                            <div class="bi-panel-header">
                                <div class="bi-panel-title">
                                    <h2>Cơ cấu danh mục</h2>
                                    <p>Cấu trúc doanh thu theo danh mục để nhìn xem tăng trưởng đang đến từ đâu.</p>
                                </div>
                                <span class="bi-panel-badge"><i class="fas fa-chart-pie"></i> Thị phần</span>
                            </div>
                            <div id="market-share-chart" class="bi-chart"></div>
                            <p id="market-share-summary" class="bi-table-helper">--</p>
                        </article>

                        <article class="bi-panel searchable-section" data-search="luồng đơn trạng thái đơn hàng vận hành">
                            <div class="bi-panel-header">
                                <div class="bi-panel-title">
                                    <h2>Luồng đơn hàng</h2>
                                    <p>Đọc cụm trạng thái lớn nhất để phát hiện nghẽn vận hành hoặc lệch phễu xử lý đơn.</p>
                                </div>
                                <span class="bi-panel-badge"><i class="fas fa-stream"></i> Trạng thái</span>
                            </div>
                            <div id="order-status-chart" class="bi-chart"></div>
                            <p id="order-status-summary" class="bi-table-helper">--</p>
                        </article>

                        <article class="bi-panel searchable-section" data-search="cơ cấu thanh toán phương thức thanh toán cod ngân hàng">
                            <div class="bi-panel-header">
                                <div class="bi-panel-title">
                                    <h2>Cơ cấu thanh toán</h2>
                                    <p>Theo dõi mức phụ thuộc vào COD hay chuyển khoản dựa trên doanh thu mang về.</p>
                                </div>
                                <span class="bi-panel-badge"><i class="fas fa-wallet"></i> Thanh toán</span>
                            </div>
                            <div id="payment-method-chart" class="bi-chart"></div>
                            <p id="payment-method-summary" class="bi-table-helper">--</p>
                        </article>
                    </section>

                    <section class="bi-secondary-grid">
                        <article class="bi-panel searchable-section" data-search="khách quay lại khách mới phân khúc khách hàng">
                            <div class="bi-panel-header">
                                <div class="bi-panel-title">
                                    <h2>Khách hàng quay lại</h2>
                                    <p>Tách khách mới và khách quay lại trong ${analysisMonths} tháng để đọc chất lượng tăng trưởng.</p>
                                </div>
                                <span class="bi-panel-badge"><i class="fas fa-user-rotate"></i> Khách quay lại</span>
                            </div>
                            <div id="customer-segment-chart" class="bi-chart"></div>
                            <p id="customer-segment-summary" class="bi-table-helper">--</p>
                        </article>

                        <article class="bi-panel searchable-section" data-search="hiệu suất tháng đơn hàng tháng giá trị đơn trung bình doanh thu tháng">
                            <div class="bi-panel-header">
                                <div class="bi-panel-title">
                                    <h2>Hiệu suất theo tháng</h2>
                                    <p>Ghép số đơn và giá trị đơn trung bình để xem tăng trưởng đến từ lượng đơn hay giá trị giỏ hàng.</p>
                                </div>
                                <span class="bi-panel-badge"><i class="fas fa-chart-line"></i> Góc nhìn kết hợp</span>
                            </div>
                            <div id="monthly-order-chart" class="bi-chart"></div>
                            <p id="monthly-order-summary" class="bi-table-helper">--</p>
                        </article>
                    </section>

                    <section id="product-ranking" class="bi-panel bi-table-card searchable-section" data-search="sản phẩm dẫn đầu xếp hạng sản phẩm sku bán chạy bán chậm">
                        <div class="bi-panel-header">
                            <div class="bi-panel-title">
                                <h2>Xếp hạng sản phẩm</h2>
                                <p>Giữ bảng chi tiết để phân tích sâu cấp SKU sau khi đọc bối cảnh từ biểu đồ và bảng quyết định.</p>
                            </div>
                            <div class="bi-table-actions">
                                <button class="bi-order-button is-active" type="button" data-product-order="DESC">Bán chạy</button>
                                <button class="bi-order-button" type="button" data-product-order="ASC">Bán chậm</button>
                                <a class="bi-panel-button ghost" href="/admin/product/create"><i class="fas fa-plus"></i> Thêm sản phẩm</a>
                            </div>
                        </div>

                        <p id="product-ranking-summary" class="bi-table-helper">Đang tải bảng xếp hạng sản phẩm...</p>

                        <div class="table-responsive">
                            <table class="table table-bordered" id="datatablesSimple" width="100%" cellspacing="0">
                                <thead>
                                <tr>
                                    <th>Mã sản phẩm</th>
                                    <th>Tên</th>
                                    <th>Danh mục</th>
                                    <th>Giá</th>
                                    <th>Doanh số</th>
                                </tr>
                                </thead>
                                <tbody></tbody>
                            </table>
                        </div>
                    </section>
                </div>
            </main>
        </div>

        <jsp:include page="../layout/footer.jsp" />
    </div>
</div>

<script id="dashboard-payload" type="application/json"><c:out value="${dashboardPayloadJson}" /></script>
<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
<script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2" crossorigin="anonymous"></script>
<script src="/admin/js/dashboard-bi.js"></script>

</body>

</html>
