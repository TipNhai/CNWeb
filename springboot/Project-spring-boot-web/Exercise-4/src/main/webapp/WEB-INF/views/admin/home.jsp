<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Dashboard - Quản trị</title>
</head>
<body>
<div class="main-content">
    <!-- Page Header -->
    <div class="page-header">
        <h1 class="page-title">Dashboard</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb-modern">
                <li><i class="bi bi-house-fill me-1"></i><a href="/admin/home">Trang chủ</a></li>
                <li class="active">Dashboard</li>
            </ol>
        </nav>
    </div>

    <!-- Stats Cards Row -->
    <div class="row g-4 mb-4">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card-modern p-4 d-flex align-items-center gap-3" style="border-left: 4px solid #2563eb;">
                <div style="width:52px;height:52px;background:#eff6ff;border-radius:12px;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                    <i class="bi bi-buildings fs-4 text-primary"></i>
                </div>
                <div>
                    <div style="font-size:24px;font-weight:800;color:#0f172a;letter-spacing:-.5px;">—</div>
                    <div style="font-size:13px;color:#64748b;font-weight:500;">Tổng tòa nhà</div>
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card-modern p-4 d-flex align-items-center gap-3" style="border-left: 4px solid #10b981;">
                <div style="width:52px;height:52px;background:#ecfdf5;border-radius:12px;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                    <i class="bi bi-people fs-4" style="color:#10b981;"></i>
                </div>
                <div>
                    <div style="font-size:24px;font-weight:800;color:#0f172a;letter-spacing:-.5px;">—</div>
                    <div style="font-size:13px;color:#64748b;font-weight:500;">Tổng người dùng</div>
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card-modern p-4 d-flex align-items-center gap-3" style="border-left: 4px solid #f59e0b;">
                <div style="width:52px;height:52px;background:#fffbeb;border-radius:12px;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                    <i class="bi bi-arrow-repeat fs-4" style="color:#f59e0b;"></i>
                </div>
                <div>
                    <div style="font-size:24px;font-weight:800;color:#0f172a;letter-spacing:-.5px;">—</div>
                    <div style="font-size:13px;color:#64748b;font-weight:500;">Đang cho thuê</div>
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card-modern p-4 d-flex align-items-center gap-3" style="border-left: 4px solid #ef4444;">
                <div style="width:52px;height:52px;background:#fef2f2;border-radius:12px;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                    <i class="bi bi-graph-up-arrow fs-4" style="color:#ef4444;"></i>
                </div>
                <div>
                    <div style="font-size:24px;font-weight:800;color:#0f172a;letter-spacing:-.5px;">—</div>
                    <div style="font-size:13px;color:#64748b;font-weight:500;">Doanh thu</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="row g-4">
        <div class="col-12 col-md-6">
            <div class="card-modern">
                <div class="card-modern-header">
                    <h5 class="card-modern-title"><i class="bi bi-lightning-charge-fill"></i> Truy cập nhanh</h5>
                </div>
                <div class="card-modern-body d-flex flex-wrap gap-3">
                    <a href="/admin/building-list" class="btn btn-primary">
                        <i class="bi bi-buildings"></i> Danh sách tòa nhà
                    </a>
                    <a href="/admin/building-edit" class="btn btn-success">
                        <i class="bi bi-plus-circle"></i> Thêm tòa nhà
                    </a>
                    <a href="/admin/user-list" class="btn btn-outline">
                        <i class="bi bi-people"></i> Danh sách người dùng
                    </a>
                </div>
            </div>
        </div>
        <div class="col-12 col-md-6">
            <div class="card-modern">
                <div class="card-modern-header">
                    <h5 class="card-modern-title"><i class="bi bi-info-circle-fill"></i> Thông tin hệ thống</h5>
                </div>
                <div class="card-modern-body" style="font-size:13.5px; color:#64748b; line-height:2;">
                    <div><span style="font-weight:600;color:#0f172a;">Hệ thống:</span> BDSViệt Admin v1.0</div>
                    <div><span style="font-weight:600;color:#0f172a;">Framework:</span> Spring Boot + JSP + Sitemesh</div>
                    <div><span style="font-weight:600;color:#0f172a;">Database:</span> MySQL</div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>