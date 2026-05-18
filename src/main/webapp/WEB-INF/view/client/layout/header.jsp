<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<header class="site-header fixed-top">
    <div class="container">
        <nav class="navbar navbar-expand-xl navbar-light site-navbar" aria-label="Điều hướng chính">
            <a href="/" class="navbar-brand brand-lockup site-brand" aria-label="An Tâm Moto">
                <span class="brand-mark">AT</span>
                <span class="brand-copy">
                    <span class="brand-name">An Tâm Moto</span>
                    <span class="brand-tagline">Xe máy chính hãng</span>
                </span>
            </a>

            <button class="navbar-toggler site-menu-toggle" type="button" data-bs-toggle="collapse"
                    data-bs-target="#navbarCollapse" aria-controls="navbarCollapse" aria-expanded="false"
                    aria-label="Mở menu">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse site-nav-panel" id="navbarCollapse">
                <div class="site-nav-primary">
                    <ul class="navbar-nav site-nav-links">
                        <li class="nav-item"><a class="nav-link" href="/">Trang chủ</a></li>
                        <li class="nav-item"><a class="nav-link" href="/products">Xe mới</a></li>
                        <li class="nav-item"><a class="nav-link" href="/showroom">Showroom</a></li>
                    </ul>
                </div>

                <div class="site-nav-utility">
                    <form class="site-search" method="get" action="/products" role="search">
                        <label class="visually-hidden" for="siteSearch">Tìm kiếm xe máy</label>
                        <input id="siteSearch" class="form-control search-input" type="search"
                               placeholder="Tìm Vision, Janus, Winner X..." name="name"
                               aria-label="Tìm kiếm xe máy" value="${searchName}">
                        <button class="btn btn-search" type="submit" aria-label="Tìm kiếm">
                            <i class="fas fa-search" aria-hidden="true"></i>
                        </button>
                    </form>

                    <div class="site-actions">
                        <a href="/showroom" class="btn btn-primary site-consult-btn">Tư vấn mua xe</a>
                        <c:if test="${not empty pageContext.request.userPrincipal}">
                            <a href="/cart" class="cart-link" aria-label="Xem giỏ hàng">
                                <i class="fa fa-shopping-bag" aria-hidden="true"></i>
                                <span class="cart-link-text">Giỏ hàng</span>
                                <span class="cart-count" id="sumCart">${sessionScope.sum}</span>
                            </a>
                            <div class="dropdown account-dropdown">
                                <button class="btn account-toggle dropdown-toggle" type="button" id="dropdownMenuLink"
                                        data-bs-toggle="dropdown" aria-expanded="false">
                                    <i class="fas fa-user-circle" aria-hidden="true"></i>
                                    <span class="account-label">Tài khoản</span>
                                </button>
                                <ul class="dropdown-menu dropdown-menu-end account-menu" aria-labelledby="dropdownMenuLink">
                                    <li class="account-name"><c:out value="${sessionScope.fullname}"/></li>
                                    <li><a class="dropdown-item" href="/client/user">Quản lý tài khoản</a></li>
                                    <li><a class="dropdown-item" href="/order-history">Lịch sử mua hàng</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li>
                                        <form method="post" action="/logout">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                            <button class="dropdown-item" type="submit">Đăng xuất</button>
                                        </form>
                                    </li>
                                </ul>
                            </div>
                        </c:if>
                        <c:if test="${empty pageContext.request.userPrincipal}">
                            <a href="/login" class="a-login btn btn-outline-primary site-login-btn">Đăng nhập</a>
                        </c:if>
                    </div>
                </div>
            </div>
        </nav>
    </div>
</header>
