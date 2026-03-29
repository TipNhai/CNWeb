<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper">
    <!-- SLIDESHOW & PREMIUM UI -->
    <style>
        .hero-carousel {
            height: 650px;
            overflow: hidden;
            position: relative;
        }
        
        .carousel-item {
            height: 650px;
            transition: transform 1.2s cubic-bezier(0.7, 0, 0.3, 1);
        }
        
        .ken-burns {
            width: 100%;
            height: 100%;
            object-fit: cover;
            animation: kenburns 20s infinite alternate;
        }
        
        @keyframes kenburns {
            from { transform: scale(1); }
            to { transform: scale(1.15); }
        }
        
        .glass-caption {
            background: rgba(15, 23, 42, 0.4);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 35px;
            padding: 50px;
            max-width: 850px;
            margin: 0 auto;
            bottom: 120px !important;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            font-family: 'Outfit', sans-serif;
            text-align: center;
        }

        .slide-up-fade {
            animation: slideUpFade 0.8s ease-out forwards;
            opacity: 0;
            transform: translateY(30px);
        }

        .active .slide-up-fade-1 { animation-delay: 0.3s; }
        .active .slide-up-fade-2 { animation-delay: 0.5s; }
        .active .slide-up-fade-3 { animation-delay: 0.7s; }

        @keyframes slideUpFade {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .btn-premium {
            background: linear-gradient(135deg, #35bf76 0%, #2a9d5d 100%);
            border: none;
            color: white;
            padding: 16px 45px;
            border-radius: 16px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(53, 191, 118, 0.3);
        }

        .btn-premium:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(53, 191, 118, 0.4);
            color: white;
            filter: brightness(1.1);
        }

        .carousel-indicators [data-bs-target] {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            margin: 0 8px;
            background-color: rgba(255,255,255,0.5);
            border: 2px solid transparent;
            transition: all 0.3s ease;
        }

        .carousel-indicators .active {
            width: 35px;
            border-radius: 10px;
            background-color: #35bf76;
        }

        .overlay-dark {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to bottom, rgba(0,0,0,0.2) 0%, rgba(0,0,0,0.6) 100%);
            z-index: 1;
        }
    </style>

    <!-- NEW HERO SECTION -->
    <section class="hero-section" style="background: url('${pageContext.request.contextPath}/web/images/pictures/beach-side.jpg') no-repeat center center; background-size: cover; height: 500px; position: relative; display: flex; align-items: center; justify-content: center;">
        <div class="overlay-dark" style="position: absolute; top:0; left:0; width: 100%; height: 100%; background: rgba(0,0,0,0.3);"></div>
        
        <div class="container text-center position-relative" style="z-index: 2;">
            <h1 class="display-4 fw-800 text-white mb-5 slide-up-fade" style="font-family: 'Outfit', sans-serif; text-shadow: 0 2px 10px rgba(0,0,0,0.3);">
                App bất động sản hàng đầu,<br>tìm kiếm chỉ một chạm
            </h1>

            <!-- Floating Search Box -->
            <div class="search-box-wrapper mx-auto" style="max-width: 900px; background: white; border-radius: 24px; box-shadow: 0 20px 40px rgba(0,0,0,0.15); padding: 5px;">
                <!-- Tabs -->
                <div class="search-tabs d-flex border-bottom mb-2 px-3">
                    <button class="tab-btn active" onclick="switchTab(this, 'mua')">Mua</button>
                    <button class="tab-btn" onclick="switchTab(this, 'thue')">Thuê</button>
                    <button class="tab-btn" onclick="switchTab(this, 'duan')">Dự án</button>
                </div>
                
                <form action="<c:url value='/san-pham'/>" method="GET" class="row g-0 p-2 align-items-center">
                    <div class="col-md-4 border-end px-3">
                        <div class="d-flex align-items-center gap-2 py-2">
                            <i class="bi bi-geo-alt text-muted fs-20"></i>
                            <div class="text-start flex-grow-1">
                                <label class="d-block fs-12 text-muted fw-600 m-0">Địa điểm</label>
                                <select class="form-select border-0 p-0 fs-14 fw-600 shadow-none" name="district" style="cursor: pointer;">
                                    <option value="">Quận/Thành phố</option>
                                    <c:forEach var="item" items="${districts}">
                                        <option value="${item.key}">${item.value}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 border-end px-3">
                        <div class="d-flex align-items-center gap-2 py-2">
                            <i class="bi bi-grid text-muted fs-20"></i>
                            <div class="text-start flex-grow-1">
                                <label class="d-block fs-12 text-muted fw-600 m-0">Loại hình</label>
                                <select class="form-select border-0 p-0 fs-14 fw-600 shadow-none" name="typeCode" style="cursor: pointer;">
                                    <option value="">Bất động sản</option>
                                    <c:forEach var="item" items="${buildingTypes}">
                                        <option value="${item.key}">${item.value}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 px-3">
                        <div class="d-flex align-items-center gap-2 py-2">
                            <i class="bi bi-cash-stack text-muted fs-20"></i>
                            <div class="text-start flex-grow-1">
                                <label class="d-block fs-12 text-muted fw-600 m-0">Mức giá</label>
                                <select class="form-select border-0 p-0 fs-14 fw-600 shadow-none" style="cursor: pointer;">
                                    <option value="">Chọn mức giá</option>
                                    <option value="1">Dưới 2 tỷ</option>
                                    <option value="2">2 - 5 tỷ</option>
                                    <option value="3">Trên 5 tỷ</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-2 p-1">
                        <button type="submit" class="btn w-100 h-100 py-3" style="background: #f27a21; color: white; border-radius: 16px; font-weight: 700; display: flex; align-items: center; justify-content: center; gap: 8px; transition: 0.3s;">
                            <i class="bi bi-search"></i> Tìm kiếm
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </section>

    <!-- DEAL BANNER -->
    <div class="deal-banner py-3" style="background: #006d5b; color: white;">
        <div class="container d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-3">
                <span class="fs-18 fw-700">Deal xịn chỉ trên app - Giảm đến <span style="color: #ffda44;">690K</span> cho bạn mới.</span>
                <a href="#" class="text-white text-decoration-underline fw-600">Quét mã tải app</a>
            </div>
            <div class="qr-code bg-white p-1 rounded" style="width: 50px; height: 50px;">
                <img src="https://api.qrserver.com/v1/create-qr-code/?size=50x50&data=BDSViet" alt="QR" class="w-100 h-100">
            </div>
        </div>
    </div>

    <style>
        .tab-btn {
            background: none;
            border: none;
            padding: 12px 25px;
            font-weight: 700;
            color: #4a5568;
            position: relative;
            transition: 0.3s;
        }
        .tab-btn.active {
            color: #1a73e8;
        }
        .tab-btn.active::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 20%;
            width: 60%;
            height: 3px;
            background: #1a73e8;
            border-radius: 10px;
        }
        .btn:hover {
            filter: brightness(1.1);
            transform: scale(1.02);
        }
    </style>

    <script>
        function switchTab(btn, type) {
            document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            // Logic for filtering can be added here
        }
    </script>

    <!-- CONTENT 1: Nổi bật hôm nay -->
    <section class="section py-5 my-4">
        <div class="container container-web">
            <div class="d-flex justify-content-between align-items-end mb-4">
                <div class="section-header text-start m-0">
                    <h2 class="fw-800" style="color: #001d3d; font-size: 28px;">Dự án nổi bật hôm nay</h2>
                </div>
                <a href="<c:url value='/san-pham'/>" class="text-primary fw-700 text-decoration-none">Xem tất cả</a>
            </div>

            <div class="properties-grid">
                <c:forEach var="item" items="${buildings}" varStatus="loop">
                    <div class="property-card h-100 border-0 shadow-sm" style="border-radius: 16px; overflow: hidden; background: #fff; transition: 0.3s; border: 1px solid #edf2f7 !important;">
                        <div class="card-img-wrapper" style="height: 200px; position: relative;">
                            <!-- Location Badge -->
                            <div style="position: absolute; top: 12px; left: 12px; z-index: 10; background: rgba(0,0,0,0.5); color: white; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 700; backdrop-filter: blur(4px);">
                                <i class="bi bi-geo-alt-fill me-1"></i> ${item.address}
                            </div>
                            
                            <c:choose>
                                <c:when test="${not empty item.image}">
                                    <img src="<c:url value='${item.image}'/>" alt="${item.name}" class="w-100 h-100" style="object-fit: cover;">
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
                        <div class="card-body p-3">
                            <h5 class="card-title fw-700 mb-1" style="font-size: 16px; min-height: 44px; display: -webkit-box; -webkit-line-clamp: 2; line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; color: #001d3d;">${item.name}</h5>
                            
                            <!-- Rating -->
                            <div class="d-flex align-items-center mb-2 gap-1" style="font-size: 12px;">
                                <i class="bi bi-star-fill text-warning"></i>
                                <span class="fw-700">9.5/10</span>
                                <span class="text-muted">• 100 đánh giá</span>
                            </div>

                            <div>
                                <div class="text-muted fw-600" style="font-size: 11px; letter-spacing: 1px; text-transform: uppercase;">Giá thuê tổng / tháng</div>
                                <div class="card-price fw-800" style="font-size: 18px; color: #f27a21;">
                                    <c:choose>
                                        <c:when test="${not empty item.rentPrice and not empty item.rentArea}">
                                            <c:set var="firstArea" value="${fn:split(item.rentArea, ',')[0]}" />
                                            ${(item.rentPrice * firstArea) / 1000} triệu
                                        </c:when>
                                        <c:otherwise><span class="fs-14 text-muted fw-600">Liên hệ để biết giá</span></c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <div class="mt-3">
                                <a href="<c:url value='/toa-nha/${item.id}'/>" class="btn btn-outline-primary btn-sm px-4 fw-700" style="border-radius: 10px; border-width: 2px; font-family:'Outfit',sans-serif;">CHI TIẾT</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- WHY CHOOSE US: RE-DESIGNED 2 COLUMNS -->
    <section class="section py-5 bg-white">
        <div class="container container-web">
            <h2 class="fw-800 mb-5" style="color: #1a73e8; font-size: 32px;">Tại sao nên chọn BDSViệt?</h2>
            
            <div class="row g-5 align-items-center">
                <!-- Left: App Info -->
                <div class="col-lg-4">
                    <div class="brand-info mb-4 text-start">
                        <div class="d-flex align-items-center gap-2 mb-3">
                            <i class="bi bi-buildings-fill text-primary" style="font-size: 2rem;"></i>
                            <span class="fs-24 fw-800" style="color: #001d3d;">BDS <span class="text-primary">Việt</span></span>
                        </div>
                        <p class="fs-20 fw-600 line-height-1-4 mb-4" style="color: #001d3d;">
                            Hơn 50 triệu lượt truy cập,<br>hơn 1 triệu giao dịch thành công
                        </p>
                        
                        <!-- App Store Buttons -->
                        <div class="d-flex gap-2 mb-4">
                            <a href="#"><img src="https://upload.wikimedia.org/wikipedia/commons/3/3c/Download_on_the_App_Store_Badge.svg" height="35" alt="App Store"></a>
                            <a href="#"><img src="https://upload.wikimedia.org/wikipedia/commons/7/78/Google_Play_Store_badge_EN.svg" height="35" alt="Google Play"></a>
                        </div>
                        
                        <a href="#" class="btn btn-primary px-4 py-2 fw-700" style="border-radius: 50px;">Tải ứng dụng</a>
                    </div>
                </div>
                
                <!-- Right: Feature Cards -->
                <div class="col-lg-8">
                    <div class="row g-4">
                        <div class="col-md-4">
                            <div class="card h-100 border p-4 shadow-none" style="border-radius: 12px; background: #fff; border: 1px solid #edf2f7 !important;">
                                <div class="mb-3 text-primary" style="font-size: 2.5rem;"><i class="bi bi-shield-check"></i></div>
                                <h5 class="fw-800 mb-2" style="font-size: 16px;">Minh bạch tuyệt đối</h5>
                                <p class="text-muted fs-13 m-0">Thông tin dự án và pháp lý được ghi nhận trung thực, rõ ràng và công khai 100%.</p>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card h-100 border p-4 shadow-none" style="border-radius: 12px; background: #fff; border: 1px solid #edf2f7 !important;">
                                <div class="mb-3 text-warning" style="font-size: 2.5rem;"><i class="bi bi-lightning-fill"></i></div>
                                <h5 class="fw-800 mb-2" style="font-size: 16px;">Giao dịch siêu tốc</h5>
                                <p class="text-muted fs-13 m-0">Hệ thống xử lý thông minh giúp rút ngắn thời gian tìm kiếm and thủ tục giao dịch phức tạp.</p>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card h-100 border p-4 shadow-none" style="border-radius: 12px; background: #fff; border: 1px solid #edf2f7 !important;">
                                <div class="mb-3 text-info" style="font-size: 2.5rem;"><i class="bi bi-gem"></i></div>
                                <h5 class="fw-800 mb-2" style="font-size: 16px;">Dịch vụ 5 sao</h5>
                                <p class="text-muted fs-13 m-0">Đội ngũ chuyên viên tận tâm, đồng hành cùng bạn suốt hành trình tìm kiếm tổ ấm lý tưởng.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SUBSCRIBE -->
    <section class="section-subscribe py-5 my-5 shadow-lg" style="background: linear-gradient(135deg, var(--primary) 0%, #2a9d5d 100%); border-radius: 40px; margin: 0 20px;">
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