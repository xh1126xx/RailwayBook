<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%
    request.setAttribute("pageTitle", "访问被拒绝");
    request.setAttribute("currentPage", "access-denied");
%>
<%@ include file="includes/header.jsp" %>

<section class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 text-center">
                <div class="card shadow-lg rounded-3 p-5 card-hover transition-all duration-300 hover:shadow-xl transform hover:-translate-y-1">
                    <div class="mb-4">
                        <i class="bi bi-lock-fill text-danger" style="font-size:3rem;"></i>
                    </div>
                    <h2 class="mb-3 fw-bold">访问被拒绝</h2>
                    <p class="text-muted mb-4">
                        <c:if test="${not empty message}">${message}</c:if>
                        <c:if test="${empty message}">您没有权限访问此页面</c:if>
                    </p>
                    <div class="d-grid gap-3 mb-4">
                        <a href="/" class="btn btn-primary btn-lg px-5 py-2 rounded-lg shadow hover:shadow-md transition-all duration-200">
                            <i class="bi bi-house-door me-2"></i>返回首页
                        </a>
                        <sec:authorize access="!isAuthenticated()">
                            <a href="/auth/login" class="btn btn-outline-primary btn-lg px-5 py-2 rounded-lg hover:bg-primary hover:text-white transition-all duration-200">
                                <i class="bi bi-box-arrow-in-right me-2"></i>登录账户
                            </a>
                        </sec:authorize>
                        <sec:authorize access="isAuthenticated()">
                            <a href="/tickets/my-tickets" class="btn btn-outline-primary btn-lg px-5 py-2 rounded-lg hover:bg-primary hover:text-white transition-all duration-200">
                                <i class="bi bi-ticket-perforated me-2"></i>我的车票
                            </a>
                        </sec:authorize>
                    </div>
                    <div class="text-secondary small">
                        如需帮助，请联系客服热线: <a href="tel:12306" class="text-primary text-decoration-underline">12306</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>