<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<%@ page import="com.javaweb.security.utils.SecurityUtils" %>

<!-- TOP NAVBAR -->
<nav class="admin-navbar" id="adminNavbar">
    <!-- Left: Toggle + Brand -->
    <div class="d-flex align-items-center gap-3">
        <button class="sidebar-toggle-btn" id="sidebarToggleBtn" title="Toggle Sidebar">
            <i class="bi bi-list fs-5"></i>
        </button>
        <a href="/admin/home" class="nav-brand text-decoration-none">
            <div class="brand-icon">
                <i class="bi bi-buildings-fill"></i>
            </div>
            <span>Quản Trị</span>
        </a>
    </div>

    <!-- Right: User Dropdown -->
    <div class="nav-right">
        <div class="user-dropdown dropdown">
            <button class="dropdown-toggle-btn dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                <div class="avatar">
                    <%= SecurityUtils.getPrincipal().getFullName().substring(0, 1).toUpperCase() %>
                </div>
                <span class="d-none d-md-inline"><%= SecurityUtils.getPrincipal().getFullName() %></span>
                <i class="bi bi-chevron-down fs-xs opacity-75"></i>
            </button>
            <ul class="dropdown-menu dropdown-menu-end">
                <li>
                    <a class="dropdown-item" href="/admin/profile-<%= SecurityUtils.getPrincipal().getUsername() %>">
                        <i class="bi bi-person-circle text-primary"></i>
                        Thông tin tài khoản
                    </a>
                </li>
                <li>
                    <a class="dropdown-item" href="<c:url value='/admin/profile-password'/>">
                        <i class="bi bi-key text-warning"></i>
                        Đổi mật khẩu
                    </a>
                </li>
                <li><hr class="dropdown-divider"></li>
                <li>
                    <a class="dropdown-item text-danger" href="<c:url value='/logout'/>">
                        <i class="bi bi-box-arrow-right"></i>
                        Đăng xuất
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>