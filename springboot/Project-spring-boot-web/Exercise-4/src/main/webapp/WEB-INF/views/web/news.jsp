<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<div class="page-wrapper news-page">
    <!-- Hero Section -->
    <section class="news-hero" style="background: linear-gradient(rgba(0,13,61,0.6), rgba(0,13,61,0.6)), url('https://bizweb.dktcdn.net/thumb/large/100/328/362/articles/vinpearl-ha-long-bay-resort-0.jpg?v=1534491225390') no-repeat center center; background-size: cover; height: 350px; display: flex; align-items: center; justify-content: center; text-align: center; color: white;">
        <div class="container slide-up-fade">
            <h1 class="display-4 fw-800 mb-2" style="font-family: 'Outfit', sans-serif;">Tin Tức & Sự Kiện</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb justify-content-center bg-transparent p-0 m-0">
                    <li class="breadcrumb-item"><a href="<c:url value='/trang-chu'/>" class="text-white opacity-75 text-decoration-none">Trang chủ</a></li>
                    <li class="breadcrumb-item active text-white fw-600" aria-current="page">Tin tức</li>
                </ol>
            </nav>
        </div>
    </section>

    <!-- Main Content -->
    <section class="py-5 bg-light">
        <div class="container container-web py-4">
            <div class="row g-5">
                <!-- Blog List -->
                <div class="col-lg-8">
                    <div class="news-feed d-flex flex-column gap-5">
                        <!-- Big News Item 1 -->
                        <div class="card news-card-big border-0 shadow-sm overflow-hidden slide-up-fade" style="border-radius: 24px;">
                            <div class="row g-0">
                                <div class="col-md-5 position-relative">
                                    <img src="https://bizweb.dktcdn.net/thumb/large/100/328/362/articles/vinpearl-ha-long-bay-resort-0.jpg?v=1534491225390" alt="News" class="w-100 h-100" style="object-fit: cover; min-height: 250px;">
                                    <div class="badge-date" style="position: absolute; top: 20px; left: 20px; background: #fff; padding: 8px 15px; border-radius: 12px; text-align: center; box-shadow: 0 4px 15px rgba(0,0,0,0.1);">
                                        <span class="d-block fw-800 fs-18 text-primary">17</span>
                                        <span class="fs-12 text-muted fw-600">Th08</span>
                                    </div>
                                </div>
                                <div class="col-md-7 p-4 p-md-5 d-flex flex-column justify-content-center">
                                    <div class="mb-2">
                                        <span class="badge bg-primary-light text-primary px-3 py-2 rounded-pill fw-700 fs-12">Bất động sản</span>
                                    </div>
                                    <h3 class="fw-800 mb-3" style="color: #001d3d; font-size: 22px;">Xuất hiện căn hộ cao cấp làm mê mẩn giới thượng lưu</h3>
                                    <p class="text-muted mb-4 fs-16 line-clamp-3">Venice luôn đứng đầu trong danh sách những thành phố lãng mạn nhất không chỉ ở Italy mà trên toàn thế giới. Và nói đến Sky89 người ta sẽ liên tưởng ngay “siêu phẩm” với thành phố Venice xinh đẹp...</p>
                                    <div class="d-flex align-items-center justify-content-between mt-auto">
                                        <div class="author d-flex align-items-center gap-2">
                                            <i class="bi bi-person-circle text-primary fs-20"></i>
                                            <span class="fs-14 fw-600 text-dark">Admin</span>
                                        </div>
                                        <a href="#" class="btn btn-link text-primary fw-800 p-0 text-decoration-none">Đọc thêm <i class="bi bi-arrow-right ms-1"></i></a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- News Item 2 -->
                        <div class="card news-card-big border-0 shadow-sm overflow-hidden slide-up-fade" style="border-radius: 24px; animation-delay: 0.1s;">
                            <div class="row g-0">
                                <div class="col-md-5 position-relative">
                                    <img src="https://bizweb.dktcdn.net/thumb/large/100/328/362/articles/36-1-kmey.jpg?v=1534490952150" alt="News" class="w-100 h-100" style="object-fit: cover; min-height: 250px;">
                                    <div class="badge-date" style="position: absolute; top: 20px; left: 20px; background: #fff; padding: 8px 15px; border-radius: 12px; text-align: center;">
                                        <span class="d-block fw-800 fs-18 text-primary">17</span>
                                        <span class="fs-12 text-muted fw-600">Th08</span>
                                    </div>
                                </div>
                                <div class="col-md-7 p-4 p-md-5 d-flex flex-column justify-content-center">
                                    <div class="mb-2">
                                        <span class="badge bg-primary-light text-primary px-3 py-2 rounded-pill fw-700 fs-12">Quy hoạch</span>
                                    </div>
                                    <h3 class="fw-800 mb-3" style="color: #001d3d; font-size: 22px;">Hà Nội phê duyệt chỉ giới đường đỏ tuyến đường khu đô thị Gia Lâm</h3>
                                    <p class="text-muted mb-4 fs-16 line-clamp-3">Việc tập trung ruộng đất cùng với quá trình cơ cấu lại ngành nông nghiệp để thúc đẩy sản xuất quy mô lớn đang trở thành một xu hướng tất yếu trong quá trình phát triển kinh tế...</p>
                                    <a href="#" class="btn btn-outline-primary px-4 py-2 fw-700 w-fit" style="border-radius: 10px;">Chi tiết</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Pagination -->
                    <nav class="mt-5 slide-up-fade">
                        <ul class="pagination pagination-modern gap-2 justify-content-center">
                            <li class="page-item disabled"><a class="page-link shadow-sm border-0" href="#"><i class="bi bi-chevron-left"></i></a></li>
                            <li class="page-item active"><a class="page-link shadow-sm border-0" href="#">1</a></li>
                            <li class="page-item"><a class="page-link shadow-sm border-0" href="#">2</a></li>
                            <li class="page-item"><a class="page-link shadow-sm border-0" href="#"><i class="bi bi-chevron-right"></i></a></li>
                        </ul>
                    </nav>
                </div>

                <!-- Sidebar -->
                <div class="col-lg-4">
                    <div class="sidebar d-flex flex-column gap-4">
                        <!-- Search Widget -->
                        <div class="card border-0 shadow-sm p-4 slide-up-fade" style="border-radius: 20px;">
                            <h4 class="fw-800 mb-3 fs-18" style="color: #001d3d;">Tìm kiếm tin tức</h4>
                            <div class="input-group">
                                <input type="text" class="form-control border-end-0 shadow-none bg-light" placeholder="Nhập từ khóa..." style="border-radius: 12px 0 0 12px; padding: 12px;">
                                <button class="btn btn-primary px-3 shadow-none" type="button" style="border-radius: 0 12px 12px 0;"><i class="bi bi-search"></i></button>
                            </div>
                        </div>

                        <!-- Categories Widget -->
                        <div class="card border-0 shadow-sm p-4 slide-up-fade" style="border-radius: 20px; animation-delay: 0.1s;">
                            <h4 class="fw-800 mb-3 fs-18" style="color: #001d3d;">Danh mục chuyên đề</h4>
                            <div class="category-list d-flex flex-column gap-2">
                                <a href="#" class="d-flex justify-content-between align-items-center text-decoration-none p-2 rounded hover-bg-light transition-3">
                                    <span class="text-dark fw-600">Thị trường BĐS</span>
                                    <span class="badge bg-light text-muted rounded-pill">12</span>
                                </a>
                                <a href="#" class="d-flex justify-content-between align-items-center text-decoration-none p-2 rounded hover-bg-light transition-3 text-primary">
                                    <span class="fw-700">Dự án mới nhất</span>
                                    <span class="badge bg-primary text-white rounded-pill">05</span>
                                </a>
                                <a href="#" class="d-flex justify-content-between align-items-center text-decoration-none p-2 rounded hover-bg-light transition-3">
                                    <span class="text-dark fw-600">Tư vấn luật</span>
                                    <span class="badge bg-light text-muted rounded-pill">08</span>
                                </a>
                            </div>
                        </div>

                        <!-- Popular Posts -->
                        <div class="card border-0 shadow-sm p-4 slide-up-fade" style="border-radius: 20px; animation-delay: 0.2s;">
                            <h4 class="fw-800 mb-3 fs-18" style="color: #001d3d;">Tin tức xem nhiều</h4>
                            <div class="popular-list d-flex flex-column gap-3">
                                <div class="d-flex gap-3 align-items-center">
                                    <img src="https://bizweb.dktcdn.net/thumb/large/100/328/362/articles/vinpearl-ha-long-bay-resort-0.jpg?v=1534491225390" alt="Small" class="rounded-3" style="width: 80px; height: 60px; object-fit: cover;">
                                    <div>
                                        <h5 class="fs-14 fw-700 mb-1 line-clamp-2" style="color: #001d3d;">Xuất hiện căn hộ cao cấp làm mê mẩn...</h5>
                                        <span class="fs-12 text-muted"><i class="bi bi-clock me-1"></i> 17/08/2018</span>
                                    </div>
                                </div>
                                <div class="d-flex gap-3 align-items-center">
                                    <img src="https://bizweb.dktcdn.net/thumb/large/100/328/362/articles/a7.jpg?v=1534491036947" alt="Small" class="rounded-3" style="width: 80px; height: 60px; object-fit: cover;">
                                    <div>
                                        <h5 class="fs-14 fw-700 mb-1 line-clamp-2" style="color: #001d3d;">Tiếp tục rà soát bất cập liên quan đất đai</h5>
                                        <span class="fs-12 text-muted"><i class="bi bi-clock me-1"></i> 17/08/2018</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <style>
        .news-page { font-family: 'Outfit', sans-serif; }
        .news-page .fw-800 { font-weight: 800; }
        .news-page .fw-700 { font-weight: 700; }
        .news-page .fw-600 { font-weight: 600; }
        .news-page .fs-18 { font-size: 18px; }
        .news-page .fs-14 { font-size: 14px; }
        .news-page .slide-up-fade {
            animation: slideUpFade 0.8s ease-out forwards;
            opacity: 0; transform: translateY(30px);
        }
        @keyframes slideUpFade { to { opacity: 1; transform: translateY(0); } }
        
        .news-page .news-card-big { transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1); border: 1px solid #eee !important; }
        .news-page .news-card-big:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.1) !important;
            border-color: #1a73e8 !important;
        }
        
        .news-page .bg-primary-light { background-color: rgba(26, 115, 232, 0.1); }
        .news-page .hover-bg-light:hover { background-color: #f8f9fa; }
        .news-page .transition-3 { transition: 0.3s; }
        .news-page .line-clamp-3 { display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; }
        .news-page .line-clamp-2 { display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .news-page .w-fit { width: fit-content; }
        
        .news-page .pagination-modern .page-link {
            width: 40px; height: 40px; border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            color: #555; font-weight: 700;
        }
        .news-page .pagination-modern .page-item.active .page-link { background: #1a73e8; color: #fff; }
    </style>
</div>
