<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper" style="font-family: 'Outfit', sans-serif; background: #f8fafc;">
    <!-- HERO SECTION -->
    <section class="contact-hero py-5" style="background: linear-gradient(rgba(0, 29, 61, 0.9), rgba(0, 29, 61, 0.9)), url('${pageContext.request.contextPath}/web/images/pictures/urban-area.jpg') no-repeat center center; background-size: cover; min-height: 300px; display: flex; align-items: center; text-align: center;">
        <div class="container container-web">
            <h1 class="display-4 fw-800 text-white mb-3">Liên hệ với BDSViệt</h1>
            <p class="text-white opacity-75 fs-18 mb-4 mx-auto" style="max-width: 700px;">Chúng tôi luôn sẵn sàng lắng nghe and hỗ trợ bạn tìm kiếm căn nhà mơ ước. Đừng ngần ngại kết nối ngay hôm nay!</p>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb justify-content-center bg-transparent p-0 mb-0">
                    <li class="breadcrumb-item"><a href="<c:url value='/trang-chu'/>" class="text-white opacity-70 text-decoration-none">Trang chủ</a></li>
                    <li class="breadcrumb-item active text-white fw-600" aria-current="page">Liên hệ</li>
                </ol>
            </nav>
        </div>
    </section>

    <!-- CONTACT CONTENT -->
    <section class="contact-content py-5">
        <div class="container container-web">
            <div class="row g-5">
                <!-- Left: Contact Form -->
                <div class="col-lg-6">
                    <div class="card border-0 shadow-sm p-4 p-md-5" style="border-radius: 30px; background: #fff;">
                        <h2 class="fw-800 mb-4" style="color: #001d3d;">Gửi lời nhắn cho chúng tôi</h2>
                        <p class="text-muted mb-5 fs-15">Điền vào biểu mẫu bên dưới and đội ngũ chuyên gia của BDSViệt sẽ phản hồi bạn trong vòng 24h làm việc.</p>
                        
                        <form action="#" method="POST" class="row g-4">
                            <div class="col-md-6">
                                <label class="form-label fw-700 fs-13 text-uppercase text-muted">Họ và tên</label>
                                <input type="text" class="form-control bg-light border-0 py-3 px-4 shadow-none" placeholder="Nguyễn Văn A" style="border-radius: 12px; font-size: 14px; border: 1px solid #e2e8f0 !important;">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-700 fs-13 text-uppercase text-muted">Địa chỉ Email</label>
                                <input type="email" class="form-control bg-light border-0 py-3 px-4 shadow-none" placeholder="name@example.com" style="border-radius: 12px; font-size: 14px; border: 1px solid #e2e8f0 !important;">
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-700 fs-13 text-uppercase text-muted">Số điện thoại</label>
                                <input type="tel" class="form-control bg-light border-0 py-3 px-4 shadow-none" placeholder="0123 456 789" style="border-radius: 12px; font-size: 14px; border: 1px solid #e2e8f0 !important;">
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-700 fs-13 text-uppercase text-muted">Nội dung cầu hỗ trợ</label>
                                <textarea class="form-control bg-light border-0 py-3 px-4 shadow-none" rows="4" placeholder="Tôi muốn tìm hiểu về dự án..." style="border-radius: 12px; font-size: 14px; border: 1px solid #e2e8f0 !important;"></textarea>
                            </div>
                            <div class="col-12 mt-4">
                                <button type="submit" class="btn btn-primary w-100 py-3 fw-800" style="background: #f27a21; border: none; border-radius: 15px; font-size: 16px; transition: 0.3s;"> GỬI YÊU CẦU NGAY</button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Right: Contact info & Maps -->
                <div class="col-lg-6">
                    <div class="contact-info-wrap">
                        <div class="info-card mb-4 d-flex align-items-center p-4 shadow-sm" style="background: #fff; border-radius: 20px; border: 1px solid #edf2f7; transition: 0.3s;">
                            <div class="icon-box me-4 d-flex align-items-center justify-content-center shadow-sm" style="width: 60px; height: 60px; background: #eef2ff; color: #1a73e8; border-radius: 15px; font-size: 24px;">
                                <i class="bi bi-geo-alt-fill"></i>
                            </div>
                            <div>
                                <h6 class="fw-800 mb-1" style="color: #001d3d;">Trụ sở chính</h6>
                                <p class="text-muted m-0 fs-14">97 Man Thiện, Hiệp Phú, TP. Thủ Đức, TP. HCM</p>
                            </div>
                        </div>

                        <div class="info-card mb-4 d-flex align-items-center p-4 shadow-sm" style="background: #fff; border-radius: 20px; border: 1px solid #edf2f7; transition: 0.3s;">
                            <div class="icon-box me-4 d-flex align-items-center justify-content-center shadow-sm" style="width: 60px; height: 60px; background: #fff7ed; color: #f27a21; border-radius: 15px; font-size: 24px;">
                                <i class="bi bi-telephone-outbound-fill"></i>
                            </div>
                            <div>
                                <h6 class="fw-800 mb-1" style="color: #001d3d;">Hotline tư vấn 24/7</h6>
                                <p class="text-muted m-0 fs-14">092 222 788 - 098 828 28x</p>
                            </div>
                        </div>

                        <div class="info-card mb-5 d-flex align-items-center p-4 shadow-sm" style="background: #fff; border-radius: 20px; border: 1px solid #edf2f7; transition: 0.3s;">
                            <div class="icon-box me-4 d-flex align-items-center justify-content-center shadow-sm" style="width: 60px; height: 60px; background: #ecfdf5; color: #10b981; border-radius: 15px; font-size: 24px;">
                                <i class="bi bi-envelope-paper-heart-fill"></i>
                            </div>
                            <div>
                                <h6 class="fw-800 mb-1" style="color: #001d3d;">Email hỗ trợ</h6>
                                <p class="text-muted m-0 fs-14">contact@bdsviet.vn - support@vsh.gmail.com</p>
                            </div>
                        </div>

                        <!-- Map Card -->
                        <div class="map-card shadow-lg p-2" style="background: #fff; border-radius: 30px; overflow: hidden; height: 350px;">
                            <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3918.5201104886566!2d106.7865656!3d10.8479869!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x31752713137e4947%3A0xc63806a6c117075c!2zOTcgTWFuIFRoacOqbiwgSGlrcCBQaMO6LCBUaOG7pyDEkOG7qWMsIEjhu5MgQ2jDrSBNaW5o!5e0!3m2!1svi!2s!4v1711380000000" width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- FAQ CTA -->
    <section class="faq-cta py-5 mb-5" style="background: white;">
        <div class="container container-web">
            <div class="bg-primary p-4 p-md-5 d-flex flex-column flex-md-row align-items-center justify-content-between shadow-lg" style="border-radius: 40px; background: #001d3d !important;">
                <div class="mb-4 mb-md-0 text-center text-md-start">
                    <h3 class="fw-800 text-white mb-2">Bạn cần thêm sự giúp đỡ?</h3>
                    <p class="text-white opacity-70 m-0">Hãy truy cập trang câu hỏi thường gặp hoặc gặp tư vấn viên trực tuyến.</p>
                </div>
                <div class="d-flex gap-3">
                    <a href="#" class="btn btn-light px-4 py-3 fw-800 shadow-sm" style="border-radius: 15px;">XEM TRANG FAQ</a>
                    <a href="https://zalo.me" target="_blank" class="btn btn-primary px-4 py-3 fw-800 shadow-sm" style="background: #1a73e8; border: none; border-radius: 15px;">CHAT VỚI TƯ VẤN</a>
                </div>
            </div>
        </div>
    </section>
</div>

<style>
    .info-card:hover { transform: translateX(10px); border-color: #1a73e8 !important; }
    .btn-primary:hover { background: #d96611 !important; transform: translateY(-3px); box-shadow: 0 10px 20px -5px rgba(242, 122, 33, 0.4); }
</style>
