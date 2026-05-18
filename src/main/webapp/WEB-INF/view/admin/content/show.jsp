<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <title>Quản lý nội dung - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
    <style>
        .status-pill { display: inline-flex; align-items: center; padding: 6px 10px; border-radius: 999px; font-size: .75rem; font-weight: 800; }
        .status-success { background: rgba(28, 200, 138, .14); color: #0f8a5f; }
        .status-muted { background: rgba(90, 92, 105, .14); color: #5a5c69; }
        .content-thumb { width: 96px; height: 54px; object-fit: cover; border-radius: 8px; border: 1px solid #e3e6f0; }
        .content-actions { display: flex; gap: 8px; flex-wrap: wrap; }
        .content-subtext { display: block; color: #858796; font-size: .82rem; margin-top: 4px; }
    </style>
</head>
<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp"/>
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp"/>
            <main>
                <div class="container-fluid px-4">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4 admin-page-toolbar">
                        <div>
                            <h1 class="h3 mb-1 text-gray-800">Nội dung và banner</h1>
                            <p class="mb-0 text-muted">Quản lý banner, trang tĩnh, SEO, publish và FAQ.</p>
                        </div>
                        <div class="content-actions mt-3 mt-sm-0">
                            <a href="/admin/content/banner/create" class="btn btn-primary btn-sm shadow-sm"><i class="fas fa-image fa-sm text-white-50"></i> Tạo banner</a>
                            <a href="/admin/content/page/create" class="btn btn-success btn-sm shadow-sm"><i class="fas fa-file-alt fa-sm text-white-50"></i> Tạo trang</a>
                            <a href="/admin/content/faq/create" class="btn btn-info btn-sm shadow-sm"><i class="fas fa-question-circle fa-sm text-white-50"></i> Tạo FAQ</a>
                        </div>
                    </div>

                    <c:if test="${not empty successMessage}"><div class="alert alert-success">${successMessage}</div></c:if>
                    <c:if test="${not empty errorMessage}"><div class="alert alert-danger">${errorMessage}</div></c:if>

                    <div class="card shadow mb-4 admin-list-card">
                        <div class="card-header py-3 d-sm-flex align-items-center justify-content-between">
                            <h6 class="m-0 font-weight-bold text-primary">Tìm nhanh</h6>
                            <form action="/admin/content" method="get" class="form-inline mt-3 mt-sm-0 admin-search-form">
                                <div class="input-group">
                                    <input type="text" name="keyword" value="${keyword}" class="form-control bg-light border-0 small" placeholder="Banner, slug, tiêu đề, FAQ">
                                    <div class="input-group-append"><button class="btn btn-primary" type="submit"><i class="fas fa-search fa-sm"></i></button></div>
                                </div>
                            </form>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-list-card">
                        <div class="card-header py-3"><h6 class="m-0 font-weight-bold text-primary">Banner</h6></div>
                        <div class="card-body">
                            <c:if test="${empty banners}"><div class="alert alert-info mb-0">Chưa có banner phù hợp.</div></c:if>
                            <c:if test="${not empty banners}">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover banner-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Banner</th>
                                            <th>Vị trí</th>
                                            <th>Lịch / Trạng thái</th>
                                            <th>Audit</th>
                                            <th>Hành động</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${banners}">
                                            <tr>
                                                <td>
                                                    <img src="${item.imageUrl}" alt="${item.title}" class="content-thumb mr-2"/>
                                                    <span class="admin-cell-main">${item.title}</span>
                                                    <span class="content-subtext">${item.targetUrl}</span>
                                                </td>
                                                <td>${item.positionCode}<span class="content-subtext">Thứ tự: ${item.sortOrder}</span></td>
                                                <td>
                                                    <span class="content-subtext">Bắt đầu: ${item.startAt}</span>
                                                    <span class="content-subtext">Kết thúc: ${item.endAt}</span>
                                                    <span class="status-pill ${item.active ? 'status-success' : 'status-muted'}">${item.active ? 'Đang bật' : 'Tạm tắt'}</span>
                                                </td>
                                                <td>
                                                    <span class="content-subtext">Tạo: ${item.createdBy.name}</span>
                                                    <span class="content-subtext">Sửa: ${item.updatedBy.name}</span>
                                                    <span class="content-subtext">${item.lastModifiedDate}</span>
                                                </td>
                                                <td class="content-actions admin-table-actions">
                                                    <a href="/admin/content/banner/update/${item.bannerId}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i> Sửa</a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-list-card">
                        <div class="card-header py-3"><h6 class="m-0 font-weight-bold text-primary">Trang tĩnh và landing page</h6></div>
                        <div class="card-body">
                            <c:if test="${empty contentPages}"><div class="alert alert-info mb-0">Chưa có trang nội dung phù hợp.</div></c:if>
                            <c:if test="${not empty contentPages}">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover content-page-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Trang</th>
                                            <th>SEO</th>
                                            <th>Trạng thái</th>
                                            <th>Audit</th>
                                            <th>Hành động</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${contentPages}">
                                            <tr>
                                                <td>
                                                    <span class="admin-cell-main">${item.title}</span>
                                                    <span class="content-subtext">/${item.slug} - ${item.pageType}</span>
                                                    <span class="content-subtext">${item.summary}</span>
                                                </td>
                                                <td>
                                                    <span class="content-subtext">Title: ${item.seoTitle}</span>
                                                    <span class="content-subtext">Description: ${item.seoDescription}</span>
                                                </td>
                                                <td>
                                                    <span class="status-pill ${item.published ? 'status-success' : 'status-muted'}">${item.published ? 'Published' : 'Draft'}</span>
                                                    <span class="content-subtext">${item.publishedAt}</span>
                                                </td>
                                                <td>
                                                    <span class="content-subtext">Tạo: ${item.createdBy.name}</span>
                                                    <span class="content-subtext">Sửa: ${item.updatedBy.name}</span>
                                                    <span class="content-subtext">${item.lastModifiedDate}</span>
                                                </td>
                                                <td class="content-actions admin-table-actions">
                                                    <a href="/admin/content/page/update/${item.contentPageId}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i> Sửa</a>
                                                    <form method="post" action="/admin/content/page/toggle/${item.contentPageId}" class="m-0">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button class="btn btn-secondary btn-sm" type="submit">${item.published ? 'Unpublish' : 'Publish'}</button>
                                                    </form>
                                                    <c:if test="${item.published}"><a href="/p/${item.slug}" class="btn btn-info btn-sm" target="_blank">Xem</a></c:if>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <div class="card shadow mb-4 admin-list-card">
                        <div class="card-header py-3"><h6 class="m-0 font-weight-bold text-primary">FAQ theo trang</h6></div>
                        <div class="card-body">
                            <c:if test="${empty faqItems}"><div class="alert alert-info mb-0">Chưa có FAQ phù hợp.</div></c:if>
                            <c:if test="${not empty faqItems}">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover faq-table" width="100%" cellspacing="0">
                                        <thead>
                                        <tr>
                                            <th>Câu hỏi</th>
                                            <th>Trang gắn</th>
                                            <th>Thứ tự</th>
                                            <th>Trạng thái</th>
                                            <th>Hành động</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${faqItems}">
                                            <tr>
                                                <td><span class="admin-cell-main">${item.question}</span></td>
                                                <td>${item.contentPage.title}<span class="content-subtext">/${item.contentPage.slug}</span></td>
                                                <td>${item.sortOrder}</td>
                                                <td><span class="status-pill ${item.active ? 'status-success' : 'status-muted'}">${item.active ? 'Đang bật' : 'Tạm tắt'}</span></td>
                                                <td class="content-actions admin-table-actions">
                                                    <a href="/admin/content/faq/update/${item.faqItemId}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i> Sửa</a>
                                                    <form method="post" action="/admin/content/faq/toggle/${item.faqItemId}" class="m-0">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button class="btn btn-secondary btn-sm" type="submit">${item.active ? 'Tắt' : 'Bật'}</button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>
            </main>
        </div>
        <jsp:include page="../layout/footer.jsp"/>
    </div>
</div>
<a class="scroll-to-top rounded" href="#page-top"><i class="fas fa-angle-up"></i></a>
<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
</body>
</html>

