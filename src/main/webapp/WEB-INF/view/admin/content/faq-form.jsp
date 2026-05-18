<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <title>FAQ - Web bán xe máy</title>
    <link href="/admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/admin/css/admin-sb2.css" rel="stylesheet">
</head>
<body id="page-top">
<div id="wrapper">
    <jsp:include page="../layout/sidebar.jsp"/>
    <div id="content-wrapper" class="d-flex flex-column">
        <div id="content">
            <jsp:include page="../layout/header.jsp"/>
            <main>
                <div class="container-fluid px-4">
                    <c:set var="isUpdate" value="${not empty faqItem.faqItemId}"/>
                    <h1 class="h3 mb-4 text-gray-800">${isUpdate ? 'Cập nhật FAQ' : 'Tạo FAQ'}</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item"><a href="/admin/content">Nội dung</a></li>
                        <li class="breadcrumb-item active">FAQ</li>
                    </ol>

                    <div class="row justify-content-center">
                        <div class="col-xl-10 col-lg-11">
                            <div class="card shadow mb-4 admin-form-card">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">Gắn FAQ vào trang</h6>
                                </div>
                                <div class="card-body">
                                    <c:url var="formAction" value="${isUpdate ? '/admin/content/faq/update/' : '/admin/content/faq/create'}${isUpdate ? faqItem.faqItemId : ''}"/>
                                    <form:form action="${formAction}" method="post" modelAttribute="faqItem">
                                        <div class="row">
                                            <div class="form-group col-md-8">
                                                <label>Trang gắn FAQ</label>
                                                <select class="form-control" name="contentPageId">
                                                    <c:forEach var="page" items="${contentPages}">
                                                        <option value="${page.contentPageId}"
                                                                <c:if test="${not empty faqItem.contentPage and faqItem.contentPage.contentPageId == page.contentPageId}">selected</c:if>>
                                                            ${page.title} (/${page.slug})
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                                <c:if test="${not empty errorContentPage}"><div class="mt-1 text-danger">${errorContentPage}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-4">
                                                <label>Thứ tự</label>
                                                <form:input path="sortOrder" type="number" class="form-control"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Câu hỏi</label>
                                                <form:input path="question" class="form-control"/>
                                                <c:if test="${not empty errorQuestion}"><div class="mt-1 text-danger">${errorQuestion}</div></c:if>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <label>Câu trả lời HTML</label>
                                                <form:textarea path="answerHtml" class="form-control" rows="8"
                                                               placeholder="<p>Câu trả lời hiển thị trên trang...</p>"/>
                                            </div>
                                            <div class="form-group col-md-12">
                                                <div class="custom-control custom-switch mt-2">
                                                    <form:checkbox path="active" class="custom-control-input" id="faqActive"/>
                                                    <label class="custom-control-label" for="faqActive">Kích hoạt FAQ</label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="admin-form-actions">
                                            <a href="/admin/content" class="btn btn-secondary">Quay lại</a>
                                            <button class="btn btn-primary" type="submit">${isUpdate ? 'Cập nhật' : 'Tạo FAQ'}</button>
                                        </div>
                                    </form:form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
        <jsp:include page="../layout/footer.jsp"/>
    </div>
</div>
<script src="/admin/vendor/jquery/jquery.min.js"></script>
<script src="/admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="/admin/vendor/jquery-easing/jquery.easing.min.js"></script>
<script src="/admin/js/sb-admin-2.min.js"></script>
<script src="/admin/js/admin-sb2.js"></script>
</body>
</html>
