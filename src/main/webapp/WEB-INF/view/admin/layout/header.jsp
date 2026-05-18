<%@ page import="org.springframework.security.core.Authentication" %>
<%@ page import="org.springframework.security.core.context.SecurityContextHolder" %>
<%@ page import="com.gr25.thinkpro.domain.entity.Customer" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    Authentication auth = SecurityContextHolder.getContext().getAuthentication();
    String userName = "";
    if (auth != null) {
        Object principal = auth.getPrincipal();
        if (principal instanceof Customer) {
            Customer customer = (Customer) principal;
            userName = customer.getName();
        } else if (!"anonymousUser".equals(String.valueOf(principal))) {
            userName = auth.getName();
        }
    }
%>
<nav class="navbar navbar-expand navbar-light bg-white topbar mb-4 static-top shadow admin-topbar">
    <button id="sidebarToggleTop" class="btn btn-link d-md-none rounded-circle mr-3" type="button"
            aria-label="Thu gọn menu">
        <i class="fa fa-bars" aria-hidden="true"></i>
    </button>

    <div class="d-none d-sm-flex mr-auto ml-md-3 my-2 my-md-0 admin-welcome text-truncate">
        Xin chào, <%= userName %>
    </div>

    <ul class="navbar-nav ml-auto">
        <div class="topbar-divider d-none d-sm-block"></div>

        <li class="nav-item dropdown no-arrow">
            <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
               data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" aria-label="Tài khoản quản trị">
                <span class="mr-2 d-none d-lg-inline text-gray-600 small admin-username"><%= userName %></span>
                <i class="fas fa-user-circle fa-lg text-gray-600" aria-hidden="true"></i>
            </a>
            <div class="dropdown-menu dropdown-menu-right shadow animated--grow-in" aria-labelledby="userDropdown">
                <a class="dropdown-item" href="#!">
                    <i class="fas fa-cogs fa-sm fa-fw mr-2 text-gray-400" aria-hidden="true"></i>
                    Cài đặt
                </a>
                <div class="dropdown-divider"></div>
                <form method="post" action="/logout" class="m-0">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <button class="dropdown-item" type="submit">
                        <i class="fas fa-sign-out-alt fa-sm fa-fw mr-2 text-gray-400" aria-hidden="true"></i>
                        Đăng xuất
                    </button>
                </form>
            </div>
        </li>
    </ul>
</nav>
