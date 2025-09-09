<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // 设置页面标题和当前页面标识
    request.setAttribute("pageTitle", "列车列表");
    request.setAttribute("currentPage", "search");
%>
<%@ include file="includes/header.jsp" %>

    <!-- Train List Section -->
    <section class="py-12 bg-light">
        <div class="container">
            <div class="max-w-5xl mx-auto">
                <div class="bg-white rounded-xl shadow-lg overflow-hidden mb-8">
                    <div class="bg-primary text-white p-5">
                        <h2 class="text-2xl font-bold text-center">${departureStation.stationName} - ${arrivalStation.stationName} 列车信息</h2>
                    </div>
                    <div class="p-6">
                        <div class="overflow-x-auto">
                            <table class="table table-hover table-striped table-bordered">
                                <thead class="bg-gray-50">
                                    <tr>
                                        <th>车次类型</th>
                                        <th>车次号</th>
                                        <th>出发站</th>
                                        <th>出发时间</th>
                                        <th>到达站</th>
                                        <th>到达时间</th>
                                        <th>历时</th>
                                        <th>价格</th>
                                        <th>剩余座位</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty trains}">
                                            <c:forEach items="${trains}" var="train">
                                                <tr>
                                                    <td><span class="bg-primary text-white px-2 py-1 rounded text-sm">${train.trainType}</span></td>
                                                    <td>${train.trainNumber}</td>
                                                    <td>${departureStation.stationName}</td>
                                                    <td>${train.departureTime}</td>
                                                    <td>${arrivalStation.stationName}</td>
                                                    <td>${train.arrivalTime}</td>
                                                    <td>${train.journeyTimeMinutes / 60}小时${train.journeyTimeMinutes % 60}分钟</td>
                                                    <td>以实际票价为准</td>
                                                    <td>${train.availableSeats}</td>
                                                    <td>
                                                        <a href="/tickets/book/${train.id}?departureStationId=${departureStation.id}&arrivalStationId=${arrivalStation.id}&departureDate=${departureDate}" class="btn btn-primary btn-sm">
                                                            立即预订
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="10" class="text-center py-4">
                                                    <div class="alert alert-info mb-0" role="alert">
                                                        暂无符合条件的列车
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Booking Tips Section -->
    <section class="py-8 bg-white">
        <div class="container">
            <div class="max-w-4xl mx-auto">
                <h3 class="text-xl font-bold mb-4">预订须知</h3>
                <div class="bg-gray-50 p-5 rounded-lg border border-gray-100 transition-all duration-300 hover:shadow-md">
                    <ul class="space-y-2">
                        <li class="flex items-start">
                            <i class="bi bi-check-circle text-primary mt-1 mr-3"></i>
                            <span>请确认所选列车的出发站、到达站和时间是否正确</span>
                        </li>
                        <li class="flex items-start">
                            <i class="bi bi-check-circle text-primary mt-1 mr-3"></i>
                            <span>预订成功后，请在规定时间内完成支付</span>
                        </li>
                        <li class="flex items-start">
                            <i class="bi bi-check-circle text-primary mt-1 mr-3"></i>
                            <span>请携带有效证件（身份证等）乘车</span>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </section>

<%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
</body>
</html>