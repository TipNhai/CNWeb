<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper about-page">
    <!-- Hero Section -->
    <section class="about-hero" style="background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('${pageContext.request.contextPath}/web/images/pictures/beach-side.jpg') no-repeat center center; background-size: cover; height: 450px; display: flex; align-items: center; justify-content: center; text-align: center; color: white;">
        <div class="container slide-up-fade">
            <h1 class="display-3 fw-800 mb-3" style="font-family: 'Outfit', sans-serif;">Về Chúng Tôi</h1>
            <p class="fs-20 opacity-90 mx-auto" style="max-width: 700px;">BDSViệt - Người đồng hành tin cậy trên hành trình tìm kiếm không gian sống lý tưởng và cơ hội đầu tư bền vững.</p>
        </div>
    </section>

    <!-- Content Sections -->
    <section class="py-5">
        <div class="container container-web py-5">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6 slide-up-fade">
                    <div class="pe-lg-5">
                        <h2 class="fw-800 mb-4" style="color: #001d3d; font-size: 36px;">Câu Chuyện Của <span class="text-primary">BDSViệt</span></h2>
                        <p class="text-muted fs-18 mb-4">Được thành lập với khát vọng nâng tầm giá trị bất động sản Việt Nam, chúng tôi không chỉ cung cấp những căn hộ, văn phòng mà còn kiến tạo những tổ ấm hạnh phúc và môi trường làm việc chuyên nghiệp.</p>
                        <p class="text-muted fs-18 mb-5">Với hơn 10 năm kinh nghiệm, BDSViệt tự hào là đơn vị tiên phong trong việc áp dụng công nghệ số vào lĩnh vực bất động sản, giúp khách hàng tìm kiếm và giao dịch một cách minh bạch, nhanh chóng và hiệu quả nhất.</p>
                        
                        <div class="row g-4">
                            <div class="col-6">
                                <div class="stat-card">
                                    <h3 class="fw-800 text-primary mb-1">10+</h3>
                                    <p class="text-muted fs-14 m-0">Năm kinh nghiệm</p>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="stat-card">
                                    <h3 class="fw-800 text-primary mb-1">5K+</h3>
                                    <p class="text-muted fs-14 m-0">Dự án hoàn thiện</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 slide-up-fade">
                    <div class="rounded-4 overflow-hidden shadow-lg position-relative">
                        <img src="${pageContext.request.contextPath}/web/images/pictures/urban-area.jpg" alt="BDSViệt" class="img-fluid w-100" style="border-radius: 20px;">
                        <div class="experience-badge">
                            <span class="fs-24 fw-800 d-block">10</span>
                            <span class="fs-12 fw-600 d-block">Years Experience</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Mission & Vision -->
    <section class="py-5 bg-light">
        <div class="container container-web py-5">
            <div class="text-center mb-5 slide-up-fade">
                <h2 class="fw-800" style="color: #001d3d;">Tầm Nhìn & Sứ Mệnh</h2>
                <div class="mx-auto mt-3" style="width: 60px; height: 3px; background: #1a73e8; border-radius: 10px;"></div>
            </div>
            
            <div class="row g-4">
                <div class="col-md-4 slide-up-fade">
                    <div class="card h-100 p-4 border-0 shadow-sm hover-up text-center" style="border-radius: 20px;">
                        <div class="icon-circle mb-4 mx-auto text-primary bg-primary-light">
                            <i class="bi bi-eye-fill"></i>
                        </div>
                        <h4 class="fw-800 mb-3">Tầm Nhìn</h4>
                        <p class="text-muted">Trở thành nền tảng bất động sản số 1 Việt Nam, kết nối hàng triệu người dùng với những giá trị thực của bất động sản.</p>
                    </div>
                </div>
                <div class="col-md-4 slide-up-fade" style="animation-delay: 0.2s;">
                    <div class="card h-100 p-4 border-0 shadow-sm hover-up text-center" style="border-radius: 20px;">
                        <div class="icon-circle mb-4 mx-auto text-success bg-success-light">
                            <i class="bi bi-bullseye"></i>
                        </div>
                        <h4 class="fw-800 mb-3">Sứ Mệnh</h4>
                        <p class="text-muted">Mang lại sự minh bạch, tiện lợi và niềm tin tuyệt đối cho khách hàng trong mọi giao dịch bất động sản.</p>
                    </div>
                </div>
                <div class="col-md-4 slide-up-fade" style="animation-delay: 0.4s;">
                    <div class="card h-100 p-4 border-0 shadow-sm hover-up text-center" style="border-radius: 20px;">
                        <div class="icon-circle mb-4 mx-auto text-warning bg-warning-light">
                            <i class="bi bi-gem"></i>
                        </div>
                        <h4 class="fw-800 mb-3">Giá Trị Cốt Lõi</h4>
                        <p class="text-muted">Chân thực - Chuyên nghiệp - Sáng tạo - Tận tâm là những gì chúng tôi luôn hướng tới.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <style>
        .about-page {
            font-family: 'Outfit', sans-serif;
            background-color: #ffffff;
        }
        .fw-800 { font-weight: 800; }
        .slide-up-fade {
            animation: slideUpFade 0.8s ease-out forwards;
            opacity: 0;
            transform: translateY(30px);
        }
        @keyframes slideUpFade {
            to { opacity: 1; transform: translateY(0); }
        }
        .stat-card {
            padding: 20px;
            background: #fff;
            border-radius: 16px;
            border: 1px solid #edf2f7;
            text-align: center;
            transition: 0.3s;
        }
        .stat-card:hover {
            border-color: #1a73e8;
            transform: scale(1.05);
        }
        .experience-badge {
            position: absolute;
            bottom: 25px;
            right: 25px;
            background: #1a73e8;
            color: white;
            padding: 15px 25px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 20px rgba(26, 115, 232, 0.3);
            z-index: 2;
        }
        .hover-up {
            transition: all 0.3s ease;
        }
        .hover-up:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1) !important;
        }
        .icon-circle {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
        }
        .bg-primary-light { background-color: rgba(26, 115, 232, 0.1); }
        .bg-success-light { background-color: rgba(40, 167, 69, 0.1); }
        .bg-warning-light { background-color: rgba(255, 193, 7, 0.1); }
        .bg-light { background-color: #f8f9fa !important; }
    </style>
</div>
