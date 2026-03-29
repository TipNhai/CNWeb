<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper offices-page">
    <!-- Hero Section -->
    <section class="offices-hero" style="background: linear-gradient(rgba(0,10,40,0.7), rgba(0,10,40,0.7)), url('${pageContext.request.contextPath}/web/images/pictures/acm-building.jpg') no-repeat center center; background-size: cover; height: 400px; display: flex; align-items: center; justify-content: center; text-align: center; color: white;">
        <div class="container slide-up-fade">
            <h1 class="display-3 fw-800 mb-3" style="font-family: 'Outfit', sans-serif;">Không Gian Văn Phòng</h1>
            <p class="fs-20 opacity-90 mx-auto" style="max-width: 700px;">Nâng tầm hiệu suất làm việc với những không gian văn phòng hiện đại, chuyên nghiệp và đầy cảm hứng.</p>
        </div>
    </section>

    <!-- Content Sections -->
    <section class="py-5 bg-white">
        <div class="container container-web py-5">
            <div class="row g-5 align-items-center mb-5">
                <div class="col-lg-6 slide-up-fade">
                    <h2 class="fw-800 mb-4" style="color: #001d3d; font-size: 32px;">Giải Pháp Văn Phòng <span class="text-primary">Toàn Diện</span></h2>
                    <p class="text-muted fs-18 mb-4">BDSViệt cung cấp đa dạng các loại hình văn phòng từ văn phòng truyền thống đến không gian làm việc chung (coworking space), đáp ứng mọi nhu cầu của doanh nghiệp từ khởi nghiệp đến các tập đoàn lớn.</p>
                    <ul class="list-unstyled d-flex flex-column gap-3 mb-5">
                        <li class="d-flex align-items-center gap-3">
                            <i class="bi bi-check-circle-fill text-primary fs-20"></i>
                            <span class="fw-600">Vị trí đắc địa tại trung tâm các thành phố lớn.</span>
                        </li>
                        <li class="d-flex align-items-center gap-3">
                            <i class="bi bi-check-circle-fill text-primary fs-20"></i>
                            <span class="fw-600">Hạ tầng công nghệ hiện đại, kết nối tốc độ cao.</span>
                        </li>
                        <li class="d-flex align-items-center gap-3">
                            <i class="bi bi-check-circle-fill text-primary fs-20"></i>
                            <span class="fw-600">Dịch vụ quản lý tòa nhà tiêu chuẩn quốc tế.</span>
                        </li>
                    </ul>
                    <a href="<c:url value='/lien-he'/>" class="btn btn-primary px-5 py-3 fw-800" style="border-radius: 12px;">Liên Hệ Tư Vấn</a>
                </div>
                <div class="col-lg-6 slide-up-fade">
                    <img src="${pageContext.request.contextPath}/web/images/pictures/acm-building.jpg" alt="Office Space" class="img-fluid rounded-4 shadow-lg">
                </div>
            </div>

            <div class="row g-4 pt-5">
                <div class="col-12 text-center mb-4 slide-up-fade">
                    <h2 class="fw-800" style="color: #001d3d;">Văn Phòng Nổi Bật</h2>
                    <div class="mx-auto mt-3" style="width: 50px; height: 3px; background: #1a73e8; border-radius: 10px;"></div>
                </div>
                
                <c:forEach var="item" items="${buildings}" varStatus="loop" begin="0" end="5">
                    <div class="col-lg-4 col-md-6 slide-up-fade" style="animation-delay: ${loop.index * 0.1}s;">
                        <div class="office-card h-100 border-0 shadow-sm" style="border-radius: 20px; overflow: hidden; background: #fff; transition: 0.3s; border: 1px solid #edf2f7 !important;">
                            <div class="office-img-wrapper" style="height: 200px; position: relative;">
                                <img src="${pageContext.request.contextPath}/web/images/pictures/acm-building.jpg" alt="Office" class="w-100 h-100" style="object-fit: cover;">
                                <div class="price-badge" style="position: absolute; bottom: 15px; right: 15px; background: #1a73e8; color: white; padding: 5px 15px; border-radius: 50px; font-weight: 700; font-size: 14px;">${item.rentPrice} Tỷ</div>
                            </div>
                            <div class="p-4">
                                <h4 class="fw-800 mb-2" style="font-size: 18px; color: #001d3d;">${item.name}</h4>
                                <p class="text-muted fs-14 mb-3"><i class="bi bi-geo-alt-fill me-1"></i> ${item.address}</p>
                                <div class="d-flex align-items-center gap-3 pt-3 border-top">
                                    <div class="d-flex align-items-center gap-2">
                                        <i class="bi bi-layers text-primary"></i>
                                        <span class="fs-13 fw-600">${item.numberOfBasement} Hầm</span>
                                    </div>
                                    <div class="d-flex align-items-center gap-2">
                                        <i class="bi bi-building text-primary"></i>
                                        <span class="fs-13 fw-600">${item.floorArea} m²</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <style>
        .offices-page { font-family: 'Outfit', sans-serif; }
        .offices-page .fw-800 { font-weight: 800; }
        .offices-page .slide-up-fade {
            animation: slideUpFade 0.8s ease-out forwards;
            opacity: 0; transform: translateY(30px);
        }
        @keyframes slideUpFade { to { opacity: 1; transform: translateY(0); } }
        
        .offices-page .office-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.1) !important;
            border-color: #1a73e8 !important;
        }
    </style>
</div>
