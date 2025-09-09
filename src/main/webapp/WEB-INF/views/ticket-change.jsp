<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "车票改签");
    request.setAttribute("currentPage", "my-tickets");
%>
<%@ include file="includes/header.jsp" %>

<!-- Ticket Change Section -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow-lg rounded-4 overflow-hidden mb-5">
                    <div class="card-header bg-primary text-white text-center py-4 rounded-top-4">
                        <h2 class="mb-0">车票改签</h2>
                    </div>
                    <div class="card-body p-4">
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        <!-- 原车票信息 -->
                        <div class="bg-light rounded-3 p-4 mb-4 border">
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <span class="fw-bold">车次：</span>
                                    <span class="text-primary">${originalTicket.train.trainNumber} ${originalTicket.train.trainType}</span>
                                </div>
                                <div class="col-md-6 text-md-end">
                                    <span class="fw-bold">订单号：</span>
                                    <span class="text-secondary">${originalTicket.id}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6 text-center">
                                    <div class="fw-bold fs-5 mb-1">${originalTicket.departureStation.stationName}</div>
                                    <div class="text-secondary"><i class="bi bi-clock me-1"></i>出发时间: ${originalTicket.departureDate} ${originalTicket.train.departureTime}</div>
                                </div>
                                <div class="col-md-6 text-center">
                                    <div class="fw-bold fs-5 mb-1">${originalTicket.arrivalStation.stationName}</div>
                                    <div class="text-secondary"><i class="bi bi-flag me-1"></i>到达时间: ${originalTicket.train.arrivalTime}</div>
                                </div>
                            </div>
                        </div>
                        <!-- 改签申请表单 -->
                        <form action="/tickets/request-change" method="post">
                            <input type="hidden" name="ticketId" value="${ticketId}">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="newDepartureStationId" class="form-label">新出发站</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-geo-alt"></i></span>
                                        <select class="form-select" id="newDepartureStationId" name="newDepartureStationId" required>
                                            <option value="">请选择新出发站</option>
                                            <c:forEach items="${stations}" var="station">
                                                <option value="${station.id}">${station.stationName} (${station.stationCode})</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label for="newArrivalStationId" class="form-label">新到达站</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-geo-alt-fill"></i></span>
                                        <select class="form-select" id="newArrivalStationId" name="newArrivalStationId" required>
                                            <option value="">请选择新到达站</option>
                                            <c:forEach items="${stations}" var="station">
                                                <option value="${station.id}">${station.stationName} (${station.stationCode})</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label for="newTrainId" class="form-label">新车次</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-train-front"></i></span>
                                        <input type="text" class="form-control" id="newTrainId" name="newTrainId" placeholder="请输入新车次编号" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label for="newDepartureDate" class="form-label">新出发日期</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                                        <input type="date" class="form-control" id="newDepartureDate" name="newDepartureDate" required>
                                    </div>
                                </div>
                            </div>
                            <div class="mt-4 text-center">
                                <button type="submit" class="btn btn-primary px-5 py-2 rounded-pill shadow-sm" onclick="return confirm('确定要提交改签申请吗？');">
                                    <i class="bi bi-arrow-repeat me-2"></i>提交改签申请
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Change Policy Section -->
<section class="py-4 bg-white">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="bg-light rounded-3 p-4">
                    <h4 class="fw-bold mb-3 text-center">改签须知</h4>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 每张车票限改签一次，改签后的车票不再办理退票</li>
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 改签只能变更乘车日期、车次、席别，出发站和到达站原则上不变</li>
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 若新车票票价高于原车票，需补差价；若低于原车票，退还差价（可能收取手续费）</li>
                        <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 开车前15天（不含）以上退票的，不收取退票费；开车前15天（含）内48小时以上退票的，收取票价5%的退票费</li>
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