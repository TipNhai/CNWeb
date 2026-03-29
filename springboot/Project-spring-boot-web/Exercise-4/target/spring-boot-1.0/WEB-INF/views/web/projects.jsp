<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper projects-page">
    <!-- Hero Section -->
    <section class="projects-hero" style="background: linear-gradient(rgba(0,13,61,0.6), rgba(0,13,61,0.6)), url('${pageContext.request.contextPath}/web/images/pictures/urban-area.jpg') no-repeat center center; background-size: cover; height: 400px; display: flex; align-items: center; justify-content: center; text-align: center; color: white;">
        <div class="container slide-up-fade">
            <h1 class="display-3 fw-800 mb-3" style="font-family: 'Outfit', sans-serif;">Dự Án Nổi Bật</h1>
            <p class="fs-20 opacity-90 mx-auto" style="max-width: 700px;">Khám phá các dự án bất động sản đẳng cấp, kiến tạo những chuẩn mực sống mới tại Việt Nam.</p>
        </div>
    </section>

    <!-- Projects Grid -->
    <section class="py-5 bg-white">
        <div class="container container-web py-5">
            <div class="d-flex justify-content-between align-items-end mb-5 slide-up-fade">
                <div>
                    <h2 class="fw-800 mb-2" style="color: #001d3d; font-size: 32px;">Danh Sách Dự Án</h2>
                    <p class="text-muted fs-16 m-0">Chúng tôi tự hào mang đến những giải pháp an cư và đầu tư tốt nhất.</p>
                </div>
                <div class="filter-controls d-none d-md-flex gap-3">
                    <button class="btn btn-outline-primary active px-4" style="border-radius: 50px; font-weight: 700;">Tất cả</button>
                    <button class="btn btn-outline-secondary px-4" style="border-radius: 50px; font-weight: 700;">Hoàn thiện</button>
                    <button class="btn btn-outline-secondary px-4" style="border-radius: 50px; font-weight: 700;">Đang mở bán</button>
                </div>
            </div>

            <div class="row g-4">
                <c:forEach var="item" items="${buildings}" varStatus="loop">
                    <div class="col-lg-4 col-md-6 slide-up-fade" style="animation-delay: ${loop.index * 0.1}s;">
                        <div class="project-card h-100 border-0 shadow-sm" style="border-radius: 20px; overflow: hidden; background: #fff; transition: 0.3s; border: 1px solid #edf2f7 !important;">
                            <div class="project-img-wrapper" style="height: 250px; position: relative;">
                                <div class="badge-status" style="position: absolute; top: 15px; left: 15px; z-index: 10; background: #35bf76; color: white; padding: 5px 15px; border-radius: 50px; font-size: 11px; font-weight: 800; text-transform: uppercase;">Mở bán</div>
                                
                                <c:choose>
                                    <c:when test="${not empty item.image}">
                                        <img src="<c:url value='${item.image}'/>" alt="${item.name}" class="w-100 h-100" style="object-fit: cover; transition: 0.5s;">
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="defaultImage" value="urban-area.jpg"/>
                                        <c:if test="${loop.index % 3 == 1}"><c:set var="defaultImage" value="luxury-residence.jpg"/></c:if>
                                        <c:if test="${loop.index % 3 == 2}"><c:set var="defaultImage" value="acm-building.jpg"/></c:if>
                                        <img src="${pageContext.request.contextPath}/web/images/pictures/${defaultImage}" alt="${item.name}" class="w-100 h-100" style="object-fit: cover; transition: 0.5s;">
                                    </c:otherwise>
                                </c:choose>
                                
                                <div class="project-overlay">
                                    <a href="#" class="btn btn-light btn-sm fw-800" style="border-radius: 8px;">Chi tiết <i class="bi bi-arrow-right"></i></a>
                                </div>
                            </div>
                            <div class="project-info p-4">
                                <span class="text-primary fw-700 fs-13 text-uppercase mb-2 d-block">Cao cấp</span>
                                <h3 class="fw-800 mb-2" style="font-size: 18px; color: #001d3d; min-height: 48px;">${item.name}</h3>
                                <div class="d-flex align-items-center text-muted mb-4 fs-14">
                                    <i class="bi bi-geo-alt-fill me-1"></i> ${item.address}
                                </div>
                                <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                                    <div class="price-info">
                                        <span class="d-block fs-12 text-muted fw-600">Giá từ</span>
                                        <span class="fs-18 fw-800 text-dark">${item.rentPrice} Tỷ</span>
                                    </div>
                                    <div class="project-stats d-flex gap-3">
                                        <div class="text-center">
                                            <i class="bi bi-bounding-box-circles d-block text-muted"></i>
                                            <span class="fs-11 fw-700">${item.floorArea}m²</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="py-5 mb-5" style="background: #f8f9fa;">
        <div class="container py-4 text-center">
            <h2 class="fw-800 mb-3" style="color: #001d3d;">Bạn đang tìm kiếm cơ hội đầu tư?</h2>
            <p class="text-muted mb-4 mx-auto fs-16" style="max-width: 600px;">Liên hệ ngay với đội ngũ chuyên gia của chúng tôi để nhận bảng giá và thông tin chi tiết nhất về các dự án tiềm năng.</p>
            <a href="<c:url value='/lien-he'/>" class="btn btn-primary px-5 py-3 fw-800 shadow-lg" style="border-radius: 12px;">Nhận Tư Vấn Ngay</a>
        </div>
    </section>

    <style>
        .projects-page { font-family: 'Outfit', sans-serif; }
        .projects-page .fw-800 { font-weight: 800; }
        .projects-page .slide-up-fade {
            animation: slideUpFade 0.8s ease-out forwards;
            opacity: 0; transform: translateY(30px);
        }
        @keyframes slideUpFade { to { opacity: 1; transform: translateY(0); } }
        
        .projects-page .project-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.1) !important;
            border-color: #1a73e8 !important;
        }
        .projects-page .project-card:hover .project-img-wrapper img { transform: scale(1.1); }
        
        .projects-page .project-overlay {
            position: absolute; top:0; left:0; width: 100%; height: 100%;
            background: rgba(0,29,61,0.4); display: flex; align-items: center; justify-content: center;
            opacity: 0; transition: 0.3s; z-index: 5;
        }
        .projects-page .project-card:hover .project-overlay { opacity: 1; }
        
        .projects-page .bg-primary-light { background-color: rgba(26, 115, 232, 0.1); }
    </style>
</div>
