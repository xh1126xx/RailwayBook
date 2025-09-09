<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "用户注册");
    request.setAttribute("currentPage", "register");
%>
<%@ include file="includes/header.jsp" %>

<section class="d-flex align-items-center justify-content-center" style="min-height:80vh; background: #f8f9fa;">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow-lg rounded-4 card-hover border-0">
                    <div class="card-header bg-primary text-white text-center py-4 rounded-top-4">
                        <h2 class="mb-1">用户注册</h2>
                        <p class="mb-0">创建您的账号，开启便捷购票体验</p>
                    </div>
                    <div class="card-body p-4">
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show mb-3" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        <form:form modelAttribute="user" method="post" action="/users/register">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="username" class="form-label">用户名</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                                        <form:input path="username" class="form-control" id="username" placeholder="请输入用户名" />
                                    </div>
                                    <form:errors path="username" cssClass="text-danger small mt-1" />
                                </div>
                                <div class="col-md-6">
                                    <label for="password" class="form-label">密码</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                        <form:password path="password" class="form-control" id="password" placeholder="请输入密码" />
                                    </div>
                                    <form:errors path="password" cssClass="text-danger small mt-1" />
                                </div>
                                <div class="col-md-6">
                                    <label for="email" class="form-label">电子邮箱</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                                        <form:input path="email" type="email" class="form-control" id="email" placeholder="请输入电子邮箱" />
                                    </div>
                                    <form:errors path="email" cssClass="text-danger small mt-1" />
                                </div>
                                <div class="col-md-6">
                                    <label for="phone" class="form-label">手机号码</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-phone"></i></span>
                                        <form:input path="phone" class="form-control" id="phone" placeholder="请输入手机号码" />
                                    </div>
                                    <form:errors path="phone" cssClass="text-danger small mt-1" />
                                </div>
                                <div class="col-md-6">
                                    <label for="name" class="form-label">真实姓名</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-person-circle"></i></span>
                                        <form:input path="name" class="form-control" id="name" placeholder="请输入真实姓名" />
                                    </div>
                                    <form:errors path="name" cssClass="text-danger small mt-1" />
                                </div>
                                <div class="col-md-6">
                                    <label for="idCard" class="form-label">身份证号</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-card-checklist"></i></span>
                                        <form:input path="idCard" class="form-control" id="idCard" placeholder="请输入身份证号" />
                                    </div>
                                    <form:errors path="idCard" cssClass="text-danger small mt-1" />
                                </div>
                            </div>
                            <div class="form-check mt-4">
                                <input type="checkbox" class="form-check-input" id="terms" required>
                                <label class="form-check-label" for="terms">
                                    我已阅读并同意<a href="/terms" class="text-primary text-decoration-none">服务条款</a>和<a href="/privacy" class="text-primary text-decoration-none">隐私政策</a>
                                </label>
                            </div>
                            <button type="submit" class="btn btn-primary w-100 py-2 mt-4 rounded-pill">立即注册</button>
                        </form:form>
                        <div class="mt-4 text-center">
                            <span>已有账号？</span>
                            <a href="/auth/login" class="text-primary text-decoration-none fw-bold">立即登录</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
</body>
</html>