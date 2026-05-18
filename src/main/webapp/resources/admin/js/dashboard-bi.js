(function () {
    "use strict";

    const payload = parsePayload();
    if (!payload) {
        return;
    }

    const state = {
        charts: {},
        dataTable: null,
        currentRevenueMode: "30d",
        currentProductOrder: "DESC"
    };

    document.addEventListener("DOMContentLoaded", function () {
        renderStaticMetrics();
        renderSparklines();
        renderMarketShareChart();
        renderOrderStatusChart();
        renderPaymentMethodChart();
        renderCustomerSegmentChart();
        renderMonthlyOrderChart();
        renderDecisionList();
        renderWatchList();
        bindRevenueRangeButtons();
        bindProductOrderButtons();
        bindCommandBar();
        bindFocusMode();
        bindRefreshButton();
        bindExportButton();
        loadRevenueWindow(state.currentRevenueMode);
        loadTopProducts(state.currentProductOrder);
    });

    function parsePayload() {
        const payloadElement = document.getElementById("dashboard-payload");
        if (!payloadElement) {
            return null;
        }

        const rawPayload = (payloadElement.textContent || "").trim();
        if (!rawPayload) {
            return null;
        }

        try {
            return JSON.parse(rawPayload);
        } catch (error) {
            const decodedPayload = decodeHtmlEntities(rawPayload);
            if (decodedPayload !== rawPayload) {
                try {
                    return JSON.parse(decodedPayload);
                } catch (decodedError) {
                    console.error("Không đọc được dữ liệu bảng điều khiển", decodedError);
                    return null;
                }
            }

            console.error("Không đọc được dữ liệu bảng điều khiển", error);
            return null;
        }
    }

    function decodeHtmlEntities(value) {
        const textarea = document.createElement("textarea");
        textarea.innerHTML = value;
        return textarea.value;
    }

    function renderStaticMetrics() {
        const totals = payload.totals || {};
        const snapshot = payload.snapshot || {};
        const latestMonthLabel = snapshot.latestMonthLabel || "Chưa có dữ liệu";

        setText("metric-total-revenue", formatCurrency(totals.totalRevenue));
        setText("metric-total-customer", formatNumber(totals.totalCustomer));
        setText("metric-total-order", formatNumber(totals.totalBill));
        setText("metric-total-product", formatNumber(totals.totalProduct));

        setText("pulse-aov-value", formatCurrency(snapshot.averageOrderValue));
        setText("pulse-aov-meta", "Giá trị đơn trung bình trên toàn bộ vòng đời bán hàng.");

        setText("pulse-completion-value", formatPercent(snapshot.completionRate));
        setText(
            "pulse-completion-meta",
            formatNumber(snapshot.completedOrders) + " đơn hoàn tất trên " + formatNumber(totals.totalBill) + " đơn."
        );

        setText("pulse-waiting-value", formatNumber(snapshot.waitingOrders));
        setText("pulse-waiting-meta", "Hàng chờ chiếm " + formatPercent(snapshot.waitingRate) + " tổng lượng đơn.");

        setText("pulse-retention-value", formatPercent(snapshot.returningCustomerRate));
        setText(
            "pulse-retention-meta",
            "Tỷ lệ khách quay lại trong kỳ gần nhất của " + formatNumber(payload.analysisMonths) + " tháng."
        );

        setText("hero-latest-month", latestMonthLabel);
        setText(
            "hero-latest-revenue",
            formatCurrency(snapshot.latestMonthRevenue) + " trên " + formatNumber(snapshot.latestMonthOrders) + " đơn"
        );
        setText("hero-waiting-queue", formatNumber(snapshot.waitingOrders) + " đơn");
        setText("hero-waiting-rate", formatPercent(snapshot.waitingRate));
        setText("hero-repeat-rate", formatPercent(snapshot.returningCustomerRate));
        setText("hero-repeat-caption", "Nhịp khách quay lại kỳ gần nhất");

        setText("action-waiting-meta", formatNumber(snapshot.waitingOrders) + " đơn đang chờ xác nhận");
        setText("action-order-meta", formatNumber(totals.totalBill) + " đơn trong toàn hệ thống");
        setText("action-product-meta", formatNumber(totals.totalProduct) + " SKU đang có trong danh mục");
        setText("action-user-meta", formatNumber(totals.totalCustomer) + " hồ sơ khách hàng");
        setText("action-month-meta", latestMonthLabel + " • " + formatCurrency(snapshot.latestMonthRevenue));
        setText("action-day-meta", "Mở báo cáo ngày " + (payload.today || ""));
    }

    function renderSparklines() {
        const monthlyInsights = payload.monthlyOrderInsightData || [];
        const customerSegments = payload.customerSegmentData || [];

        renderSparkline(
            "sparkline-revenue",
            monthlyInsights.map(function (item) { return toNumber(item.totalRevenue); }),
            "#0f766e"
        );
        renderSparkline(
            "sparkline-customers",
            customerSegments.map(function (item) {
                return toNumber(item.newCustomers) + toNumber(item.returningCustomers);
            }),
            "#2563eb"
        );
        renderSparkline(
            "sparkline-orders",
            monthlyInsights.map(function (item) { return toNumber(item.totalOrders); }),
            "#f59e0b"
        );
        renderSparkline(
            "sparkline-products",
            monthlyInsights.map(function (item) { return toNumber(item.averageOrderValue); }),
            "#475569"
        );
    }

    function renderSparkline(elementId, values, color) {
        const target = document.getElementById(elementId);
        if (!target || !window.ApexCharts || !values.length) {
            return;
        }

        upsertChart("spark-" + elementId, target, {
            chart: {
                type: "area",
                height: 68,
                sparkline: {
                    enabled: true
                },
                toolbar: {
                    show: false
                }
            },
            series: [{
                data: values
            }],
            stroke: {
                curve: "smooth",
                width: 2.5
            },
            fill: {
                type: "gradient",
                gradient: {
                    opacityFrom: 0.34,
                    opacityTo: 0.03
                }
            },
            colors: [color],
            tooltip: {
                enabled: false
            }
        });
    }

    function bindRevenueRangeButtons() {
        document.querySelectorAll("[data-range]").forEach(function (button) {
            button.addEventListener("click", function () {
                const range = button.getAttribute("data-range");
                if (!range) {
                    return;
                }
                loadRevenueWindow(range);
            });
        });
    }

    async function loadRevenueWindow(range) {
        setActiveButton("[data-range]", range);
        state.currentRevenueMode = range;

        try {
            let response;
            if (range === "ytd") {
                response = await fetch("/revenue?year=" + encodeURIComponent(String(payload.currentYear)));
            } else {
                const days = range === "7d" ? 7 : (range === "90d" ? 90 : 30);
                const startDate = subtractDays(payload.today, days - 1);
                response = await fetch(
                    "/api/dashboard/daily?startDate=" + encodeURIComponent(startDate) +
                    "&endDate=" + encodeURIComponent(payload.today)
                );
            }

            if (!response.ok) {
                throw new Error("Không tải được dữ liệu doanh thu");
            }

            const data = await response.json();
            renderRevenueChart(range, data);
        } catch (error) {
            console.error("Không tải được dữ liệu doanh thu", error);
            setText("revenue-summary-text", "Không tải được dữ liệu doanh thu. Vui lòng thử lại.");
            setText("revenue-highlight-total", "--");
            setText("revenue-highlight-points", "--");
            setText("revenue-highlight-avg", "--");
        }
    }

    function renderRevenueChart(range, data) {
        const labels = data.map(function (item) { return item.label; });
        const values = data.map(function (item) { return toNumber(item.totalRevenue); });
        const totalRevenue = sum(values);
        const averageRevenue = values.length ? totalRevenue / values.length : 0;
        const bestIndex = findMaxIndex(values);
        const bestLabel = bestIndex >= 0 ? labels[bestIndex] : "Chưa có dữ liệu";
        const bestValue = bestIndex >= 0 ? values[bestIndex] : 0;

        upsertChart("revenue-main", document.querySelector("#revenue-chart"), {
            chart: {
                type: "area",
                height: 340,
                toolbar: {
                    show: false
                }
            },
            series: [{
                name: range === "ytd" ? "Doanh thu tháng" : "Doanh thu ngày",
                data: values
            }],
            colors: ["#0ea5e9"],
            stroke: {
                curve: "smooth",
                width: 3
            },
            fill: {
                type: "gradient",
                gradient: {
                    opacityFrom: 0.34,
                    opacityTo: 0.04,
                    stops: [0, 90, 100]
                }
            },
            dataLabels: {
                enabled: false
            },
            xaxis: {
                categories: labels,
                labels: {
                    rotate: -20,
                    style: {
                        colors: "#64748b"
                    }
                }
            },
            yaxis: {
                labels: {
                    formatter: function (value) {
                        return formatCompactCurrency(value);
                    },
                    style: {
                        colors: "#64748b"
                    }
                }
            },
            grid: {
                borderColor: "#e2e8f0",
                strokeDashArray: 4
            },
            tooltip: {
                y: {
                    formatter: function (value) {
                        return formatCurrency(value);
                    }
                }
            }
        });

        const rangeLabel = getRangeLabel(range, labels.length);
        setText("revenue-highlight-total", formatCurrency(totalRevenue));
        setText("revenue-highlight-points", String(labels.length));
        setText("revenue-highlight-avg", formatCurrency(averageRevenue));
        setText(
            "revenue-summary-text",
            rangeLabel + ". Đỉnh gần nhất nằm ở " + bestLabel + " với " + formatCurrency(bestValue) + "."
        );
    }
    function renderMarketShareChart() {
        const items = payload.marketShareData || [];
        const labels = items.map(function (item) { return fallbackText(item.name, "Chưa có dữ liệu"); });
        const series = items.map(function (item) { return toNumber(item.marketShare); });
        const revenues = items.map(function (item) { return toNumber(item.categoryRevenue); });
        const dominantIndex = findMaxIndex(revenues);
        const dominantLabel = dominantIndex >= 0 ? labels[dominantIndex] : "Chưa có dữ liệu";
        const dominantShare = dominantIndex >= 0 ? series[dominantIndex] : 0;
        const dominantRevenue = dominantIndex >= 0 ? revenues[dominantIndex] : 0;

        upsertChart("market-share", document.querySelector("#market-share-chart"), {
            chart: {
                type: "donut",
                height: 320
            },
            series: series,
            labels: labels,
            colors: ["#0ea5e9", "#14b8a6", "#f59e0b", "#f97316", "#64748b", "#8b5cf6"],
            dataLabels: {
                formatter: function (value) {
                    return value.toFixed(1) + "%";
                }
            },
            legend: {
                position: "bottom"
            },
            plotOptions: {
                pie: {
                    donut: {
                        size: "58%"
                    }
                }
            },
            tooltip: {
                y: {
                    formatter: function (value, context) {
                        return value.toFixed(1) + "% • " + formatCurrency(revenues[context.seriesIndex]);
                    }
                }
            }
        });

        setText(
            "market-share-summary",
            dominantLabel + " đang dẫn đầu với " + dominantShare.toFixed(1) + "% doanh thu, tương ứng " + formatCurrency(dominantRevenue) + "."
        );
    }

    function renderOrderStatusChart() {
        const items = payload.orderStatusData || [];
        const labels = items.map(function (item) { return fallbackText(item.status, "Không xác định"); });
        const orders = items.map(function (item) { return toNumber(item.totalOrders); });
        const revenues = items.map(function (item) { return toNumber(item.totalRevenue); });
        const totalOrders = sum(orders);
        const dominantIndex = findMaxIndex(orders);
        const completedIndex = labels.indexOf("Hoàn tất");
        const completedOrders = completedIndex >= 0 ? orders[completedIndex] : 0;
        const completedRate = totalOrders ? (completedOrders * 100 / totalOrders) : 0;

        upsertChart("order-status", document.querySelector("#order-status-chart"), {
            chart: {
                type: "bar",
                height: 320,
                toolbar: {
                    show: false
                }
            },
            series: [{
                name: "Số đơn",
                data: orders
            }],
            xaxis: {
                categories: labels,
                labels: {
                    style: {
                        colors: "#64748b"
                    }
                }
            },
            plotOptions: {
                bar: {
                    horizontal: true,
                    distributed: true,
                    borderRadius: 8,
                    barHeight: "60%"
                }
            },
            colors: ["#14b8a6", "#38bdf8", "#3b82f6", "#f59e0b", "#ef4444", "#64748b"],
            dataLabels: {
                enabled: true
            },
            grid: {
                borderColor: "#e2e8f0",
                strokeDashArray: 4
            },
            legend: {
                show: false
            },
            tooltip: {
                y: {
                    formatter: function (value, context) {
                        return value + " đơn • " + formatCurrency(revenues[context.dataPointIndex]);
                    }
                }
            }
        });

        setText(
            "order-status-summary",
            (dominantIndex >= 0 ? labels[dominantIndex] : "Chưa có dữ liệu") +
            " là cụm lớn nhất. Tỷ lệ hoàn tất hiện tại là " + formatPercent(completedRate) + "."
        );
    }

    function renderPaymentMethodChart() {
        const items = payload.paymentMethodData || [];
        const labels = items.map(function (item) { return fallbackText(item.paymentMethod, "Không xác định"); });
        const revenues = items.map(function (item) { return toNumber(item.totalRevenue); });
        const orders = items.map(function (item) { return toNumber(item.totalOrders); });
        const totalRevenue = sum(revenues);
        const shares = revenues.map(function (value) {
            return totalRevenue ? value * 100 / totalRevenue : 0;
        });
        const dominantIndex = findMaxIndex(revenues);

        upsertChart("payment-method", document.querySelector("#payment-method-chart"), {
            chart: {
                type: "radialBar",
                height: 320
            },
            series: shares,
            labels: labels,
            colors: ["#2563eb", "#0f766e", "#f59e0b", "#ef4444", "#8b5cf6"],
            plotOptions: {
                radialBar: {
                    hollow: {
                        size: "28%"
                    },
                    dataLabels: {
                        name: {
                            fontSize: "13px"
                        },
                        value: {
                            fontSize: "18px",
                            formatter: function (value) {
                                return Number(value).toFixed(1) + "%";
                            }
                        },
                        total: {
                            show: true,
                            label: "Doanh thu",
                            formatter: function () {
                                return formatCompactCurrency(totalRevenue);
                            }
                        }
                    }
                }
            },
            legend: {
                position: "bottom"
            },
            tooltip: {
                y: {
                    formatter: function (value, context) {
                        return value.toFixed(1) + "% • " + formatCurrency(revenues[context.seriesIndex]) +
                            " • " + formatNumber(orders[context.seriesIndex]) + " đơn";
                    }
                }
            }
        });

        setText(
            "payment-method-summary",
            (dominantIndex >= 0 ? labels[dominantIndex] : "Chưa có dữ liệu") +
            " đang mang về tỷ trọng lớn nhất với " +
            (dominantIndex >= 0 ? formatPercent(shares[dominantIndex]) : "0%") + "."
        );
    }

    function renderCustomerSegmentChart() {
        const items = payload.customerSegmentData || [];
        const labels = items.map(function (item) { return item.label; });
        const newCustomers = items.map(function (item) { return toNumber(item.newCustomers); });
        const returningCustomers = items.map(function (item) { return toNumber(item.returningCustomers); });
        const latestIndex = labels.length - 1;
        const latestLabel = latestIndex >= 0 ? labels[latestIndex] : "Chưa có dữ liệu";
        const activeCustomers = latestIndex >= 0 ? newCustomers[latestIndex] + returningCustomers[latestIndex] : 0;
        const repeatRate = activeCustomers ? (returningCustomers[latestIndex] * 100 / activeCustomers) : 0;

        upsertChart("customer-segment", document.querySelector("#customer-segment-chart"), {
            chart: {
                type: "bar",
                stacked: true,
                height: 320,
                toolbar: {
                    show: false
                }
            },
            series: [
                {
                    name: "Khách mới",
                    data: newCustomers
                },
                {
                    name: "Khách quay lại",
                    data: returningCustomers
                }
            ],
            colors: ["#38bdf8", "#14b8a6"],
            xaxis: {
                categories: labels,
                labels: {
                    style: {
                        colors: "#64748b"
                    }
                }
            },
            plotOptions: {
                bar: {
                    borderRadius: 6,
                    columnWidth: "46%"
                }
            },
            legend: {
                position: "bottom"
            },
            grid: {
                borderColor: "#e2e8f0",
                strokeDashArray: 4
            },
            tooltip: {
                y: {
                    formatter: function (value) {
                        return formatNumber(value) + " khách";
                    }
                }
            }
        });

        setText(
            "customer-segment-summary",
            "Tại " + latestLabel + ", khách quay lại chiếm " + formatPercent(repeatRate) +
            " trên tổng khách mua trong tháng."
        );
    }

    function renderMonthlyOrderChart() {
        const items = payload.monthlyOrderInsightData || [];
        const labels = items.map(function (item) { return item.label; });
        const totalOrders = items.map(function (item) { return toNumber(item.totalOrders); });
        const averageOrderValue = items.map(function (item) { return toNumber(item.averageOrderValue); });
        const totalRevenue = items.map(function (item) { return toNumber(item.totalRevenue); });
        const latestIndex = labels.length - 1;

        upsertChart("monthly-orders", document.querySelector("#monthly-order-chart"), {
            chart: {
                height: 320,
                type: "line",
                stacked: false,
                toolbar: {
                    show: false
                }
            },
            series: [
                {
                    name: "Số đơn",
                    type: "column",
                    data: totalOrders
                },
                {
                    name: "Giá trị đơn TB",
                    type: "line",
                    data: averageOrderValue
                }
            ],
            colors: ["#2563eb", "#f97316"],
            stroke: {
                width: [0, 4],
                curve: "smooth"
            },
            plotOptions: {
                bar: {
                    borderRadius: 6,
                    columnWidth: "42%"
                }
            },
            xaxis: {
                categories: labels,
                labels: {
                    style: {
                        colors: "#64748b"
                    }
                }
            },
            yaxis: [
                {
                    title: {
                        text: "Số đơn"
                    }
                },
                {
                    opposite: true,
                    title: {
                        text: "Giá trị đơn TB"
                    },
                    labels: {
                        formatter: function (value) {
                            return formatCompactCurrency(value);
                        }
                    }
                }
            ],
            grid: {
                borderColor: "#e2e8f0",
                strokeDashArray: 4
            },
            tooltip: {
                shared: true,
                intersect: false,
                y: [
                    {
                        formatter: function (value) {
                            return formatNumber(value) + " đơn";
                        }
                    },
                    {
                        formatter: function (value) {
                            return formatCurrency(value);
                        }
                    }
                ]
            }
        });

        setText(
            "monthly-order-summary",
            latestIndex >= 0
                ? labels[latestIndex] + " tạo " + formatNumber(totalOrders[latestIndex]) +
                    " đơn, doanh thu " + formatCurrency(totalRevenue[latestIndex]) +
                    ", giá trị đơn TB " + formatCurrency(averageOrderValue[latestIndex]) + "."
                : "Chưa có dữ liệu."
        );
    }

    function renderDecisionList() {
        const container = document.getElementById("decision-list");
        if (!container) {
            return;
        }

        const snapshot = payload.snapshot || {};
        const items = [];

        if (toNumber(snapshot.waitingOrders) > 0) {
            items.push({
                icon: "fas fa-clipboard-check",
                title: "Ưu tiên xử lý hàng chờ xác nhận",
                text: formatNumber(snapshot.waitingOrders) + " đơn đang nằm ở hàng chờ đầu vào, chiếm " + formatPercent(snapshot.waitingRate) + ".",
                href: "/admin/confirm-order?page=1",
                action: "Mở danh sách chờ"
            });
        }

        if (toNumber(snapshot.cancellationRate) >= 8) {
            items.push({
                icon: "fas fa-triangle-exclamation",
                title: "Theo dõi sát tỷ lệ hủy hoặc từ chối",
                text: "Tỷ lệ hủy đang ở " + formatPercent(snapshot.cancellationRate) + ", nên rà lại nguồn khách và quy trình gọi xác nhận.",
                href: "/admin/order?page=1",
                action: "Đi tới đơn hàng"
            });
        }

        if (fallbackText(snapshot.leadingPaymentMethod, "").toUpperCase() === "COD" && toNumber(snapshot.leadingPaymentShare) >= 55) {
            items.push({
                icon: "fas fa-wallet",
                title: "Doanh thu còn phụ thuộc mạnh vào COD",
                text: "Kênh " + fallbackText(snapshot.leadingPaymentMethod, "COD") + " đang chiếm " + formatPercent(snapshot.leadingPaymentShare) + ".",
                href: "/admin/month/" + payload.currentMonth + "/" + payload.currentYear,
                action: "Mở báo cáo tháng"
            });
        }

        if (toNumber(snapshot.returningCustomerRate) < 35) {
            items.push({
                icon: "fas fa-user-rotate",
                title: "Khách quay lại dưới ngưỡng kỳ vọng",
                text: "Khách quay lại mới đạt " + formatPercent(snapshot.returningCustomerRate) + " ở kỳ gần nhất.",
                href: "/admin/user?page=1",
                action: "Xem khách hàng"
            });
        }

        if (!items.length) {
            items.push({
                icon: "fas fa-circle-check",
                title: "Sức khỏe vận hành đang ổn định",
                text: "Các chỉ số chính chưa vượt ngưỡng cảnh báo. Có thể tiếp tục phân tích sâu theo danh mục hoặc nhóm SKU dẫn đầu.",
                href: "#product-ranking",
                action: "Xem top sản phẩm"
            });
        }

        container.innerHTML = items.map(function (item) {
            return (
                "<li class=\"bi-list-item\">" +
                    "<span class=\"bi-list-icon\"><i class=\"" + escapeHtml(item.icon) + "\"></i></span>" +
                    "<div>" +
                        "<p class=\"bi-list-title\">" + escapeHtml(item.title) + "</p>" +
                        "<span class=\"bi-list-text\">" + escapeHtml(item.text) + "</span>" +
                        "<a class=\"bi-list-link\" href=\"" + escapeHtml(item.href) + "\">" +
                            escapeHtml(item.action) + " <i class=\"fas fa-arrow-right\"></i>" +
                        "</a>" +
                    "</div>" +
                "</li>"
            );
        }).join("");
    }

    function renderWatchList() {
        const container = document.getElementById("watch-list");
        if (!container) {
            return;
        }

        const snapshot = payload.snapshot || {};
        const items = [
            {
                title: "Danh mục dẫn đầu",
                text: fallbackText(snapshot.leadingCategory, "Chưa có dữ liệu"),
                value: formatPercent(snapshot.leadingCategoryShare)
            },
            {
                title: "Kênh thanh toán chính",
                text: fallbackText(snapshot.leadingPaymentMethod, "Chưa có dữ liệu"),
                value: formatPercent(snapshot.leadingPaymentShare)
            },
            {
                title: "Doanh thu tháng gần nhất",
                text: fallbackText(snapshot.latestMonthLabel, "Chưa có dữ liệu"),
                value: formatCompactCurrency(snapshot.latestMonthRevenue)
            },
            {
                title: "Rủi ro hủy đơn",
                text: "Hủy + từ chối",
                value: formatPercent(snapshot.cancellationRate)
            }
        ];

        container.innerHTML = items.map(function (item) {
            return (
                "<li class=\"bi-list-item\">" +
                    "<div class=\"bi-watch-copy\">" +
                        "<p class=\"bi-list-title\">" + escapeHtml(item.title) + "</p>" +
                        "<span class=\"bi-list-text\">" + escapeHtml(item.text) + "</span>" +
                    "</div>" +
                    "<span class=\"bi-watch-value\">" + escapeHtml(item.value) + "</span>" +
                "</li>"
            );
        }).join("");
    }

    function bindProductOrderButtons() {
        document.querySelectorAll("[data-product-order]").forEach(function (button) {
            button.addEventListener("click", function () {
                const order = button.getAttribute("data-product-order");
                if (!order) {
                    return;
                }
                loadTopProducts(order);
            });
        });
    }

    async function loadTopProducts(order) {
        state.currentProductOrder = order;
        setActiveButton("[data-product-order]", order);

        try {
            const response = await fetch("/top-products?orderBy=" + encodeURIComponent(order));
            if (!response.ok) {
                throw new Error("Không tải được danh sách sản phẩm xếp hạng");
            }

            const products = await response.json();
            const tableBody = document.querySelector("#datatablesSimple tbody");
            if (!tableBody) {
                return;
            }

            if (state.dataTable && typeof state.dataTable.destroy === "function") {
                state.dataTable.destroy();
                state.dataTable = null;
            }

            tableBody.innerHTML = "";

            if (!products.length) {
                tableBody.innerHTML = "<tr><td colspan=\"5\">Chưa có dữ liệu sản phẩm.</td></tr>";
                setText("product-ranking-summary", "Không có dữ liệu sản phẩm để xếp hạng.");
                return;
            }

            products.forEach(function (product) {
                const row = tableBody.insertRow();
                row.insertCell(0).textContent = product.productId;
                row.insertCell(1).textContent = product.name;
                row.insertCell(2).textContent = product.categoryName;
                row.insertCell(3).textContent = formatCurrency(product.price);
                row.insertCell(4).textContent = formatNumber(product.totalSales);
            });

            if (window.simpleDatatables && typeof window.simpleDatatables.DataTable === "function") {
                state.dataTable = new window.simpleDatatables.DataTable("#datatablesSimple", {
                    labels: {
                        placeholder: "Tìm kiếm...",
                        perPage: "Số dòng mỗi trang",
                        info: "Hiển thị {start} đến {end} trong tổng {rows} dòng"
                    }
                });
            }

            const headlineProduct = products[0];
            setText(
                "product-ranking-summary",
                (order === "DESC" ? "SKU dẫn đầu hiện là " : "SKU bán chậm nhất hiện là ") +
                headlineProduct.name + " với " + formatNumber(headlineProduct.totalSales) + " lượt bán."
            );
        } catch (error) {
            console.error("Không tải được bảng xếp hạng sản phẩm", error);
            setText("product-ranking-summary", "Không tải được bảng xếp hạng sản phẩm.");
        }
    }
    function bindCommandBar() {
        const input = document.getElementById("dashboard-search");
        const status = document.getElementById("dashboard-search-status");
        const sections = Array.from(document.querySelectorAll(".searchable-section"));

        if (!input || !status || !sections.length) {
            return;
        }

        function updateSearch(shouldScroll) {
            const term = input.value.trim().toLowerCase();

            if (!term) {
                sections.forEach(function (section) {
                    section.classList.remove("is-dimmed", "is-match");
                });
                status.textContent = "Tìm theo tên biểu đồ, loại nhận định, báo cáo hoặc nghiệp vụ quản trị.";
                return;
            }

            const matches = sections.filter(function (section) {
                const haystack = ((section.getAttribute("data-search") || "") + " " + section.textContent).toLowerCase();
                return haystack.indexOf(term) !== -1;
            });

            sections.forEach(function (section) {
                const isMatch = matches.indexOf(section) !== -1;
                section.classList.toggle("is-match", isMatch);
                section.classList.toggle("is-dimmed", !isMatch);
            });

            status.textContent = "Tìm thấy " + matches.length + " khu vực phù hợp cho \"" + input.value.trim() + "\".";

            if (shouldScroll && matches.length) {
                matches[0].scrollIntoView({ behavior: "smooth", block: "start" });
            }
        }

        input.addEventListener("input", function () {
            updateSearch(false);
        });

        input.addEventListener("keydown", function (event) {
            if (event.key === "Enter") {
                event.preventDefault();
                updateSearch(true);
            }

            if (event.key === "Escape") {
                input.value = "";
                updateSearch(false);
            }
        });
    }

    function bindFocusMode() {
        const button = document.getElementById("dashboard-focus-toggle");
        if (!button) {
            return;
        }

        button.addEventListener("click", function () {
            const enabled = document.body.classList.toggle("bi-focus-mode");
            button.classList.toggle("is-active", enabled);
            button.querySelector(".bi-focus-label").textContent = enabled ? "Thoát chế độ tập trung" : "Chế độ tập trung";
        });
    }

    function bindRefreshButton() {
        const button = document.getElementById("dashboard-refresh");
        if (!button) {
            return;
        }

        button.addEventListener("click", async function () {
            renderSparklines();
            renderMarketShareChart();
            renderOrderStatusChart();
            renderPaymentMethodChart();
            renderCustomerSegmentChart();
            renderMonthlyOrderChart();
            renderDecisionList();
            renderWatchList();
            await loadRevenueWindow(state.currentRevenueMode);
            await loadTopProducts(state.currentProductOrder);
            notify("Đã làm mới bảng điều khiển.", "success");
        });
    }

    function bindExportButton() {
        const button = document.getElementById("dashboard-export");
        if (!button) {
            return;
        }

        button.addEventListener("click", function () {
            downloadPdf();
        });
    }

    async function downloadPdf() {
        try {
            const response = await fetch("/admin/export", {
                method: "GET",
                headers: {
                    Accept: "application/pdf"
                }
            });

            if (!response.ok) {
                throw new Error("Không tải được báo cáo");
            }

            const blob = await response.blob();
            const url = window.URL.createObjectURL(blob);
            const link = document.createElement("a");
            link.href = url;
            link.download = "admin-dashboard-report.pdf";
            document.body.appendChild(link);
            link.click();
            link.remove();
            window.URL.revokeObjectURL(url);
            notify("Đã tạo file PDF tổng hợp.", "success");
        } catch (error) {
            console.error("Không xuất được báo cáo", error);
            notify("Không tải được PDF. Vui lòng thử lại.", "error");
        }
    }

    function upsertChart(key, target, options) {
        if (!target || !window.ApexCharts) {
            return;
        }

        if (state.charts[key]) {
            state.charts[key].destroy();
        }

        state.charts[key] = new window.ApexCharts(target, options);
        state.charts[key].render();
    }

    function notify(message, type) {
        if (typeof window.showAdminToast === "function") {
            window.showAdminToast(message, type);
            return;
        }
        console.log(message);
    }

    function setActiveButton(selector, value) {
        document.querySelectorAll(selector).forEach(function (button) {
            const attributeName = selector === "[data-range]" ? "data-range" : "data-product-order";
            const isActive = button.getAttribute(attributeName) === value;
            button.classList.toggle("is-active", isActive);
        });
    }

    function setText(id, value) {
        const element = document.getElementById(id);
        if (element) {
            element.textContent = value;
        }
    }

    function subtractDays(dateString, days) {
        const date = parseLocalDate(dateString);
        date.setDate(date.getDate() - days);
        return formatDate(date);
    }

    function parseLocalDate(dateString) {
        const parts = String(dateString || "").split("-").map(Number);
        return new Date(parts[0], (parts[1] || 1) - 1, parts[2] || 1);
    }

    function formatDate(date) {
        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, "0");
        const day = String(date.getDate()).padStart(2, "0");
        return year + "-" + month + "-" + day;
    }

    function getRangeLabel(range, points) {
        if (range === "7d") {
            return "Khung 7 ngày gần nhất có " + points + " mốc theo dõi";
        }
        if (range === "90d") {
            return "Khung 90 ngày gần nhất có " + points + " mốc theo dõi";
        }
        if (range === "ytd") {
            return "Doanh thu từ đầu năm đến nay đang được gom theo tháng";
        }
        return "Khung 30 ngày gần nhất có " + points + " mốc theo dõi";
    }

    function formatCurrency(value) {
        return new Intl.NumberFormat("vi-VN", {
            style: "currency",
            currency: "VND",
            maximumFractionDigits: 0
        }).format(toNumber(value));
    }

    function formatCompactCurrency(value) {
        return new Intl.NumberFormat("vi-VN", {
            notation: "compact",
            maximumFractionDigits: 1
        }).format(toNumber(value));
    }

    function formatPercent(value) {
        return Number(toNumber(value)).toFixed(1) + "%";
    }

    function formatNumber(value) {
        return new Intl.NumberFormat("vi-VN").format(toNumber(value));
    }

    function sum(values) {
        return values.reduce(function (total, item) {
            return total + toNumber(item);
        }, 0);
    }

    function toNumber(value) {
        const number = Number(value);
        return Number.isFinite(number) ? number : 0;
    }

    function findMaxIndex(values) {
        if (!values.length) {
            return -1;
        }

        let maxIndex = 0;
        values.forEach(function (value, index) {
            if (value > values[maxIndex]) {
                maxIndex = index;
            }
        });
        return maxIndex;
    }

    function fallbackText(value, fallback) {
        return value == null || value === "" ? fallback : String(value);
    }

    function escapeHtml(text) {
        return String(text)
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#39;");
    }
})();
