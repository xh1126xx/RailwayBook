<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle", "个人中心");
    request.setAttribute("currentPage", "profile");
%>
<%@ include file="includes/header.jsp" %>

<!-- Profile Section -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7 col-md-9">
                <div class="card shadow-lg rounded-4 overflow-hidden">
                    <div class="card-header bg-primary text-white text-center py-4 rounded-top-4">
                        <h2 class="mb-0">个人中心</h2>
                    </div>
                    <div class="card-body p-4">
                        <c:if test="${not empty successMessage}">
                            <div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
                                ${successMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        <div class="text-center mb-4">
                            <div class="mx-auto mb-3" style="width:96px;height:96px;">
                                <div class="bg-light rounded-circle d-flex align-items-center justify-content-center" style="width:96px;height:96px;">
                                    <i class="bi bi-person" style="font-size:3rem;color:#adb5bd;"></i>
                                </div>
                            </div>
                            <h3 class="fw-bold mb-1">${user.name}</h3>
                            <p class="text-secondary mb-0">${user.username}</p>
                        </div>
                        <div class="mb-4">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span class="text-secondary">真实姓名</span>
                                    <span class="fw-medium">${user.name}</span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span class="text-secondary">身份证号</span>
                                    <span class="fw-medium">${user.idCard}</span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span class="text-secondary">手机号码</span>
                                    <span class="fw-medium">${user.phone}</span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span class="text-secondary">电子邮箱</span>
                                    <span class="fw-medium">${user.email}</span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span class="text-secondary">注册时间</span>
                                    <span class="fw-medium">${user.createdAt}</span>
                                </li>
                            </ul>
                        </div>
                        <div class="text-center">
                            <a href="/users/edit" class="btn btn-primary px-5 py-2 rounded-pill shadow-sm">
                                编辑个人信息
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="includes/footer.jsp" %>