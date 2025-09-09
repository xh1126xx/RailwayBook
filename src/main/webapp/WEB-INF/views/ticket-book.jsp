<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "车票预订");
    request.setAttribute("currentPage", "search");
%>
<%@ include file="includes/header.jsp" %>

<!-- Ticket Booking Section -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow-lg rounded-4 overflow-hidden mb-5">
                    <div class="card-header bg-primary text-white text-center py-4 rounded-top-4">
                        <h2 class="mb-0">车票预订</h2>
                    </div>
                    <div class="card-body p-4">
                        <!-- Train Information -->
                        <div class="bg-light rounded-3 p-4 mb-4 border">
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <span class="fw-bold">车次：</span>
                                    <span class="text-primary">${train.trainNumber} ${train.trainType}</span>
                                </div>
                                <div class="col-md-6 text-md-end">
                                    <span class="fw-bold">票价：</span>
                                    <span class="text-danger">¥${train.price}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-4 text-center">
                                    <div class="fw-bold fs-5 mb-1">${departureStation.stationName}</div>
                                    <div class="text-secondary"><i class="bi bi-clock me-1"></i>出发时间: ${train.departureTime}</div>
                                </div>
                                <div class="col-md-4 text-center">
                                    <div class="text-secondary mb-2"><i class="bi bi-hourglass-split me-1"></i>历时</div>
                                    <div class="fw-bold">${train.journeyTimeMinutes / 60}小时${train.journeyTimeMinutes % 60}分钟</div>
                                </div>
                                <div class="col-md-4 text-center">
                                    <div class="fw-bold fs-5 mb-1">${arrivalStation.stationName}</div>
                                    <div class="text-secondary"><i class="bi bi-flag me-1"></i>到达时间: ${train.arrivalTime}</div>
                                </div>
                            </div>
                        </div>

                        <!-- Booking Form -->
                        <form action="/tickets/book" method="post">
                            <input type="hidden" name="trainId" value="${trainId}">
                            <input type="hidden" name="departureStationId" value="${departureStationId}">
                            <input type="hidden" name="arrivalStationId" value="${arrivalStationId}">
                            <div class="mb-3">
                                <label for="departureDate" class="form-label fw-bold">出发日期</label>
                                <input type="date" class="form-control" id="departureDate" name="departureDate" value="${departureDate}" required>
                            </div>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="passengerName" class="form-label">乘客姓名</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                                        <input type="text" class="form-control" id="passengerName" name="passengerName" placeholder="请输入乘客姓名" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label for="passengerIdCard" class="form-label">身份证号</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-card-checklist"></i></span>
                                        <input type="text" class="form-control" id="passengerIdCard" name="passengerIdCard" placeholder="请输入身份证号" required>
                                    </div>
                                </div>
                                <div class="col-md-12">
                                    <label for="seatType" class="form-label">座位类型</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-chair"></i></span>
                                        <select class="form-select" id="seatType" name="seatType" required>
                                            <option value="一等座">一等座</option>
                                            <option value="二等座">二等座</option>
                                            <option value="商务座">商务座</option>
                                            <option value="硬座">硬座</option>
                                            <option value="硬卧">硬卧</option>
                                            <option value="软卧">软卧</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="mt-4 text-center">
                                <button type="submit" class="btn btn-primary px-5 py-2 rounded-pill shadow-sm">
                                    <i class="bi bi-ticket-check me-2"></i>提交订单
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Booking Tips Section -->
<section class="py-4 bg-white">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="bg-light rounded-3 p-4">
                    <h4 class="fw-bold mb-3 text-center">预订须知</h4>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 请确保填写的乘客信息与身份证一致，否则可能无法顺利乘车</li>
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 提交订单后请在规定时间内完成支付，否则订单将自动取消</li>
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 如需退票或改签，请在开车前规定时间内办理</li>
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