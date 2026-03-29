<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper bdetail-wrapper">

    <!-- ====== INLINE STYLES ====== -->
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800;900&display=swap');

        .bdetail-wrapper {
            font-family: 'Outfit', sans-serif;
            background: #f0f4f8;
            min-height: 100vh;
        }

        /* ---- Hero ---- */
        .bdetail-hero {
            position: relative;
            min-height: 420px;
            background: linear-gradient(120deg, #001d3d 0%, #003566 60%, #0a4f8a 100%);
            overflow: hidden;
            display: flex;
            align-items: flex-end;
        }
        .bdetail-hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background: url('${pageContext.request.contextPath}/web/images/pictures/urban-area.jpg') center/cover no-repeat;
            opacity: 0.25;
            z-index: 0;
        }
        .bdetail-hero-content {
            position: relative;
            z-index: 2;
            padding: 60px 40px 50px;
            width: 100%;
        }
        .bdetail-hero .badge-type {
            display: inline-block;
            background: rgba(242,122,33,0.9);
            color: #fff;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            padding: 6px 18px;
            border-radius: 50px;
            margin-bottom: 18px;
            backdrop-filter: blur(8px);
        }
        .bdetail-hero h1 {
            font-size: clamp(28px,5vw,52px);
            font-weight: 900;
            color: #fff;
            margin-bottom: 18px;
            line-height: 1.15;
            text-shadow: 0 2px 20px rgba(0,0,0,0.4);
        }
        .bdetail-hero .hero-meta span {
            color: rgba(255,255,255,0.85);
            font-size: 15px;
            font-weight: 500;
            margin-right: 24px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .bdetail-hero .hero-meta i {
            color: #f27a21;
            font-size: 16px;
        }

        /* ---- Breadcrumb ---- */
        .bdetail-breadcrumb {
            background: rgba(0,0,0,0.35);
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 3;
            padding: 14px 40px;
            backdrop-filter: blur(8px);
        }
        .bdetail-breadcrumb .breadcrumb {
            margin: 0;
            background: transparent;
        }
        .bdetail-breadcrumb .breadcrumb-item a {
            color: rgba(255,255,255,0.75);
            text-decoration: none;
            font-weight: 500;
            font-size: 13px;
            transition: color .2s;
        }
        .bdetail-breadcrumb .breadcrumb-item a:hover { color: #f27a21; }
        .bdetail-breadcrumb .breadcrumb-item.active {
            color: #f27a21;
            font-weight: 700;
            font-size: 13px;
        }
        .bdetail-breadcrumb .breadcrumb-item + .breadcrumb-item::before { color: rgba(255,255,255,0.4); }

        /* ---- Main layout ---- */
        .bdetail-body {
            max-width: 1200px;
            margin: -60px auto 60px;
            padding: 0 20px;
            position: relative;
            z-index: 5;
        }

        /* ---- Glass Card ---- */
        .glass-card {
            background: #fff;
            border-radius: 24px;
            box-shadow: 0 8px 40px rgba(0,29,61,0.10);
            border: 1px solid rgba(255,255,255,0.9);
            overflow: hidden;
            transition: transform .35s ease, box-shadow .35s ease;
        }
        .glass-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 16px 50px rgba(0,29,61,0.14);
        }

        /* ---- Image Gallery ---- */
        .bdetail-gallery {
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 8px 40px rgba(0,29,61,0.12);
        }
        .bdetail-gallery .carousel-item img {
            width: 100%;
            height: 440px;
            object-fit: cover;
        }
        .bdetail-gallery .carousel-indicators [data-bs-target] {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: rgba(255,255,255,0.5);
            border: none;
            transition: all .3s;
        }
        .bdetail-gallery .carousel-indicators .active {
            background: #f27a21;
            width: 30px;
            border-radius: 10px;
        }

        /* ---- Info section ---- */
        .info-section-title {
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: #1a73e8;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .info-section-title::after {
            content: '';
            flex: 1;
            height: 2px;
            background: linear-gradient(90deg, #1a73e8 0%, transparent 100%);
            border-radius: 10px;
        }

        /* ---- Stat badges ---- */
        .stat-badge {
            background: #f0f6ff;
            border-radius: 16px;
            padding: 18px 20px;
            display: flex;
            align-items: center;
            gap: 14px;
            border: 1px solid #dce8ff;
            transition: background .25s, transform .25s;
        }
        .stat-badge:hover {
            background: #e5f0ff;
            transform: translateY(-2px);
        }
        .stat-badge .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: linear-gradient(135deg, #1a73e8 0%, #0a4f8a 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            color: #fff;
            flex-shrink: 0;
        }
        .stat-badge .stat-label {
            font-size: 11px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .stat-badge .stat-value {
            font-size: 18px;
            font-weight: 800;
            color: #001d3d;
            line-height: 1.2;
        }

        /* ---- Fee rows ---- */
        .fee-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 0;
            border-bottom: 1px solid #f1f5f9;
            font-size: 15px;
            transition: background .2s;
        }
        .fee-row:last-child { border-bottom: none; }
        .fee-row .fee-label {
            color: #64748b;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .fee-row .fee-label i { color: #1a73e8; font-size: 16px; }
        .fee-row .fee-value {
            font-weight: 700;
            color: #001d3d;
        }

        /* ---- Manager Card ---- */
        .manager-card {
            background: linear-gradient(135deg, #001d3d 0%, #003566 100%);
            border-radius: 20px;
            padding: 28px;
            color: #fff;
            position: relative;
            overflow: hidden;
        }
        .manager-card::before {
            content: '';
            position: absolute;
            top: -40px; right: -40px;
            width: 180px; height: 180px;
            border-radius: 50%;
            background: rgba(255,255,255,0.05);
        }
        .manager-card .manager-info-title {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.5);
            margin-bottom: 16px;
        }
        .manager-card .manager-name {
            font-size: 22px;
            font-weight: 800;
            margin-bottom: 6px;
        }
        .manager-card .manager-phone {
            font-size: 17px;
            font-weight: 600;
            color: #f27a21;
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 20px;
        }
        .manager-card .btn-contact {
            background: #f27a21;
            color: #fff;
            border: none;
            border-radius: 12px;
            padding: 14px 32px;
            font-weight: 800;
            font-size: 15px;
            width: 100%;
            letter-spacing: 0.5px;
            transition: all .3s;
            font-family: 'Outfit', sans-serif;
        }
        .manager-card .btn-contact:hover {
            background: #d96c18;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(242,122,33,0.4);
        }

        /* ---- Price tag ---- */
        .price-tag {
            background: linear-gradient(135deg, #f27a21 0%, #e05c0a 100%);
            color: #fff;
            border-radius: 16px;
            padding: 20px 28px;
            text-align: center;
            margin-bottom: 20px;
        }
        .price-tag .price-label {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            opacity: 0.85;
            margin-bottom: 4px;
        }
        .price-tag .price-value {
            font-size: 34px;
            font-weight: 900;
            line-height: 1;
        }
        .price-tag .price-unit {
            font-size: 14px;
            font-weight: 500;
            opacity: 0.8;
        }

        /* ---- Floating back button ---- */
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            color: #fff;
            border: 1px solid rgba(255,255,255,0.25);
            border-radius: 50px;
            padding: 8px 20px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            transition: all .3s;
            font-family: 'Outfit', sans-serif;
        }
        .btn-back:hover {
            background: rgba(255,255,255,0.25);
            color: #fff;
            transform: translateX(-4px);
        }

        /* ---- Note box ---- */
        .note-box {
            background: #fffbf5;
            border-left: 4px solid #f27a21;
            border-radius: 0 12px 12px 0;
            padding: 16px 20px;
            color: #5a3e1b;
            font-size: 14px;
        }

        /* ---- Responsive ---- */
        @media (max-width: 768px) {
            .bdetail-hero { min-height: 320px; }
            .bdetail-hero-content { padding: 50px 20px 40px; }
            .bdetail-breadcrumb { padding: 14px 20px; }
            .bdetail-gallery .carousel-item img { height: 260px; }
            .bdetail-body { margin-top: -40px; }
        }
    </style>

    <!-- ====== HERO ====== -->
    <section class="bdetail-hero">
        <!-- Breadcrumb -->
        <nav class="bdetail-breadcrumb">
            <div class="container-fluid px-0">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="<c:url value='/trang-chu'/>"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
                    <li class="breadcrumb-item"><a href="<c:url value='/san-pham'/>">Sản phẩm</a></li>
                    <li class="breadcrumb-item active">${building.name}</li>
                </ol>
            </div>
        </nav>

        <div class="bdetail-hero-content container-fluid">
            <div class="row align-items-end">
                <div class="col-lg-8">
                    <a href="<c:url value='/san-pham'/>" class="btn-back mb-4 d-inline-flex">
                        <i class="bi bi-arrow-left"></i> Quay lại danh sách
                    </a>
                    <div>
                        <span class="badge-type"><i class="bi bi-building me-1"></i>Bất động sản cho thuê</span>
                    </div>
                    <h1>${building.name}</h1>
                    <div class="hero-meta flex-wrap d-flex">
                        <span><i class="bi bi-geo-alt-fill"></i>
                            <c:choose>
                                <c:when test="${not empty building.street}">${building.street},</c:when>
                            </c:choose>
                            <c:choose>
                                <c:when test="${not empty building.ward}"> ${building.ward},</c:when>
                            </c:choose>
                            <c:choose>
                                <c:when test="${not empty building.district}"> ${building.district}</c:when>
                            </c:choose>
                        </span>
                        <c:if test="${not empty building.floorArea}">
                            <span><i class="bi bi-arrows-angle-expand"></i> ${building.floorArea} m²</span>
                        </c:if>
                        <c:if test="${not empty building.numberOfBasement}">
                            <span><i class="bi bi-layers-fill"></i> ${building.numberOfBasement} tầng hầm</span>
                        </c:if>
                    </div>
                </div>
                <div class="col-lg-4 text-lg-end mt-4 mt-lg-0">
                    <div class="d-inline-block text-center">
                        <div class="fs-12 fw-700 text-white opacity-50 text-uppercase letter-spacing-2">Giá thuê tổng / tháng</div>
                        <div class="fs-36 fw-900 text-white" style="line-height:1; text-shadow:0 2px 15px rgba(0,0,0,0.3);">
                            <c:choose>
                                <c:when test="${not empty building.rentPrice and not empty building.strRentArea}">
                                    <c:set var="firstAreaDetail" value="${fn:split(building.strRentArea, ',')[0]}" />
                                    ${(building.rentPrice * firstAreaDetail) / 1000}
                                </c:when>
                                <c:otherwise>--</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="fs-14 fw-600" style="color:#f27a21;">triệu VND / tháng</div>
                        <div class="mt-2 text-white opacity-50 fs-12">(Giá: ${building.rentPrice} tr/m² × ${fn:split(building.strRentArea, ',')[0]} m²)</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ====== BODY ====== -->
    <div class="bdetail-body">
        <div class="row g-4">

            <!-- ========= LEFT COLUMN ========= -->
            <div class="col-lg-8">

                <!-- IMAGE GALLERY -->
                <div class="bdetail-gallery mb-4" id="buildingCarousel">
                    <div id="carouselBuilding" class="carousel slide" data-bs-ride="carousel">
                        <div class="carousel-indicators">
                            <button type="button" data-bs-target="#carouselBuilding" data-bs-slide-to="0" class="active"></button>
                            <button type="button" data-bs-target="#carouselBuilding" data-bs-slide-to="1"></button>
                            <button type="button" data-bs-target="#carouselBuilding" data-bs-slide-to="2"></button>
                        </div>
                        <div class="carousel-inner">
                            <!-- Slide 1 -->
                            <div class="carousel-item active">
                                <c:choose>
                                    <c:when test="${not empty building.image}">
                                        <img src="<c:url value='${building.image}'/>" alt="${building.name}" class="d-block">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/web/images/pictures/urban-area.jpg" alt="${building.name}" class="d-block">
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <!-- Slide 2 -->
                            <div class="carousel-item">
                                <img src="${pageContext.request.contextPath}/web/images/pictures/acm-building.jpg" alt="${building.name} - 2" class="d-block">
                            </div>
                            <!-- Slide 3 -->
                            <div class="carousel-item">
                                <img src="${pageContext.request.contextPath}/web/images/pictures/luxury-residence.jpg" alt="${building.name} - 3" class="d-block">
                            </div>
                        </div>
                        <button class="carousel-control-prev" type="button" data-bs-target="#carouselBuilding" data-bs-slide="prev">
                            <span class="carousel-control-prev-icon"></span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#carouselBuilding" data-bs-slide="next">
                            <span class="carousel-control-next-icon"></span>
                        </button>
                    </div>
                </div>

                <!-- THÔNG TIN CHUNG -->
                <div class="glass-card p-4 p-lg-5 mb-4">
                    <div class="info-section-title"><i class="bi bi-info-circle-fill"></i> Thông tin tổng quan</div>
                    <div class="row g-3">
                        <c:if test="${not empty building.floorArea}">
                            <div class="col-6 col-md-4">
                                <div class="stat-badge">
                                    <div class="stat-icon"><i class="bi bi-arrows-angle-expand"></i></div>
                                    <div>
                                        <div class="stat-label">Diện tích sàn</div>
                                        <div class="stat-value">${building.floorArea} m²</div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.numberOfBasement}">
                            <div class="col-6 col-md-4">
                                <div class="stat-badge">
                                    <div class="stat-icon"><i class="bi bi-layers-fill"></i></div>
                                    <div>
                                        <div class="stat-label">Tầng hầm</div>
                                        <div class="stat-value">${building.numberOfBasement}</div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.level}">
                            <div class="col-6 col-md-4">
                                <div class="stat-badge">
                                    <div class="stat-icon" style="background:linear-gradient(135deg,#35bf76,#2a9d5d);"><i class="bi bi-award-fill"></i></div>
                                    <div>
                                        <div class="stat-label">Hạng</div>
                                        <div class="stat-value">${building.level}</div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.direction}">
                            <div class="col-6 col-md-4">
                                <div class="stat-badge">
                                    <div class="stat-icon" style="background:linear-gradient(135deg,#f27a21,#d96c18);"><i class="bi bi-compass-fill"></i></div>
                                    <div>
                                        <div class="stat-label">Hướng</div>
                                        <div class="stat-value">${building.direction}</div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.structure}">
                            <div class="col-6 col-md-4">
                                <div class="stat-badge">
                                    <div class="stat-icon" style="background:linear-gradient(135deg,#764ba2,#667eea);"><i class="bi bi-grid-3x3-gap-fill"></i></div>
                                    <div>
                                        <div class="stat-label">Cấu trúc</div>
                                        <div class="stat-value">${building.structure}</div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.strRentArea}">
                            <div class="col-6 col-md-4">
                                <div class="stat-badge">
                                    <div class="stat-icon" style="background:linear-gradient(135deg,#f093fb,#f5576c);"><i class="bi bi-bounding-box"></i></div>
                                    <div>
                                        <div class="stat-label">Các diện tích trống</div>
                                        <div class="stat-value text-primary">${building.strRentArea} m²</div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </div>

                    <!-- Địa chỉ chi tiết -->
                    <c:if test="${not empty building.street or not empty building.ward or not empty building.district}">
                        <div class="mt-4">
                            <div class="info-section-title"><i class="bi bi-geo-alt-fill"></i> Địa chỉ</div>
                            <div class="d-flex align-items-start gap-3 p-3" style="background:#f8fafc; border-radius:14px;">
                                <i class="bi bi-pin-map-fill text-primary fs-20 mt-1"></i>
                                <div>
                                    <div class="fw-700 fs-16" style="color:#001d3d;">
                                        <c:if test="${not empty building.street}">${building.street}, </c:if>
                                        <c:if test="${not empty building.ward}">${building.ward}, </c:if>
                                        <c:if test="${not empty building.district}">${building.district}</c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </div>

                <!-- CHI PHÍ -->
                <div class="glass-card p-4 p-lg-5 mb-4">
                    <div class="info-section-title"><i class="bi bi-receipt-cutoff"></i> Chi phí & Điều khoản</div>
                    <div class="px-2">
                        <c:if test="${not empty building.serviceFee}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-tools"></i> Phí dịch vụ</span>
                                <span class="fee-value">${building.serviceFee}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.carFee}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-car-front-fill"></i> Phí giữ xe ô tô</span>
                                <span class="fee-value">${building.carFee}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.motoFee}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-bicycle"></i> Phí giữ xe máy</span>
                                <span class="fee-value">${building.motoFee}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.overtimeFee}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-clock-history"></i> Phí ngoài giờ</span>
                                <span class="fee-value">${building.overtimeFee}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.electricityFee}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-lightning-charge-fill"></i> Phí điện</span>
                                <span class="fee-value">${building.electricityFee}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.deposit}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-cash-coin"></i> Đặt cọc</span>
                                <span class="fee-value">${building.deposit}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.payment}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-credit-card-2-front-fill"></i> Thanh toán</span>
                                <span class="fee-value">${building.payment}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.rentTime}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-calendar-range-fill"></i> Thời gian thuê</span>
                                <span class="fee-value">${building.rentTime}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.decorationTime}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-hammer"></i> Thời gian trang trí</span>
                                <span class="fee-value">${building.decorationTime}</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.brokerageFee}">
                            <div class="fee-row">
                                <span class="fee-label"><i class="bi bi-person-check-fill"></i> Phí môi giới</span>
                                <span class="fee-value">${building.brokerageFee}%</span>
                            </div>
                        </c:if>
                        <c:if test="${empty building.serviceFee and empty building.carFee and empty building.motoFee and empty building.overtimeFee and empty building.electricityFee}">
                            <div class="text-muted text-center py-4 fs-15">
                                <i class="bi bi-info-circle me-2"></i>Thông tin chi phí đang được cập nhật
                            </div>
                        </c:if>
                    </div>
                </div>

                <!-- GHI CHÚ -->
                <c:if test="${not empty building.note}">
                    <div class="glass-card p-4 p-lg-5 mb-4">
                        <div class="info-section-title"><i class="bi bi-chat-quote-fill"></i> Ghi chú thêm</div>
                        <div class="note-box">
                            <i class="bi bi-quote me-2 opacity-50"></i>${building.note}
                        </div>
                    </div>
                </c:if>

                <!-- MÔ TẢ GIÁ THUÊ -->
                <c:if test="${not empty building.rentPriceDescription}">
                    <div class="glass-card p-4 p-lg-5 mb-4">
                        <div class="info-section-title"><i class="bi bi-file-text-fill"></i> Mô tả giá thuê</div>
                        <p class="text-secondary lh-lg fs-15">${building.rentPriceDescription}</p>
                    </div>
                </c:if>

            </div><!-- /LEFT -->

            <!-- ========= RIGHT COLUMN ========= -->
            <div class="col-lg-4">

                <!-- PRICE TAG -->
                <c:if test="${not empty building.rentPrice}">
                    <div class="price-tag mb-4 shadow-sm">
                        <div class="price-label">Giá thuê mỗi tháng</div>
                        <div class="price-value">${building.rentPrice}</div>
                        <div class="price-unit">Triệu VND / Tháng</div>
                    </div>
                </c:if>

                <!-- MANAGER CARD -->
                <div class="manager-card mb-4 shadow-sm">
                    <div class="manager-info-title">
                        <i class="bi bi-person-gear me-1"></i> Người quản lý tòa nhà
                    </div>
                    <div class="manager-name">
                        <c:choose>
                            <c:when test="${not empty building.managerName}">${building.managerName}</c:when>
                            <c:otherwise><span class="opacity-50">Chưa cập nhật</span></c:otherwise>
                        </c:choose>
                    </div>
                    <c:if test="${not empty building.managerPhone}">
                        <div class="manager-phone">
                            <i class="bi bi-telephone-fill"></i>
                            <a href="tel:${building.managerPhone}" class="text-decoration-none" style="color:#f27a21;">${building.managerPhone}</a>
                        </div>
                    </c:if>
                    <c:if test="${empty building.managerPhone}">
                        <div class="mb-4 opacity-50 fs-14">Số điện thoại chưa cập nhật</div>
                    </c:if>
                    <a href="<c:url value='/lien-he'/>" class="btn-contact d-block text-center">
                        <i class="bi bi-send-fill me-2"></i>Liên hệ ngay
                    </a>
                </div>

                <!-- LOẠI HÌNH -->
                <c:if test="${not empty building.typeCode}">
                    <div class="glass-card p-4 mb-4">
                        <div class="info-section-title"><i class="bi bi-tags-fill"></i> Loại hình</div>
                        <div class="d-flex flex-wrap gap-2">
                            <c:forEach var="type" items="${building.typeCode}">
                                <span class="badge rounded-pill px-3 py-2 fw-700 fs-13"
                                      style="background:#eef3ff; color:#1a73e8; border:1px solid #c7d9ff;">${type}</span>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>

                <!-- QUICK STATS -->
                <div class="glass-card p-4 mb-4">
                    <div class="info-section-title"><i class="bi bi-bar-chart-fill"></i> Tổng quan nhanh</div>
                    <div class="d-flex flex-column gap-3">
                        <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                            <span class="text-muted fs-14 fw-500"><i class="bi bi-check-circle-fill text-success me-2"></i>Trạng thái</span>
                            <span class="badge bg-success rounded-pill px-3 py-2 fw-700">Đang cho thuê</span>
                        </div>
                        <c:if test="${not empty building.floorArea}">
                            <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                                <span class="text-muted fs-14 fw-500"><i class="bi bi-aspect-ratio-fill text-primary me-2"></i>Diện tích</span>
                                <span class="fw-700 text-dark">${building.floorArea} m²</span>
                            </div>
                        </c:if>
                        <c:if test="${not empty building.level}">
                            <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                                <span class="text-muted fs-14 fw-500"><i class="bi bi-award-fill text-warning me-2"></i>Hạng toà nhà</span>
                                <span class="fw-700 text-dark">${building.level}</span>
                            </div>
                        </c:if>
                        <div class="d-flex justify-content-between align-items-center py-2">
                            <span class="text-muted fs-14 fw-500"><i class="bi bi-star-fill text-warning me-2"></i>Đánh giá</span>
                            <span class="fw-700 text-dark">9.5 / 10</span>
                        </div>
                    </div>
                </div>

                <!-- SHARE -->
                <div class="glass-card p-4">
                    <div class="info-section-title"><i class="bi bi-share-fill"></i> Chia sẻ</div>
                    <div class="d-flex gap-2 flex-wrap">
                        <a href="#" class="btn btn-sm px-3 py-2 fw-700 rounded-pill"
                           style="background:#1877f2; color:#fff; font-size:13px;">
                            <i class="bi bi-facebook me-1"></i>Facebook
                        </a>
                        <a href="#" class="btn btn-sm px-3 py-2 fw-700 rounded-pill"
                           style="background:#25D366; color:#fff; font-size:13px;">
                            <i class="bi bi-whatsapp me-1"></i>Zalo
                        </a>
                        <a href="#" class="btn btn-sm px-3 py-2 fw-700 rounded-pill"
                           style="background:#f1f5f9; color:#334155; font-size:13px; border:1px solid #e2e8f0;">
                            <i class="bi bi-link-45deg me-1"></i>Sao chép link
                        </a>
                    </div>
                </div>

            </div><!-- /RIGHT -->
        </div>

        <!-- ====== SUBSCRIBE BANNER ====== -->
        <section class="section-subscribe py-5 mt-4 shadow-lg"
                 style="background: linear-gradient(135deg, #1a73e8 0%, #2a9d5d 100%); border-radius: 32px;">
            <div class="container py-3 text-center">
                <h2 class="display-6 fw-800 mb-3 text-white">Quan tâm đến tòa nhà này?</h2>
                <p class="text-white opacity-80 mb-5 mx-auto fs-16" style="max-width:600px;">
                    Để lại email để nhận thông tin giá tốt nhất và ưu đãi độc quyền từ BDSViệt.
                </p>
                <div class="mx-auto" style="max-width:500px;">
                    <div class="d-flex bg-white shadow-sm p-1" style="border-radius:16px;">
                        <input type="email" class="form-control border-0 ps-4 py-3 bg-transparent shadow-none"
                               placeholder="Nhập email của bạn..." required>
                        <button type="submit" class="btn btn-dark px-5 fw-800 text-uppercase"
                                style="border-radius:12px; white-space:nowrap; font-family:'Outfit',sans-serif;">Gửi ngay</button>
                    </div>
                </div>
            </div>
        </section>
    </div>
</div>
