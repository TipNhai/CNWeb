<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.javaweb.security.utils.SecurityUtils" %>
        <%@include file="/common/taglib.jsp" %>

            <!-- HEADER SECTION -->
            <header class="main-header">
                <!-- Top Bar -->
                <div class="top-bar">
                    <div class="container d-flex justify-content-between align-items-center py-2">
                        <div class="top-left d-flex align-items-center gap-3 fs-13">
                            <div class="currency-lang">
                                <img src="https://upload.wikimedia.org/wikipedia/commons/2/21/Flag_of_Vietnam.svg"
                                    width="20" class="me-1" alt="VN">
                                <span class="fw-600">VND | VI</span>
                            </div>
                            <a href="#" class="text-dark"><i class="bi bi-headset me-1"></i>Hỗ trợ</a>
                            <a href="#" class="text-dark"><i class="bi bi-calendar-check me-1"></i>Đặt chỗ của tôi</a>
                        </div>
                        <div class="top-right d-flex align-items-center gap-2">
                            <security:authorize access="isAnonymous()">
                                <a href="<c:url value='/login'/>" class="btn btn-sm btn-outline-primary px-3 fw-600"
                                    style="border-radius: 8px;">Đăng Nhập</a>
                                <a href="#" class="btn btn-sm btn-primary px-3 fw-600" style="border-radius: 8px;">Đăng
                                    Ký</a>
                            </security:authorize>
                            <security:authorize access="isAuthenticated()">
                                <div class="nav-user d-flex align-items-center gap-2">
                                    <div class="avatar-sm">
                                        <%= SecurityUtils.getPrincipal().getUsername().substring(0,1).toUpperCase() %>
                                    </div>
                                    <span class="fw-600 fs-13">
                                        <%= SecurityUtils.getPrincipal().getUsername() %>
                                    </span>
                                    <a href="<c:url value='/logout'/>" class="btn btn-sm btn-light fs-12 ms-2">Thoát</a>
                                </div>
                            </security:authorize>
                        </div>
                    </div>
                </div>

                <!-- Main Navigation -->
                <nav class="web-navbar py-3 shadow-sm bg-white border-bottom">
                    <div class="container d-flex justify-content-between align-items-center">
                        <!-- Brand -->
                        <a class="brand d-flex align-items-center text-decoration-none" href="/trang-chu">
                            <div class="brand-icon me-2" style="color: #1a73e8; font-size: 1.8rem;">
                                <i class="bi bi-buildings-fill"></i>
                            </div>
                            <span class="brand-name fs-22 fw-800"
                                style="color: #001d3d; letter-spacing: -0.5px;">BDS<span
                                    style="color: #1a73e8;">Việt</span></span>
                        </a>

                        <!-- Nav Links -->
                        <ul class="nav-menu d-none d-lg-flex list-unstyled m-0 gap-4">
                            <li><a href="<c:url value='/san-pham'/>">Căn hộ</a></li>
                            <li><a href="<c:url value='/lien-he'/>">Liên hệ</a></li>
                            <li><a href="<c:url value='/gioi-thieu'/>">Giới thiệu</a></li>
                            <li><a href="<c:url value='/du-an'/>">Dự án</a></li>
                            <li><a href="<c:url value='/van-phong'/>">Văn phòng</a></li>
                            <li><a href="<c:url value='/tin-tuc'/>">Tin tức</a></li>
                            <li><a href="<c:url value='/thiet-ke'/>">Thiết kế</a></li>
                        </ul>

                        <!-- Mobile Toggle -->
                        <button class="d-lg-none btn border-0" id="navHamburger">
                            <i class="bi bi-list fs-2"></i>
                        </button>
                    </div>
                </nav>
            </header>

            <style>
                .main-header {
                    position: sticky;
                    top: 0;
                    z-index: 1000;
                    font-family: 'Outfit', sans-serif;
                }

                .top-bar {
                    background: #f8f9fa;
                    border-bottom: 1px solid #edf2f7;
                }

                .top-bar a {
                    text-decoration: none;
                    transition: color 0.2s;
                }

                .top-bar a:hover {
                    color: #1a73e8 !important;
                }

                @media (max-width: 768px) {
                    .top-bar .top-left {
                        display: none !important;
                    }

                    .top-bar .container {
                        justify-content: center !important;
                    }
                }

                .nav-menu a {
                    text-decoration: none;
                    color: #4a5568;
                    font-weight: 600;
                    font-size: 15px;
                    padding-bottom: 5px;
                    border-bottom: 2px solid transparent;
                    transition: all 0.2s ease;
                }

                .nav-menu a:hover,
                .nav-menu a.active {
                    color: #1a73e8;
                    border-bottom-color: #1a73e8;
                }

                .avatar-sm {
                    width: 32px;
                    height: 32px;
                    background: #1a73e8;
                    color: white;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 700;
                    font-size: 14px;
                }
            </style>

            <!-- Mobile Menu Overlay -->
            <div class="mobile-menu-overlay" id="mobileMenuOverlay"></div>

            <!-- Mobile Menu -->
            <div class="mobile-menu" id="mobileMenu">
                <a href="/trang-chu">Trang chủ</a>
                <a href="<c:url value='/san-pham'/>">Sản phẩm</a>
                <a href="<c:url value='/tin-tuc'/>">Tin tức</a>
                <a href="<c:url value='/lien-he'/>">Liên hệ</a>
                <security:authorize access="isAnonymous()">
                    <a href="<c:url value='/login'/>">Đăng nhập</a>
                </security:authorize>
                <security:authorize access="isAuthenticated()">
                    <a href="<c:url value='/logout'/>">Đăng xuất</a>
                </security:authorize>
            </div>