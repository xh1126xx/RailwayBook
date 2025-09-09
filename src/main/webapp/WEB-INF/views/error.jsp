<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "错误页面");
    request.setAttribute("currentPage", "error");
%>
<%@ include file="includes/header.jsp" %>
    <section class="py-12 bg-gray-50">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 text-center">
                <div class="card shadow-lg rounded-3 overflow-hidden card-hover transition-all duration-300 hover:shadow-xl transform hover:-translate-y-1">
                        <div class="bg-danger text-white p-6 text-center">
                    <h1 class="display-4 fw-bold mb-3">404</h1>
                    <p class="text-xl mb-0">页面未找到</p>
                </div>
                <div class="p-6 bg-white">
                            <p class="text-muted mb-6 text-center">很抱歉，您访问的页面不存在或已被移除。</p>
                <div class="text-center">
                                <a href="/" class="btn btn-primary btn-lg px-6 py-2 rounded-lg shadow hover:shadow-md transition-all duration-200">
                                    <i class="bi bi-house-door me-2"></i>返回首页
                                </a>
                            </div>
                        </div>
            </div>
        </div>
    </div>
<%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>