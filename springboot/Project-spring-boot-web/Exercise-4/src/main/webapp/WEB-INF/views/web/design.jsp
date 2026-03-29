<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper design-page">
    <!-- Hero Section -->
    <section class="design-hero" style="background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('${pageContext.request.contextPath}/web/images/pictures/luxury-residence.jpg') no-repeat center center; background-size: cover; height: 500px; display: flex; align-items: center; justify-content: center; text-align: center; color: white;">
        <div class="container slide-up-fade">
            <h1 class="display-2 fw-800 mb-3" style="font-family: 'Outfit', sans-serif;">Kiến Trúc & Nội Thất</h1>
            <p class="fs-22 opacity-90 mx-auto" style="max-width: 800px;">Kiến tạo không gian sống đẳng cấp, tinh tế và đậm chất cá nhân qua những giải pháp thiết kế đột phá.</p>
        </div>
    </section>

    <!-- Design Services -->
    <section class="py-5 bg-white">
        <div class="container container-web py-5">
            <div class="row g-4 mb-5">
                <div class="col-md-4 slide-up-fade">
                    <div class="service-card p-5 h-100 shadow-sm border-0" style="border-radius: 30px; background: #fbfbfb; transition: 0.4s;">
                        <div class="icon-box mb-4" style="font-size: 40px; color: #1a73e8;"><i class="bi bi-house-door"></i></div>
                        <h3 class="fw-800 mb-3">Kiến Trúc</h3>
                        <p class="text-muted">Thiết kế ý tưởng và hồ sơ kỹ thuật thi công cho các công trình nhà ở, biệt thự và tòa nhà thương mại.</p>
                    </div>
                </div>
                <div class="col-md-4 slide-up-fade" style="animation-delay: 0.1s;">
                    <div class="service-card p-5 h-100 shadow-sm border-0" style="border-radius: 30px; background: #fbfbfb; transition: 0.4s;">
                        <div class="icon-box mb-4" style="font-size: 40px; color: #35bf76;"><i class="bi bi-palette"></i></div>
                        <h3 class="fw-800 mb-3">Nội Thất</h3>
                        <p class="text-muted">Giải pháp không gian sống thông minh, lựa chọn vật liệu cao cấp và tối ưu hóa công năng sử dụng.</p>
                    </div>
                </div>
                <div class="col-md-4 slide-up-fade" style="animation-delay: 0.2s;">
                    <div class="service-card p-5 h-100 shadow-sm border-0" style="border-radius: 30px; background: #fbfbfb; transition: 0.4s;">
                        <div class="icon-box mb-4" style="font-size: 40px; color: #ffca28;"><i class="bi bi-gem"></i></div>
                        <h3 class="fw-800 mb-3">Cảnh Quan</h3>
                        <p class="text-muted">Tạo dựng hệ sinh thái xanh, hài hòa với thiên nhiên và kiến trúc tổng thể của công trình.</p>
                    </div>
                </div>
            </div>

            <!-- Showcase Grid -->
            <div class="text-center mb-5 slide-up-fade">
                <h2 class="fw-800" style="color: #001d3d;">Dự Án Thiết Kế Tiêu Biểu</h2>
                <p class="text-muted">Những tác phẩm nghệ thuật kiến trúc do đội ngũ BDSViệt thực hiện.</p>
            </div>

            <div class="row g-4">
                <c:forEach var="item" items="${buildings}" varStatus="loop" begin="0" end="5">
                    <div class="col-lg-4 col-md-6 slide-up-fade" style="animation-delay: ${loop.index * 0.1}s;">
                        <div class="design-card position-relative overflow-hidden" style="border-radius: 20px; height: 350px;">
                            <img src="${pageContext.request.contextPath}/web/images/pictures/luxury-residence.jpg" alt="Design" class="w-100 h-100" style="object-fit: cover; transition: 0.6s;">
                            <div class="design-overlay p-4 d-flex flex-column justify-content-end" style="position: absolute; top:0; left:0; width:100%; height:100%; background: linear-gradient(to top, rgba(0,0,0,0.8), transparent); color: white; opacity: 0; transition: 0.4s;">
                                <h4 class="fw-800 mb-1">${item.name}</h4>
                                <p class="fs-14 opacity-75 mb-0">${item.address}</p>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- Contact CTA -->
    <section class="py-5 bg-dark text-white">
        <div class="container py-5 text-center slide-up-fade">
            <h2 class="fw-800 mb-4">Khát vọng kiến tạo không gian mơ ước của bạn?</h2>
            <p class="fs-18 opacity-75 mb-5 mx-auto" style="max-width: 600px;">Hãy để các kiến trúc sư hàng đầu của chúng tôi đồng hành cùng bạn hiện thực hóa ý tưởng của mình.</p>
            <a href="<c:url value='/lien-he'/>" class="btn btn-primary px-5 py-3 fw-800 shadow-lg" style="border-radius: 12px;">Bắt Đầu Dự Án Ngay</a>
        </div>
    </section>

    <style>
        .design-page { font-family: 'Outfit', sans-serif; }
        .design-page .fw-800 { font-weight: 800; }
        .design-page .slide-up-fade {
            animation: slideUpFade 0.8s ease-out forwards;
            opacity: 0; transform: translateY(30px);
        }
        @keyframes slideUpFade { to { opacity: 1; transform: translateY(0); } }
        
        .design-page .service-card:hover {
            transform: translateY(-10px);
            background: #fff !important;
            box-shadow: 0 20px 40px rgba(0,0,0,0.08) !important;
        }
        
        .design-page .design-card:hover img { transform: scale(1.1); }
        .design-page .design-card:hover .design-overlay { opacity: 1; }
    </style>
</div>
