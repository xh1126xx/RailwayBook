<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "我的车票");
    request.setAttribute("currentPage", "my-tickets");
%>
<%@ include file="includes/header.jsp" %>

<!-- 我的车票 Section -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-10 col-lg-11">
                <div class="card shadow-lg rounded-4 mb-5">
                    <div class="card-header bg-primary text-white text-center py-4 rounded-top-4">
                        <h2 class="mb-0">我的车票</h2>
                    </div>
                    <div class="card-body p-4">
                        <c:if test="${not empty successMessage}">
                            <div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
                                ${successMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        <c:if test="${empty tickets}">
                            <div class="bg-light rounded-3 p-5 text-center">
                                <i class="bi bi-ticket-perforated" style="font-size:3rem;color:#0d6efd;"></i>
                                <h3 class="fw-bold mt-3 mb-2">您还没有预订任何车票</h3>
                                <p class="text-secondary mb-4">立即预订您的下一次旅程</p>
                                <a href="/tickets/search" class="btn btn-primary btn-lg px-5 py-2 rounded-pill shadow-sm">
                                    立即购票
                                </a>
                            </div>
                        </c:if>
                        <div class="row g-4" id="tickets-list">
                            <c:forEach items="${tickets}" var="ticket">
                                <div class="col-md-12">
                                    <div class="card border-start-5
                                        <c:choose>
                                            <c:when test="${ticket.ticketStatus == 'BOOKED'}">border-success</c:when>
                                            <c:when test="${ticket.ticketStatus == 'REFUNDED'}">border-secondary</c:when>
                                            <c:when test="${ticket.ticketStatus == 'REFUND_REQUESTED'}">border-warning</c:when>
                                            <c:when test="${ticket.ticketStatus == 'CHANGED'}">border-info</c:when>
                                            <c:when test="${ticket.ticketStatus == 'CHANGE_REQUESTED'}">border-primary</c:when>
                                        </c:choose>
                                        shadow-sm mb-4 card-hover">
                                        <div class="card-header bg-light d-flex justify-content-between align-items-center">
                                            <div>
                                                <span class="badge bg-primary me-2">${ticket.train.trainType}</span>
                                                <span class="fw-bold">${ticket.train.trainNumber}</span>
                                            </div>
                                            <span class="badge
                                                <c:choose>
                                                    <c:when test="${ticket.ticketStatus == 'BOOKED'}">bg-success</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'REFUNDED'}">bg-secondary</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'REFUND_REQUESTED'}">bg-warning text-dark</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'CHANGED'}">bg-info text-dark</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'CHANGE_REQUESTED'}">bg-primary</c:when>
                                                </c:choose>
                                            ">
                                                <c:choose>
                                                    <c:when test="${ticket.ticketStatus == 'BOOKED'}">已预订</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'REFUNDED'}">已退票</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'REFUND_REQUESTED'}">退票中</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'CHANGED'}">已改签</c:when>
                                                    <c:when test="${ticket.ticketStatus == 'CHANGE_REQUESTED'}">改签中</c:when>
                                                </c:choose>
                                            </span>
                                        </div>
                                        <div class="card-body">
                                            <div class="row mb-3">
                                                <div class="col-md-4 text-center">
                                                    <div class="fw-bold fs-5 mb-1">${ticket.departureStation.stationName}</div>
                                                    <div class="text-secondary"><i class="bi bi-clock me-1"></i>出发: ${ticket.departureDate} ${ticket.train.departureTime}</div>
                                                </div>
                                                <div class="col-md-4 text-center">
                                                    <div class="text-secondary mb-2"><i class="bi bi-hourglass-split me-1"></i>历时</div>
                                                    <div class="fw-bold">${ticket.train.journeyTimeMinutes / 60}小时</div>
                                                    <div class="mt-2 text-danger fw-bold">¥${ticket.price}</div>
                                                    <div class="mt-1 text-secondary"><i class="bi bi-card-checklist me-1"></i>座位号: ${ticket.seatNumber} (${ticket.seatType})</div>
                                                </div>
                                                <div class="col-md-4 text-center">
                                                    <div class="fw-bold fs-5 mb-1">${ticket.arrivalStation.stationName}</div>
                                                    <div class="text-secondary"><i class="bi bi-flag me-1"></i>到达: ${ticket.train.arrivalTime}</div>
                                                    <div class="mt-1 text-secondary"><i class="bi bi-person me-1"></i>乘客: ${ticket.passengerName}</div>
                                                </div>
                                            </div>
                                            <div class="row mb-2">
                                                <div class="col-md-6 text-start text-secondary">
                                                    <strong>订单号:</strong> ${ticket.id}
                                                </div>
                                                <div class="col-md-6 text-end text-secondary">
                                                    <strong>预订时间:</strong> ${ticket.purchaseTime}
                                                </div>
                                            </div>
                                            <div class="text-end mt-3">
                                                <c:if test="${ticket.ticketStatus == 'BOOKED'}">
                                                    <button type="button" class="btn btn-danger me-2" onclick="confirmRefund('${ticket.id}')">
                                                        <i class="bi bi-arrow-left-circle me-1"></i>退票
                                                    </button>
                                                    <a href="/tickets/request-change/${ticket.id}" class="btn btn-primary">
                                                        <i class="bi bi-arrow-repeat me-1"></i>改签
                                                    </a>
                                                </c:if>
                                                <c:if test="${ticket.ticketStatus == 'REFUND_REQUESTED'}">
                                                    <span class="text-warning"><i class="bi bi-hourglass-half me-1"></i>退票申请处理中...</span>
                                                </c:if>
                                                <c:if test="${ticket.ticketStatus == 'CHANGE_REQUESTED'}">
                                                    <span class="text-info"><i class="bi bi-hourglass-half me-1"></i>改签申请处理中...</span>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- 帮助 Section -->
<section class="py-4 bg-white">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 text-center">
                <h4 class="fw-bold mb-3">需要帮助？</h4>
                <p class="text-secondary mb-4">如有疑问或需要协助，请联系我们的客服团队</p>
                <a href="/contact" class="btn btn-outline-primary me-3">
                    <i class="bi bi-headset me-1"></i>联系客服
                </a>
                <a href="/faq" class="btn btn-outline-secondary">
                    <i class="bi bi-question-circle me-1"></i>常见问题
                </a>
            </div>
        </div>
    </div>
</section>

<script>
    function confirmRefund(ticketId) {
        if (confirm('确定要退票吗？退票后将无法恢复。')) {
            window.location.href = '/tickets/request-refund/' + ticketId;
        }
    }
</script>

<%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
</body>
</html>