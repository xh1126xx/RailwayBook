<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "车票查询");
    request.setAttribute("currentPage", "search");
%>
<%@ include file="includes/header.jsp" %>
<section class="py-5">
    <div class="container">
        <div class="row justify-content-center align-items-center" style="min-height:70vh;">
            <div class="col-lg-8">
                <div class="card shadow-lg rounded-3 card-hover mb-4">
                    <div class="card-header bg-primary text-white text-center py-3">
                        <h2 class="mb-0">车票查询</h2>
                    </div>
                    <div class="card-body p-4">
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger mb-4">${errorMessage}</div>
                        </c:if>
                        <form action="/api/search-trains" method="post" class="needs-validation" novalidate>
                            <div class="row mb-3">
                                <div class="col-md-6 mb-3 mb-md-0">
                                    <label for="departureStation" class="form-label">出发站</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-geo-alt"></i></span>
                                        <select class="form-select" id="departureStation" name="departureStation" required>
                                            <option value="">请选择出发站</option>
                                            <c:forEach items="${stations}" var="station">
                                                <option value="${station.id}">${station.stationName} (${station.stationCode})</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="invalid-feedback">请选择出发站</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="arrivalStation" class="form-label">到达站</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-geo"></i></span>
                                        <select class="form-select" id="arrivalStation" name="arrivalStation" required>
                                            <option value="">请选择到达站</option>
                                            <c:forEach items="${stations}" var="station">
                                                <option value="${station.id}">${station.stationName} (${station.stationCode})</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="invalid-feedback">请选择到达站</div>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="departureDate" class="form-label">出发日期</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-calendar-date"></i></span>
                                        <input type="date" class="form-control" id="departureDate" name="departureDate" required>
                                    </div>
                                    <div class="invalid-feedback">请选择出发日期</div>
                                </div>
                                <div class="col-md-6 d-flex align-items-end">
                                    <button type="submit" class="btn btn-primary w-100 py-2 rounded-pill">查询车票</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                <div class="card card-hover border-0">
                    <div class="card-body">
                        <h3 class="section-title mb-3">购票须知</h3>
                        <ul class="list-group list-group-flush">
                            <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 请准确选择出发站和到达站</li>
                            <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 请提前规划行程，合理选择出发日期</li>
                            <li class="list-group-item border-0 py-2"><i class="bi bi-info-circle text-primary me-2"></i> 高峰期请尽早预订，以免票源紧张</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<%@ include file="includes/footer.jsp" %>