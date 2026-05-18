<%@ page import="java.time.LocalDate" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<ul class="navbar-nav bg-gradient-primary sidebar sidebar-dark accordion admin-sidebar" id="accordionSidebar">
    <a class="sidebar-brand d-flex align-items-center justify-content-center" href="/admin">
        <div class="sidebar-brand-icon rotate-n-15">
            <i class="fas fa-couch" aria-hidden="true"></i>
        </div>
        <div class="sidebar-brand-text mx-3">Web bán xe máy <sup>Admin</sup></div>
    </a>

    <hr class="sidebar-divider my-0">

    <li class="nav-item">
        <a class="nav-link" href="/admin">
            <i class="fas fa-fw fa-tachometer-alt" aria-hidden="true"></i>
            <span>Tổng quan</span>
        </a>
    </li>

    <hr class="sidebar-divider">

    <div class="sidebar-heading">Thống kê</div>

    <li class="nav-item">
        <a class="nav-link collapsed" href="#" data-toggle="collapse" data-target="#collapseReports"
           aria-expanded="true" aria-controls="collapseReports">
            <i class="fas fa-fw fa-chart-line" aria-hidden="true"></i>
            <span>Báo cáo</span>
        </a>
        <div id="collapseReports" class="collapse" aria-labelledby="headingReports" data-parent="#accordionSidebar">
            <div class="bg-white py-2 collapse-inner rounded">
                <h6 class="collapse-header">Thời gian</h6>
                <a class="collapse-item" href="/admin">Tổng quan</a>
                <a class="collapse-item" href="/admin/month/<%=LocalDate.now().getMonth().getValue()+""%>/<%=LocalDate.now().getYear()+""%>">Theo tháng</a>
                <a class="collapse-item" href="/admin/day/<%=LocalDate.now()+""%>">Theo ngày</a>
            </div>
        </div>
    </li>

    <hr class="sidebar-divider">

    <div class="sidebar-heading">Quản lý</div>

    <li class="nav-item">
        <a class="nav-link" href="/admin/user">
            <i class="fas fa-fw fa-users" aria-hidden="true"></i>
            <span>Khách hàng</span>
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="/admin/category">
            <i class="fas fa-fw fa-layer-group" aria-hidden="true"></i>
            <span>Danh mục sản phẩm</span>
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="/admin/product">
            <i class="fas fa-fw fa-couch" aria-hidden="true"></i>
            <span>Sản phẩm</span>
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="/admin/inventory">
            <i class="fas fa-fw fa-warehouse" aria-hidden="true"></i>
            <span>Kho hàng</span>
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="/admin/supplier">
            <i class="fas fa-fw fa-truck-loading" aria-hidden="true"></i>
            <span>Nhà cung cấp</span>
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="/admin/brand">
            <i class="fas fa-fw fa-tags" aria-hidden="true"></i>
            <span>Thương hiệu</span>
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link collapsed" href="#" data-toggle="collapse" data-target="#collapseOrders"
           aria-expanded="true" aria-controls="collapseOrders">
            <i class="fas fa-fw fa-receipt" aria-hidden="true"></i>
            <span>Đơn hàng</span>
        </a>
        <div id="collapseOrders" class="collapse" aria-labelledby="headingOrders" data-parent="#accordionSidebar">
            <div class="bg-white py-2 collapse-inner rounded">
                <h6 class="collapse-header">Quản lý đơn</h6>
                <a class="collapse-item" href="/admin/order">Tất cả đơn</a>
                <a class="collapse-item" href="/admin/confirm-order">Xác nhận</a>
            </div>
        </div>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="/admin/content">
            <i class="fas fa-fw fa-photo-video" aria-hidden="true"></i>
            <span>Nội dung</span>
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="/admin/data-jobs">
            <i class="fas fa-fw fa-file-excel" aria-hidden="true"></i>
            <span>Nhập / Xuất dữ liệu</span>
        </a>
    </li>

    <hr class="sidebar-divider d-none d-md-block">

    <div class="text-center d-none d-md-inline">
        <button class="rounded-circle border-0" id="sidebarToggle" type="button" aria-label="Thu gọn menu"></button>
    </div>
</ul>
