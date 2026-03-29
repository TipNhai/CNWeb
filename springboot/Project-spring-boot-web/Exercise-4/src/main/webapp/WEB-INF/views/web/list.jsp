<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper" style="font-family: 'Outfit', sans-serif; background: #f8fafc;">
    <!-- BREADCRUMB / INTRO -->
    <section class="intro py-5" style="background: linear-gradient(rgba(0, 29, 61, 0.85), rgba(0, 29, 61, 0.85)), url('${pageContext.request.contextPath}/web/images/pictures/apartment.png') no-repeat center center; background-size: cover; min-height: 280px; display: flex; align-items: center;">
        <div class="container container-web text-center py-4">
            <h1 class="display-4 fw-800 text-white mb-3" style="text-shadow: 0 2px 10px rgba(0,0,0,0.3);">Danh sách Bất động sản</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb justify-content-center bg-transparent p-0 mb-0">
                    <li class="breadcrumb-item"><a href="<c:url value='/trang-chu'/>" class="text-white opacity-70 text-decoration-none">Trang chủ</a></li>
                    <li class="breadcrumb-item active text-white fw-600" aria-current="page">Sản phẩm</li>
                </ol>
            </nav>
        </div>
    </section>

    <!-- MAIN CONTENT -->
    <div class="container container-web py-5">
        <div class="row g-4">
            <!-- Advanced Filter Bar -->
            <div class="col-12">
                <div class="filter-card p-4 shadow-sm border-0 mb-5" style="border-radius: 24px; background: white; border: 1px solid #edf2f7 !important;">
                    <form action="<c:url value='/san-pham'/>" method="GET" class="row g-3 align-items-end">
                        <div class="col-12 col-md-3">
                            <label class="form-label fw-800 fs-12 text-uppercase text-muted mb-2" style="letter-spacing: 1px;">Địa điểm</label>
                            <div class="input-group" style="background: #f1f5f9; border-radius: 12px; overflow: hidden; border: 1px solid #e2e8f0;">
                                <span class="input-group-text bg-transparent border-0"><i class="bi bi-geo-alt text-primary"></i></span>
                                <select class="form-select border-0 bg-transparent py-2 fs-14 fw-600 shadow-none" name="district" style="cursor: pointer;">
                                    <option value="">Tất cả Quận/Huyện</option>
                                    <c:forEach var="item" items="${districts}">
                                        <option value="${item.key}" ${model.district == item.key ? 'selected' : ''}>${item.value}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="col-12 col-md-3">
                            <label class="form-label fw-800 fs-12 text-uppercase text-muted mb-2" style="letter-spacing: 1px;">Loại hình</label>
                            <div class="input-group" style="background: #f1f5f9; border-radius: 12px; overflow: hidden; border: 1px solid #e2e8f0;">
                                <span class="input-group-text bg-transparent border-0"><i class="bi bi-grid text-primary"></i></span>
                                <select class="form-select border-0 bg-transparent py-2 fs-14 fw-600 shadow-none" name="typeCode" style="cursor: pointer;">
                                    <option value="">Tất cả Bất động sản</option>
                                    <c:forEach var="item" items="${buildingTypes}">
                                        <option value="${item.key}" ${not empty model.typeCode && fn:contains(model.typeCode, item.key) ? 'selected' : ''}>${item.value}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label fw-800 fs-12 text-uppercase text-muted mb-2" style="letter-spacing: 1px;">Tìm kiếm</label>
                            <div class="input-group" style="background: #f1f5f9; border-radius: 12px; overflow: hidden; border: 1px solid #e2e8f0;">
                                <span class="input-group-text bg-transparent border-0"><i class="bi bi-search text-primary"></i></span>
                                <input type="text" name="name" class="form-control border-0 bg-transparent py-2 fs-14 fw-600 shadow-none" placeholder="Tên dự án, địa chỉ..." value="${model.name}">
                            </div>
                        </div>
                        <div class="col-12 col-md-2">
                            <button type="submit" class="btn btn-primary w-100 fw-800 shadow-sm" style="height: 46px; border-radius: 12px; background: #f27a21; border: none;">
                                <i class="bi bi-sliders me-2"></i> LỌC KẾT QUẢ
                            </button>
                        </div>
                    </form>
                </div>

                <!-- Result Info -->
                <div class="d-flex justify-content-between align-items-center mb-4 px-2">
                    <h4 class="fw-800 m-0" style="color: #001d3d; font-size: 20px;">
                        <c:choose>
                            <c:when test="${not empty products}">${fn:length(products)} Kết quả tìm thấy</c:when>
                            <c:otherwise>Kết quả tìm kiếm</c:otherwise>
                        </c:choose>
                    </h4>
                    <div class="sort-options fs-13 fw-600 text-muted d-flex align-items-center gap-2">
                        Sắp xếp: 
                        <select class="form-select form-select-sm border-0 bg-transparent fw-800 text-primary shadow-none p-0 w-auto" style="cursor: pointer;">
                            <option>Mới nhất</option>
                            <option>Giá thấp đến cao</option>
                            <option>Giá cao đến thấp</option>
                        </select>
                    </div>
                </div>

                <!-- PROPERTY GRID -->
                <div class="row g-4">
                    <c:forEach var="item" items="${products}" varStatus="loop">
                        <div class="col-md-6 col-lg-4">
                            <div class="property-card h-100 border-0 shadow-sm" style="border-radius: 20px; overflow: hidden; background: #fff; transition: 0.3s; border: 1px solid #edf2f7 !important;">
                                <div class="card-img-wrapper" style="height: 220px; position: relative;">
                                    <!-- Location Badge -->
                                    <div style="position: absolute; top: 15px; left: 15px; z-index: 10; background: rgba(0,0,0,0.6); color: white; padding: 5px 15px; border-radius: 25px; font-size: 11px; font-weight: 700; backdrop-filter: blur(5px);">
                                        <i class="bi bi-geo-alt-fill me-1"></i> ${item.address}
                                    </div>
                                    
                                    <c:choose>
                                        <c:when test="${not empty item.image}">
                                            <img src="<c:url value='${item.image}'/>" alt="${item.name}" class="w-100 h-100" style="object-fit: cover;" loading="lazy">
                                        </c:when>
                                        <c:otherwise>
                                            <c:set var="defaultImage" value="urban-area.jpg"/>
                                            <c:if test="${loop.index % 3 == 1}"><c:set var="defaultImage" value="luxury-residence.jpg"/></c:if>
                                            <c:if test="${loop.index % 3 == 2}"><c:set var="defaultImage" value="acm-building.jpg"/></c:if>
                                            <img src="${pageContext.request.contextPath}/web/images/pictures/${defaultImage}"
                                                 alt="${item.name}" class="w-100 h-100"
                                                 style="object-fit: cover;"
                                                 loading="lazy">
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="card-body p-4">
                                    <h5 class="card-title fw-800 mb-2" style="font-size: 17px; min-height: 48px; display: -webkit-box; -webkit-line-clamp: 2; line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; color: #001d3d;">${item.name}</h5>
                                    
                                    <!-- Rating -->
                                    <div class="d-flex align-items-center mb-3 gap-1" style="font-size: 13px;">
                                        <i class="bi bi-star-fill text-warning"></i>
                                        <span class="fw-700">9.5/10</span>
                                        <span class="text-muted ms-1">• 120 đánh giá</span>
                                    </div>

                                    <div class="d-flex justify-content-between align-items-center pt-3 border-top mt-auto">
                                        <div>
                                            <div class="text-muted fw-600" style="font-size: 11px; letter-spacing: 1px; text-transform: uppercase;">Giá thuê tổng / tháng</div>
                                            <div class="card-price fw-800" style="font-size: 19px; color: #f27a21;">
                                                <c:choose>
                                                    <c:when test="${not empty item.rentPrice and not empty item.rentArea}">
                                                        <c:set var="firstArea" value="${fn:split(item.rentArea, ',')[0]}" />
                                                        ${(item.rentPrice * firstArea) / 1000} triệu
                                                    </c:when>
                                                    <c:otherwise><span class="fs-15 text-muted fw-600">Liên hệ để biết giá</span></c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                        <a href="<c:url value='/toa-nha/${item.id}'/>"
                                           class="btn btn-outline-primary btn-sm px-4 fw-800"
                                           style="border-radius: 10px; border-width: 2px;">CHI TIẾT</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Empty State -->
                <c:if test="${empty products}">
                    <div class="text-center py-5 my-5">
                        <div class="mb-4">
                            <i class="bi bi-search-heart display-1 text-muted opacity-30"></i>
                        </div>
                        <h3 class="fw-800 text-dark mb-2">Rất tiếc, không tìm thấy kết quả phù hợp!</h3>
                        <p class="text-muted mb-4 fs-16">Hãy thử thay đổi điều kiện lọc hoặc từ khóa tìm kiếm khác.</p>
                        <a href="<c:url value='/san-pham'/>" class="btn btn-primary px-5 py-3 fw-800" style="border-radius: 16px;">XÓA TẤT CẢ BỘ LỌC</a>
                    </div>
                </c:if>

                <!-- Pagination (UI Placeholder) -->
                <c:if test="${not empty products}">
                    <nav class="mt-5 pt-4 d-flex justify-content-center">
                        <ul class="pagination gap-2">
                            <li class="page-item disabled"><a class="page-link border-0 rounded-circle fw-800" style="width: 45px; height: 45px; display: flex; align-items: center; justify-content: center;"><i class="bi bi-chevron-left"></i></a></li>
                            <li class="page-item active"><a class="page-link border-0 rounded-circle fw-800 bg-primary" style="width: 45px; height: 45px; display: flex; align-items: center; justify-content: center;">1</a></li>
                            <li class="page-item"><a class="page-link border-0 rounded-circle fw-800" style="width: 45px; height: 45px; display: flex; align-items: center; justify-content: center;">2</a></li>
                            <li class="page-item"><a class="page-link border-0 rounded-circle fw-800" style="width: 45px; height: 45px; display: flex; align-items: center; justify-content: center;">3</a></li>
                            <li class="page-item"><a class="page-link border-0 rounded-circle fw-800" style="width: 45px; height: 45px; display: flex; align-items: center; justify-content: center;"><i class="bi bi-chevron-right"></i></a></li>
                        </ul>
                    </nav>
                </c:if>
            </div>
        </div>
    </div>

    <!-- SUBSCRIBE: CONSISTENT WITH HOME -->
    <section class="section-subscribe py-5 my-5 shadow-lg" style="background: linear-gradient(135deg, #1a73e8 0%, #2a9d5d 100%); border-radius: 40px; margin: 0 20px;">
        <div class="container py-4 text-center">
            <h2 class="display-6 fw-800 mb-3 text-white">Đăng ký nhận bảng giá ưu đãi</h2>
            <p class="text-white opacity-80 mb-5 mx-auto fs-16" style="max-width: 650px;">Cập nhật ngay thông tin dự án mới nhất and nhận các chính sách chiết khấu độc quyền chỉ dành cho thành viên.</p>
            <div class="mx-auto" style="max-width: 550px;">
                <div class="d-flex bg-white shadow-sm p-1" style="border-radius: 16px;">
                    <input type="email" class="form-control border-0 ps-4 py-3 bg-transparent shadow-none" placeholder="Nhập email của bạn..." required>
                    <button type="submit" class="btn btn-dark px-5 fw-800 text-uppercase" style="border-radius: 12px; white-space: nowrap;">Gửi ngay</button>
                </div>
            </div>
        </div>
    </section>
</div>

<style>
    .transition-3 { transition: 0.3s; }
    .pagination .page-link { color: #64748b; background: #fff; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05); }
    .pagination .page-item.active .page-link { color: #fff; }
    .property-card:hover { transform: translateY(-10px); box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1) !important; }
</style>