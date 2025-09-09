<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // 设置页面标题和当前页面标识
    request.setAttribute("pageTitle", "编辑个人信息");
    request.setAttribute("currentPage", "profile");
%>
<%@ include file="includes/header.jsp" %>

    <!-- Edit Profile Section -->
    <section class="py-12 bg-light">
        <div class="container">
            <div class="max-w-2xl mx-auto bg-white rounded-xl shadow-lg overflow-hidden">
                <div class="bg-primary text-white p-6">
                    <h2 class="text-2xl font-bold text-center">编辑个人信息</h2>
                </div>
                <div class="p-6">
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger alert-dismissible fade show mb-6" role="alert">
                            ${errorMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>

                    <form:form modelAttribute="user" method="post" action="/users/update" class="space-y-6">
                        <input type="hidden" name="id" value="${user.id}">

                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label for="name" class="block text-gray-700 font-medium mb-2">真实姓名</label>
                                <form:input path="name" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary transition-all duration-200" id="name" placeholder="请输入真实姓名" />
                                <form:errors path="name" cssClass="error-message mt-1 text-red-500 text-sm" />
                            </div>
                            <div>
                                <label for="phone" class="block text-gray-700 font-medium mb-2">手机号码</label>
                                <form:input path="phone" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary transition-all duration-200" id="phone" placeholder="请输入手机号码" />
                                <form:errors path="phone" cssClass="error-message mt-1 text-red-500 text-sm" />
                            </div>
                            <div class="md:col-span-2">
                                <label for="email" class="block text-gray-700 font-medium mb-2">电子邮箱</label>
                                <form:input path="email" type="email" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary transition-all duration-200" id="email" placeholder="请输入电子邮箱" />
                                <form:errors path="email" cssClass="error-message mt-1 text-red-500 text-sm" />
                            </div>
                            <div class="md:col-span-2">
                                <label for="address" class="block text-gray-700 font-medium mb-2">联系地址</label>
                                <form:input path="address" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary transition-all duration-200" id="address" placeholder="请输入联系地址" />
                                <form:errors path="address" cssClass="error-message mt-1 text-red-500 text-sm" />
                            </div>
                        </div>

                        <div class="flex justify-between mt-8">
                            <a href="/users/profile" class="btn btn-secondary px-6 py-2 rounded-lg shadow-md hover:shadow-lg transition-all duration-300">
                                取消
                            </a>
                            <button type="submit" class="btn btn-primary px-6 py-2 rounded-lg shadow-md hover:shadow-lg transition-all duration-300">
                                保存修改
                            </button>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </section>

<%@ include file="includes/footer.jsp" %>