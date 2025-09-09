<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "火车票订票系统");
    request.setAttribute("currentPage", "home");
%>
<%@ include file="includes/header.jsp" %>

<!-- Hero Section -->
<section class="py-5 bg-primary text-white rounded-3 mb-5">
    <div class="container text-center">
        <h1 class="display-4 fw-bold mb-3">便捷出行，从这里开始</h1>
        <p class="lead mb-4">快速查询、预订火车票，享受无忧旅程</p>
        <a href="/search" class="btn btn-light btn-lg px-5 py-2 rounded-pill shadow-sm">
            立即查询车票
        </a>
    </div>
</section>

<!-- Features Section -->
<section class="py-5 bg-light">
    <div class="container">
        <h2 class="text-center fw-bold mb-5">为什么选择我们</h2>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card h-100 card-hover text-center p-4">
                    <div class="text-primary mb-3" style="font-size:2.5rem;">
                        <i class="bi bi-search"></i>
                    </div>
                    <h3 class="fw-bold mb-2">便捷查询</h3>
                    <p class="text-secondary">随时随地查询全国各地的火车班次和余票信息，实时更新，准确可靠。</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 card-hover text-center p-4">
                    <div class="text-primary mb-3" style="font-size:2.5rem;">
                        <i class="bi bi-ticket-perforated"></i>
                    </div>
                    <h3 class="fw-bold mb-2">快速预订</h3>
                    <p class="text-secondary">简单几步，轻松完成火车票预订，无需排队等待，省时省力。</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 card-hover text-center p-4">
                    <div class="text-primary mb-3" style="font-size:2.5rem;">
                        <i class="bi bi-pencil-square"></i>
                    </div>
                    <h3 class="fw-bold mb-2">灵活改签</h3>
                    <p class="text-secondary">支持在线退票和改签，出行计划变更无忧，轻松应对各种突发情况。</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- CTA Section -->
<section class="py-5 bg-white">
    <div class="container text-center">
        <h2 class="fw-bold mb-3">准备好开始您的旅程了吗？</h2>
        <p class="mb-4 text-secondary">立即查询并预订您的火车票，享受便捷的出行体验</p>
        <a href="/search" class="btn btn-primary btn-lg px-5 py-2 rounded-pill shadow-sm">
            开始预订
        </a>
    </div>
</section>

<%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>