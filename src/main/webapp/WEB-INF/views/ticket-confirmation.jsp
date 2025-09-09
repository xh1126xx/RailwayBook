<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "预订成功");
    request.setAttribute("currentPage", "my-tickets");
%>
<%@ include file="includes/header.jsp" %>

<!-- Confirmation Section -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow-lg rounded-4 overflow-hidden mb-5">
                    <div class="card-header bg-success text-white text-center py-4 rounded-top-4">
                        <i class="bi bi-check-circle" style="font-size:2.5rem;"></i>
                        <h2 class="mb-2">预订成功</h2>
                        <p class="mb-0 opacity-90">您的车票已预订成功，请妥善保管</p>
                    </div>
                    <div class="card-body p-4">
                        <!-- Ticket Information Card -->
                        <div class="bg-light rounded-3 p-4 mb-4 border">
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <span class="fw-bold">订单号：</span>
                                    <span class="text-primary">${ticket.id}</span>
                                </div>
                                <div class="col-md-6 text-md-end">
                                    <span class="fw-bold">预订时间：</span>
                                    <span class="text-secondary">${ticket.purchaseTime}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-4 text-center">
                                    <div class="fw-bold fs-5 mb-1">${ticket.departureStation.stationName} (${ticket.departureStation.stationCode})</div>
                                    <div class="text-secondary"><i class="bi bi-clock me-1"></i>出发: ${ticket.departureDate} ${ticket.train.departureTime}</div>
                                </div>
                                <div class="col-md-4 text-center">
                                    <div class="fw-bold mb-2">${ticket.train.trainNumber} ${ticket.train.trainType}</div>
                                    <div class="text-secondary mb-2"><i class="bi bi-chair me-1"></i>座位: ${ticket.seatNumber} (${ticket.seatType})</div>
                                    <div class="text-danger fw-bold">票价: ¥${ticket.price}</div>
                                </div>
                                <div class="col-md-4 text-center">
                                    <div class="fw-bold fs-5 mb-1">${ticket.arrivalStation.stationName} (${ticket.arrivalStation.stationCode})</div>
                                    <div class="text-secondary"><i class="bi bi-flag me-1"></i>到达: ${ticket.train.arrivalTime}</div>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <span class="fw-bold">乘客姓名：</span>
                                    <span>${ticket.passengerName}</span>
                                </div>
                                <div class="col-md-6">
                                    <span class="fw-bold">身份证号：</span>
                                    <span>${ticket.passengerIdCard}</span>
                                </div>
                            </div>
                        </div>
                        <!-- Action Buttons -->
                        <div class="d-flex flex-column flex-sm-row justify-content-center gap-3 mt-4">
                            <a href="/tickets/my-tickets" class="btn btn-primary px-5 py-2 rounded-pill shadow-sm">
                                <i class="bi bi-ticket-check me-2"></i>查看我的车票
                            </a>
                            <a href="/tickets/search" class="btn btn-outline-primary px-5 py-2 rounded-pill shadow-sm">
                                <i class="bi bi-plus-circle me-2"></i>继续购票
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Tips Section -->
<section class="py-4 bg-white">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="bg-light rounded-3 p-4">
                    <h4 class="fw-bold mb-3 text-center">出行提示</h4>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 请携带有效身份证件原件检票进站，建议提前1小时到达车站</li>
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 如需退票或改签，请在开车前规定时间内通过“我的车票”页面办理</li>
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 列车开车前5分钟停止检票，请合理安排时间</li>
                    </ul>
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