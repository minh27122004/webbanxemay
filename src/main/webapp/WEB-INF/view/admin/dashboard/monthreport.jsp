<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="DACN - Dự án shop" />
    <meta name="author" content="DACN" />
    <title>Web bán xe máy - Admin</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/4.1.0/apexcharts.min.js"></script>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />
</head>

<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp" />
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp" />
        <main>
            <div class="container-fluid px-4">
                <h1 class="h3 mb-4 text-gray-800">Thống kê tháng ${month} - ${year}</h1>
                <script src="https://jsuites.net/v5/jsuites.js"></script>
                <link rel="stylesheet" href="https://jsuites.net/v5/jsuites.css" type="text/css" />

                <input id='calendar' style="width: 150px;border-radius: 10px; padding: 10px;border: 1px solid #ccc; font-size: 16px;"/>
                <div id='log'></div>

                <script>

                    // Bật bộ chọn năm và tháng
                    jSuites.calendar(document.getElementById('calendar'), {
                        type: 'year-month-picker',
                        format: 'YYYY-MM',
                        placeholder: 'Chọn tháng',
                        onchange: function(instance, value) {
                            if (!value) {
                                document.getElementById('log').innerText = 'Không đọc được tháng.';
                                return;
                            }

                            const parts = String(value).split('-');
                            const year = Number(parts[0]);
                            const month = Number(parts[1]);

                            if (!year || !month || month < 1 || month > 12) {
                                document.getElementById('log').innerText = 'Không đọc được tháng: ' + value;
                                return;
                            }

                            window.location.href = '/admin/month/' + month + '/' + year;
                        }
                    });
                </script>
                <ol class="breadcrumb mb-4">

                </ol>
                <div class="row">
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-success shadow h-100 py-2 admin-stat-card">
                            <div class="card-body font-weight-bold2 d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="text-uppercase">Doanh thu</div>
                                    <div class="font-weight-bold">${totalRevenue}</div>
                                </div>
                                <span class="material-symbols-outlined text-success icon-large">payments</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-primary shadow h-100 py-2 admin-stat-card">
                            <div class="card-body font-weight-bold2 d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="text-uppercase">Khách hàng mới</div>
                                    <div class="font-weight-bold">${totalCustomer}</div>
                                </div>
                                <span class="material-symbols-outlined text-primary icon-large">group</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-warning shadow h-100 py-2 admin-stat-card">
                            <div class="card-body font-weight-bold2 d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="text-uppercase">Đơn hàng</div>
                                    <div class="font-weight-bold">${totalBill}</div>
                                </div>
                                <span class="material-symbols-outlined text-warning icon-large">receipt_long</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-danger shadow h-100 py-2 admin-stat-card">
                            <div class="card-body font-weight-bold2 d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="text-uppercase">Sản phẩm mới</div>
                                    <div class="font-weight-bold">${totalProduct}</div>
                                </div>
                                <span class="material-symbols-outlined text-danger icon-large">inventory_2</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-xl-6">
                        <div class="card shadow mb-4">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <div>
                                    <i class="fas fa-chart-area me-1"></i>
                                    Thống kê doanh thu
                                </div>
                            </div>
                            <div class="card-body">
                                <div id="chart-areamonth"></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-6">
                        <div class="card shadow mb-4">
                            <div class="card-header">
                                <i class="fas fa-chart-bar me-1"></i>
                                Thị phần các nhãn hàng
                            </div>
                            <div class="card-body">
                                <div id="pie-chart"></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="card shadow mb-4">
                            <div class="card-header">
                                <i class="fas fa-table me-1"></i>
                                Top sản phẩm
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="datatablemonth" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Mã sản phẩm</th>
                                            <th>Tên</th>
                                            <th>Nhà sản xuất</th>
                                            <th>Giá</th>
                                            <th>Doanh số</th>
                                        </tr>
                                        </thead>
                                        <tbody></tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="card shadow mb-4">
                    <div class="card-header py-3">
                        <h6 class="m-0 font-weight-bold text-primary">Xuất PDF</h6>
                    </div>
                    <div class="card-body">
                        <button class="btn btn-primary" onclick="downloadPdfMonth(${month},${year})">
                            <i class="fas fa-download fa-sm text-white-50"></i> Tải xuống
                        </button>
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
<script src="/js/monthpicker.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.8.0/Chart.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/umd/simple-datatables.min.js" crossorigin="anonymous"></script>



<script>
    // Parse data passed from the server
    const pieChartDataC = {
        series: [],
        labels: []
    };

    // Format data for ApexCharts
    <c:forEach var="datapie" items="${pieChartData}">
    pieChartDataC.series.push(${datapie.marketShare});
    pieChartDataC.labels.push("${datapie.name}");
    </c:forEach>;

    // Vẽ biểu đồ tròn
    const options2 = {
        chart: {
            type: 'pie',
            height: 358
        },
        series: pieChartDataC.series,
        labels: pieChartDataC.labels,
    };

    const chart2 = new ApexCharts(document.querySelector("#pie-chart"), options2);
    chart2.render();
</script>

<script>
    let dataTableMonth; // Global variable to hold the DataTable instance

    async function loadDataMonth(month, year, orderBy = 'DESC') {
        try {
            const response = await fetch(`/admin/month/top-products?month=`+month+`&year=`+year+`&orderBy=` + orderBy);
            const data = await response.json();

            const products = data;

            const tableBody = document.querySelector("#datatablemonth tbody");
            tableBody.innerHTML = ""; // Clear existing rows

            // Populate the table
            products.forEach(product => {
                const row = tableBody.insertRow(); // Create a new row

                // Add cells to the row
                const cellId = row.insertCell(0);
                const cellName = row.insertCell(1);
                const cellCategory = row.insertCell(2);
                const cellPrice = row.insertCell(3);
                const cellSales = row.insertCell(4);

                // Fill the cells with data
                cellId.textContent = product.productId;
                cellName.textContent = product.name;
                cellCategory.textContent = product.categoryName;
                cellPrice.textContent = new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(product.price);
                cellSales.textContent = product.totalSales;
            });

            // Initialize or refresh Simple-DataTables
            if (dataTableMonth) {
                // If already initialized, refresh it
                dataTableMonth.refresh();
            } else {
                // Initialize the DataTable
                dataTableMonth = new simpleDatatables.DataTable("#datatablemonth", {
                    labels: {
                        placeholder: "Tìm kiếm...", // Custom placeholder text
                        perPage: "Số lượng hiển thị trên một trang", // Customize "entries per page"
                        info: "Hiển thị {start} đến {end} trong tổng số {rows} mục"
                    }
                });
            }
        } catch (error) {
            console.error("Lỗi tải dữ liệu:", error);
        }
    }

    // Tải dữ liệu mặc định khi mở trang
    document.addEventListener("DOMContentLoaded", () => {
        loadDataMonth(${month},${year},"DESC");
    });
</script>
<script>
    async function downloadPdfMonth(month, year) {
        try {
            const urlmonth = '/admin/month/export/'+month+"/"+year;
            const response = await fetch(urlmonth, {
                method: 'GET',
                headers: {
                    'Accept': 'application/pdf'
                }
            });

            if (!response.ok) {
                throw new Error('Không tải được PDF');
            }

            // Chuyển phản hồi thành Blob
            const blob = await response.blob();

            // Tạo URL tạm cho Blob
            const url = window.URL.createObjectURL(blob);

            // Tạo thẻ liên kết tạm
            const a = document.createElement('a');
            a.href = url;
            a.download = 'products.pdf'; // Đặt tên file
            document.body.appendChild(a);
            a.click(); // Trigger the download
            a.remove(); // Remove the link from the DOM

            // Thu hồi URL tạm
            window.URL.revokeObjectURL(url);
        } catch (error) {
            console.error('Error downloading the PDF:', error);
            showAdminToast('Không tải được PDF. Vui lòng thử lại.', 'error');
        }
    }
</script>


<script>
    const chartDatam = {
        xAxis: [],
        yAxis: []
    };

    // Function to load data with a dynamic month
    async function fetchRevenueMonth(month) {
        let url = '/revenue2';
        if (month) {
            url += `?month=`+month;
        } else {
            throw new Error('Month must be provided');
        }

        try {
            const response = await fetch(url);
            if (!response.ok) {
                throw new Error('Network response was not ok');
            }
            const datarevenue = await response.json();

            // Gán dữ liệu đã tải vào chartData
            chartDatam.xAxis = datarevenue.map(revenue => revenue.label);
            chartDatam.yAxis = datarevenue.map(revenue => revenue.totalRevenue);

            // Cấu hình và vẽ biểu đồ ApexCharts
            var options1m = {
                chart: {
                    id: "chart2",
                    type: "area",
                    height: 350,
                    foreColor: "#000000",
                    toolbar: {
                        autoSelected: "pan",
                        show: false
                    }
                },
                colors: ["#00BAEC"],
                stroke: {
                    width: 3
                },
                grid: {
                    borderColor: "#555",
                    clipMarkers: false,
                    yaxis: {
                        lines: {
                            show: false
                        }
                    }
                },
                dataLabels: {
                    enabled: false
                },
                fill: {
                    gradient: {
                        enabled: true,
                        opacityFrom: 0.55,
                        opacityTo: 0
                    }
                },
                markers: {
                    size: 5,
                    colors: ["#000524"],
                    strokeColor: "#00BAEC",
                    strokeWidth: 3
                },
                series: [
                    {
                        data: chartDatam.yAxis
                    }
                ],
                tooltip: {
                    theme: "dark"
                },
                xaxis: {
                    type: "datetime",
                    categories: chartDatam.xAxis
                },
                yaxis: {
                    min: 0,
                    tickAmount: 4
                }
            };

            var chart1m = new ApexCharts(document.querySelector("#chart-areamonth"), options1m);

            chart1m.render();
        } catch (error) {
            console.error("Lỗi tải dữ liệu doanh thu:", error);
        } finally {
            // Reset the URL
            url = '/revenue';
        }
    }

    // Tải dữ liệu mặc định khi mở trang
    document.addEventListener("DOMContentLoaded", () => {
        fetchRevenueMonth('${month}'); // Call the function with the default start date
    });
</script>


</body>

</html>

