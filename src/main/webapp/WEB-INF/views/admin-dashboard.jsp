<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    request.setAttribute("pageTitle", "管理员仪表盘");
    request.setAttribute("currentPage", "admin-dashboard");
%>
<%@ include file="includes/header.jsp" %>

<!-- Admin Dashboard Section -->
    <div class="container mt-3">
        <!-- 显示成功消息 -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        
        <!-- 显示错误消息 -->
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-circle me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
    </div>
<section class="py-5 bg-light">
    <div class="container">
        <div class="mx-auto" style="max-width:1200px;">
            <div class="card shadow-lg rounded-4 overflow-hidden mb-5">
                <div class="card-header bg-primary text-white text-center py-4 rounded-top-4">
                    <h2 class="mb-0">管理员仪表盘</h2>
                </div>
                <div class="card-body p-4">
                    <!-- Stats Cards -->
                    <div class="row g-4 mb-4">
                        <div class="col-md-3">
                            <div class="card border-start border-primary border-4 shadow-sm card-hover h-100">
                                <div class="card-body text-center">
                                    <div class="mb-2">
                                        <i class="bi bi-people text-primary" style="font-size:2rem;"></i>
                                    </div>
                                    <h5 class="fw-bold mb-1">总用户数</h5>
                                    <div class="fs-3 fw-bold mb-2">${totalUsers}</div>
                                    <div class="text-primary small"><i class="bi bi-arrow-up-right"></i> 较上周增长 5.2%</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card border-start border-success border-4 shadow-sm card-hover h-100">
                                <div class="card-body text-center">
                                    <div class="mb-2">
                                        <i class="bi bi-ticket-perforated text-success" style="font-size:2rem;"></i>
                                    </div>
                                    <h5 class="fw-bold mb-1">总车票数</h5>
                                    <div class="fs-3 fw-bold mb-2">${totalTickets}</div>
                                    <div class="text-success small"><i class="bi bi-arrow-up-right"></i> 较上周增长 12.7%</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card border-start border-warning border-4 shadow-sm card-hover h-100">
                                <div class="card-body text-center">
                                    <div class="mb-2">
                                        <i class="bi bi-arrow-left-circle text-warning" style="font-size:2rem;"></i>
                                    </div>
                                    <h5 class="fw-bold mb-1">待处理退票</h5>
                                    <div class="fs-3 fw-bold mb-2">${pendingRefundRequests.size()}</div>
                                    <div class="text-warning small"><i class="bi bi-clock"></i> 需尽快处理</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card border-start border-info border-4 shadow-sm card-hover h-100">
                                <div class="card-body text-center">
                                    <div class="mb-2">
                                        <i class="bi bi-arrow-repeat text-info" style="font-size:2rem;"></i>
                                    </div>
                                    <h5 class="fw-bold mb-1">待处理改签</h5>
                                    <div class="fs-3 fw-bold mb-2">${pendingChangeRequests.size()}</div>
                                    <div class="text-info small"><i class="bi bi-clock"></i> 需尽快处理</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Pending Requests -->
                    <div class="row g-4">
                        <!-- Refund Requests -->
                        <div class="col-lg-6">
                            <div class="mb-4 d-flex align-items-center">
                                <i class="bi bi-arrow-left-circle text-warning me-2" style="font-size:1.5rem;"></i>
                                <h4 class="fw-bold mb-0">待处理退票请求</h4>
                            </div>
                            <c:if test="${empty pendingRefundRequests}">
                                <div class="bg-warning bg-opacity-10 rounded-3 p-4 text-center border border-warning mb-3">
                                    <i class="bi bi-check-circle text-warning" style="font-size:2.5rem;"></i>
                                    <h5 class="fw-bold mt-2 mb-1">暂无待处理退票请求</h5>
                                    <p class="text-secondary mb-0">所有退票请求均已处理完毕</p>
                                </div>
                            </c:if>
                            <div id="refund-requests">
                                <c:forEach items="${pendingRefundRequests}" var="ticket">
                                    <div class="card mb-3 shadow-sm card-hover border-warning border-2">
                                        <div class="card-header bg-warning bg-opacity-25 d-flex justify-content-between align-items-center">
                                            <span class="fw-bold">订单号: ${ticket.id}</span>
                                            <span class="badge bg-warning text-dark">待处理</span>
                                        </div>
                                        <div class="card-body">
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary">车次:</span>
                                                    <span class="fw-bold">${ticket.train.trainNumber} ${ticket.train.trainType}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary">乘客:</span>
                                                    <span class="fw-bold">${ticket.passengerName}</span>
                                                </div>
                                            </div>
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary">身份证:</span>
                                                    <span>${fn:substring(ticket.passengerIdCard, 0, 6)}********${fn:substring(ticket.passengerIdCard, -4, -1)}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary">票价:</span>
                                                    <span class="fw-bold text-danger">¥${ticket.price}</span>
                                                </div>
                                            </div>
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary">出发站:</span>
                                                    <span class="fw-bold">${ticket.departureStation.stationName}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary">到达站:</span>
                                                    <span class="fw-bold">${ticket.arrivalStation.stationName}</span>
                                                </div>
                                            </div>
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary"><i class="bi bi-clock me-1"></i>出发时间:</span>
                                                    <span>${ticket.departureDate} ${ticket.train.departureTime}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary"><i class="bi bi-flag me-1"></i>到达时间:</span>
                                                    <span>${ticket.train.arrivalTime}</span>
                                                </div>
                                            </div>
                                            <div class="mt-3 text-end">
                                                <button type="button" class="btn btn-success me-2 refund-btn" data-ticket-id="${ticket.id}" data-approve="true">
                                                    <i class="bi bi-check-circle me-1"></i>同意
                                                </button>
                                                <button type="button" class="btn btn-danger refund-btn" data-ticket-id="${ticket.id}" data-approve="false">
                                                    <i class="bi bi-x-circle me-1"></i>拒绝
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                        <!-- Change Requests -->
                        <div class="col-lg-6">
                            <div class="mb-4 d-flex align-items-center">
                                <i class="bi bi-arrow-repeat text-info me-2" style="font-size:1.5rem;"></i>
                                <h4 class="fw-bold mb-0">待处理改签请求</h4>
                            </div>
                            <c:if test="${empty pendingChangeRequests}">
                                <div class="bg-info bg-opacity-10 rounded-3 p-4 text-center border border-info mb-3">
                                    <i class="bi bi-check-circle text-info" style="font-size:2.5rem;"></i>
                                    <h5 class="fw-bold mt-2 mb-1">暂无待处理改签请求</h5>
                                    <p class="text-secondary mb-0">所有改签请求均已处理完毕</p>
                                </div>
                            </c:if>
                            <div id="change-requests">
                                <c:forEach items="${pendingChangeRequests}" var="ticket">
                                    <div class="card mb-3 shadow-sm card-hover border-info border-2">
                                        <div class="card-header bg-info bg-opacity-25 d-flex justify-content-between align-items-center">
                                            <span class="fw-bold">订单号: ${ticket.id}</span>
                                            <span class="badge bg-info text-dark">待处理</span>
                                        </div>
                                        <div class="card-body">
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary">车次:</span>
                                                    <span class="fw-bold">${ticket.train.trainNumber} ${ticket.train.trainType}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary">乘客:</span>
                                                    <span class="fw-bold">${ticket.passengerName}</span>
                                                </div>
                                            </div>
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary">身份证:</span>
                                                    <span>${fn:substring(ticket.passengerIdCard, 0, 6)}********${fn:substring(ticket.passengerIdCard, -4, -1)}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary">票价:</span>
                                                    <span class="fw-bold text-danger">¥${ticket.price}</span>
                                                </div>
                                            </div>
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary">出发站:</span>
                                                    <span class="fw-bold">${ticket.departureStation.stationName}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary">到达站:</span>
                                                    <span class="fw-bold">${ticket.arrivalStation.stationName}</span>
                                                </div>
                                            </div>
                                            <div class="row mb-2">
                                                <div class="col-6">
                                                    <span class="text-secondary"><i class="bi bi-clock me-1"></i>出发时间:</span>
                                                    <span>${ticket.departureDate} ${ticket.train.departureTime}</span>
                                                </div>
                                                <div class="col-6">
                                                    <span class="text-secondary"><i class="bi bi-flag me-1"></i>到达时间:</span>
                                                    <span>${ticket.train.arrivalTime}</span>
                                                </div>
                                            </div>
                                            <div class="mt-3 text-end">
                                                <button type="button" class="btn btn-success me-2 change-btn" data-ticket-id="${ticket.id}" data-approve="true">
                                                    <i class="bi bi-check-circle me-1"></i>同意
                                                </button>
                                                <button type="button" class="btn btn-danger change-btn" data-ticket-id="${ticket.id}" data-approve="false">
                                                    <i class="bi bi-x-circle me-1"></i>拒绝
                                                </button>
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
    </div>
</section>

<%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js?v=1"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js?v=1"></script>

<script>
    // 处理退票请求 - 使用URL重定向
    function processRefund(ticketId, approve) {
        if (confirm(approve ? '确定要同意退票吗？' : '确定要拒绝退票吗？')) {
            // 构建请求URL
            const url = 'http://localhost:8080/admin/tickets/process-refund/' + ticketId + '?approve=' + approve + '&t=' + new Date().getTime();
            // 重定向到后端接口
            window.location.href = url;
        }
    }
    
    // 处理改签请求 - 使用临时表单提交
    function processChange(ticketId, approve) {
        if (confirm(approve ? '确定要同意改签吗？' : '确定要拒绝改签吗？')) {
            // 创建临时表单
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'http://localhost:8080/admin/tickets/process-change/' + ticketId + '?t=' + new Date().getTime();

            // 添加参数
            const approveInput = document.createElement('input');
            approveInput.type = 'hidden';
            approveInput.name = 'approve';
            approveInput.value = approve;
            form.appendChild(approveInput);

            // 添加到文档并提交
            document.body.appendChild(form);
            form.submit();
        }
    }
    
    // 使用jQuery事件委托来处理按钮点击
    $(document).ready(function() {
        // 处理退票按钮点击
        $('.refund-btn').on('click', function() {
            var ticketId = $(this).data('ticket-id');
            var approve = $(this).data('approve');
            processRefund(ticketId, approve);
        });
        
        // 处理改签按钮点击
        $('.change-btn').on('click', function() {
            var ticketId = $(this).data('ticket-id');
            var approve = $(this).data('approve');
            processChange(ticketId, approve);
        });
    });
</script>
</body>
</html>