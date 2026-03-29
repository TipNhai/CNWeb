<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<!-- FOOTER SECTION -->
<footer class="main-footer pt-5 pb-4" style="background: #001d3d; color: #fff; font-family: 'Outfit', sans-serif;">
    <div class="container container-web">
        <div class="row g-4">
            <!-- Column 1: Brand & Partners -->
            <div class="col-lg-4 col-md-6">
                <div class="footer-brand mb-4">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <i class="bi bi-buildings-fill text-white" style="font-size: 2rem;"></i>
                        <span class="fs-24 fw-800 text-white">BDS <span style="color: #1a73e8;">Việt</span></span>
                    </div>
                    
                    <!-- Certifications -->
                    <div class="d-flex gap-4 mb-4 align-items-center opacity-75">
                         <div class="d-flex align-items-center gap-1" title="International Air Transport Association">
                            <i class="bi bi-globe-americas fs-20"></i>
                            <span class="fw-700 fs-12">IATA</span>
                         </div>
                         <div class="d-flex align-items-center gap-1" title="Đã thông báo Bộ Công Thương">
                            
                            <span class="fw-700 fs-11 text-uppercase">MoIT Certified</span>
                         </div>
                    </div>

                    <a href="#" class="btn btn-outline-light px-4 py-2 fw-700 mb-4" style="border-radius: 50px; font-size: 14px; border-color: rgba(255,255,255,0.3); text-decoration: none; color: white;">
                        <i class="bi bi-hand-thumbs-up me-2"></i>Hợp tác với BDS Việt
                    </a>

                    <!-- Payment Partners -->
                    <div class="payment-partners">
                        <p class="fs-12 fw-700 text-uppercase mb-2 opacity-50 ls-1">Đối tác thanh toán</p>
                        <div class="partner-grid d-flex flex-wrap gap-2">
                            <div class="partner-card" title="Visa">
                                <img src="https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png" alt="Visa" loading="lazy">
                            </div>
                            <div class="partner-card" title="Mastercard">
                                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Mastercard-logo.svg/200px-Mastercard-logo.svg.png" alt="Mastercard" loading="lazy">
                            </div>
                            <div class="partner-card" title="JCB">
                                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/4/40/JCB_logo.svg/200px-JCB_logo.svg.png" alt="JCB" loading="lazy">
                            </div>
                            <div class="partner-card" title="PayPal">
                                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/PayPal.svg/200px-PayPal.svg.png" alt="PayPal" loading="lazy">
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Column 2: Links 1 -->
            <div class="col-lg-2 col-md-3">
                <h6 class="fw-800 text-uppercase mb-4 ls-1" style="font-size: 14px;">Về BDS Việt</h6>
                <ul class="footer-links list-unstyled m-0">
                    <li><a href="<c:url value='/lien-he'/>">Về BDS Việt</a></li>
                </ul>
            </div>

            <!-- Column 3: Links 2 -->
            <div class="col-lg-2 col-md-3">
                <h6 class="fw-800 text-uppercase mb-4 ls-1" style="font-size: 14px;">Sản phẩm</h6>
                <ul class="footer-links list-unstyled m-0">
                    <li><a href="#">Căn hộ</a></li>
                    <li><a href="#">Biệt thự</a></li>
                    <li><a href="#">Đất nền</a></li>
                    <li><a href="#">Nhà phố</a></li>
                    <li><a href="#">Dự án mới</a></li>
                </ul>
            </div>

            <!-- Column 4: Links 3 & Social -->
            <div class="col-lg-4 col-md-12">
                <div class="row">
                    <div class="col-6">
                        <h6 class="fw-800 text-uppercase mb-4 ls-1" style="font-size: 14px;">Khác</h6>
                        <ul class="footer-links list-unstyled m-0">
                            <li><a href="#">BDS Việt Blog</a></li>
                            <li><a href="#">Quyền riêng tư</a></li>
                            <li><a href="#">Điều khoản</a></li>
                        </ul>
                    </div>
                    <div class="col-6">
                        <h6 class="fw-800 text-uppercase mb-4 ls-1" style="font-size: 14px;">Theo dõi</h6>
                        <div class="social-links d-flex flex-column gap-2">
                            <a href="#" class="d-flex align-items-center gap-2"><i class="bi bi-facebook"></i> Facebook</a>
                            <a href="#" class="d-flex align-items-center gap-2"><i class="bi bi-instagram"></i> Instagram</a>
                            <a href="#" class="d-flex align-items-center gap-2"><i class="bi bi-tiktok"></i> TikTok</a>
                            <a href="#" class="d-flex align-items-center gap-2"><i class="bi bi-youtube"></i> Youtube</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <hr class="my-5" style="border-color: rgba(255,255,255,0.1);">
        
        <div class="footer-bottom text-center opacity-50 fs-13">
            <p class="m-0">&copy; 2026 BDSViệt. Tất cả quyền được bảo lưu. Thiết kế bởi Premium UI Team.</p>
        </div>
    </div>
</footer>

<style>
    .footer-links li { margin-bottom: 12px; }
    .footer-links a, .social-links a { 
        color: rgba(255,255,255,0.7); 
        text-decoration: none; 
        font-size: 14px; 
        transition: 0.3s;
        font-weight: 500;
    }
    .footer-links a:hover, .social-links a:hover { color: #fff; padding-left: 5px; }
    
    .partner-card {
        background: #fff;
        padding: 6px 10px;
        border-radius: 8px;
        width: 60px;
        height: 35px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .partner-card img { max-width: 100%; max-height: 100%; }
</style>