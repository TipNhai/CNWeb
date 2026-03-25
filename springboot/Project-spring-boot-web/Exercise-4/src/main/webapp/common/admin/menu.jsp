<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>

<!-- SIDEBAR -->
<aside class="admin-sidebar" id="adminSidebar">
    <nav class="sidebar-nav">
        <ul class="list-unstyled" style="padding: 0;">

            <!-- Dashboard -->
            <li class="sidebar-nav-item">
                <a href="/admin/home" class="sidebar-nav-link">
                    <i class="bi bi-speedometer2"></i>
                    <span>Dashboard</span>
                </a>
            </li>

            <!-- Quản Lý Tòa Nhà -->
            <li class="sidebar-nav-item">
                <span class="sidebar-section-title">Quản lý</span>
            </li>
            <li class="sidebar-nav-item">
                <a href="#menuBuilding"
                   class="sidebar-nav-link"
                   data-bs-toggle="collapse"
                   aria-expanded="false"
                   aria-controls="menuBuilding">
                    <i class="bi bi-buildings"></i>
                    <span>Tòa Nhà</span>
                    <i class="bi bi-chevron-right sidebar-arrow"></i>
                </a>
                <div class="collapse sidebar-submenu" id="menuBuilding">
                    <ul class="list-unstyled">
                        <li>
                            <a href="/admin/building-list" class="sidebar-submenu-link">
                                <i class="bi bi-list-ul"></i>
                                Danh sách tòa nhà
                            </a>
                        </li>
                        <li>
                            <a href="/admin/building-edit" class="sidebar-submenu-link">
                                <i class="bi bi-plus-circle"></i>
                                Thêm tòa nhà
                            </a>
                        </li>
                    </ul>
                </div>
            </li>

            <!-- Quản Lý Tài Khoản -->
            <li class="sidebar-nav-item">
                <a href="#menuUser"
                   class="sidebar-nav-link"
                   data-bs-toggle="collapse"
                   aria-expanded="false"
                   aria-controls="menuUser">
                    <i class="bi bi-people"></i>
                    <span>Tài Khoản</span>
                    <i class="bi bi-chevron-right sidebar-arrow"></i>
                </a>
                <div class="collapse sidebar-submenu" id="menuUser">
                    <ul class="list-unstyled">
                        <li>
                            <a href="/admin/user-list" class="sidebar-submenu-link">
                                <i class="bi bi-list-ul"></i>
                                Danh sách tài khoản
                            </a>
                        </li>
                        <li>
                            <a href="/admin/user-edit" class="sidebar-submenu-link">
                                <i class="bi bi-person-plus"></i>
                                Thêm tài khoản
                            </a>
                        </li>
                    </ul>
                </div>
            </li>

            <!-- Divider -->
            <li class="sidebar-nav-item" style="border-top: 1px solid rgba(255,255,255,.06); margin: 12px 0;"></li>

            <!-- Link về trang chủ web -->
            <li class="sidebar-nav-item">
                <a href="/trang-chu" target="_blank" class="sidebar-nav-link">
                    <i class="bi bi-box-arrow-up-right"></i>
                    <span>Xem trang web</span>
                </a>
            </li>

        </ul>
    </nav>
</aside>

<script>
    // Highlight active menu item
    document.addEventListener('DOMContentLoaded', function () {
        var currentPath = window.location.pathname;
        document.querySelectorAll('.sidebar-nav-link, .sidebar-submenu-link').forEach(function (link) {
            if (link.getAttribute('href') && currentPath.includes(link.getAttribute('href').split('?')[0])) {
                link.classList.add('active');
                // Auto-expand parent collapse
                var parentCollapse = link.closest('.sidebar-submenu');
                if (parentCollapse) {
                    var bsCollapse = new bootstrap.Collapse(parentCollapse, { toggle: false });
                    bsCollapse.show();
                    // Mark parent toggle as expanded
                    var parentToggle = document.querySelector('[data-bs-target="#' + parentCollapse.id + '"]') ||
                                       document.querySelector('[aria-controls="' + parentCollapse.id + '"]');
                    if (parentToggle) parentToggle.setAttribute('aria-expanded', 'true');
                }
            }
        });
    });
</script>