<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Đăng nhập</title>
    <style>
        :root {
            --primary:       #2563eb;
            --primary-hover: #1d4ed8;
            --danger:        #ef4444;
            --border:        #e2e8f0;
            --text:          #0f172a;
            --text-muted:    #94a3b8;
            --radius:        12px;
        }

        html, body { height: 100%; }

        body {
            font-family: 'Inter', -apple-system, sans-serif;
            min-height: 100vh;
            margin: 0;
            background: #f1f5f9;
        }

        .login-split {
            display: flex;
            width: 100%;
            min-height: 100vh;
            flex-direction: row;
        }

        /* Left panel */
        .login-hero {
            flex: 1;
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 50%, #1e3a5f 100%);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 60px 48px;
            position: relative;
            overflow: hidden;
        }
        .login-hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%232563eb' fill-opacity='0.06'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
        }

        .hero-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 48px;
        }
        .hero-brand-icon {
            width: 52px; height: 52px;
            background: var(--primary);
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 26px; color: #fff;
        }
        .hero-brand-name {
            font-size: 26px;
            font-weight: 800;
            color: #fff;
            letter-spacing: -.5px;
        }
        .hero-brand-name span { color: #60a5fa; }

        .hero-title {
            font-size: 34px;
            font-weight: 800;
            color: #fff;
            letter-spacing: -.8px;
            margin-bottom: 16px;
            line-height: 1.2;
            text-align: center;
        }
        .hero-subtitle {
            font-size: 15px;
            color: #94a3b8;
            text-align: center;
            max-width: 360px;
            line-height: 1.7;
        }

        .hero-stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-top: 56px;
            width: 100%;
            max-width: 380px;
        }
        .hero-stat {
            text-align: center;
            padding: 16px;
            background: rgba(255,255,255,.06);
            border: 1px solid rgba(255,255,255,.08);
            border-radius: 12px;
        }
        .hero-stat-num {
            font-size: 22px;
            font-weight: 800;
            color: #60a5fa;
        }
        .hero-stat-label {
            font-size: 11px;
            color: #64748b;
            margin-top: 3px;
        }

        @media (max-width: 768px) { .login-hero { display: none; } }

        /* Right panel - form */
        .login-form-panel {
            width: 440px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 48px 40px;
            background: #fff;
        }
        @media (max-width: 768px) { .login-form-panel { width: 100%; padding: 40px 24px; } }

        .login-form-panel .form-header { text-align: center; margin-bottom: 36px; }
        .login-form-panel .form-title {
            font-size: 26px;
            font-weight: 800;
            color: var(--text);
            letter-spacing: -.5px;
            margin-bottom: 6px;
        }
        .login-form-panel .form-subtitle { font-size: 14px; color: var(--text-muted); }

        .login-form-panel .form-group { margin-bottom: 18px; }
        .login-form-panel label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 7px;
        }
        .login-form-panel .form-control {
            display: block;
            width: 100%;
            padding: 11px 14px;
            font-size: 14px;
            font-family: 'Inter', sans-serif;
            color: var(--text);
            background: #f8fafc;
            border: 1.5px solid var(--border);
            border-radius: 10px;
            transition: all .2s;
            line-height: 1.5;
        }
        .login-form-panel .form-control:focus {
            outline: none;
            border-color: var(--primary);
            background: #fff;
            box-shadow: 0 0 0 3px rgba(37,99,235,.1);
        }

        .alert-login {
            padding: 11px 14px;
            border-radius: 10px;
            font-size: 13.5px;
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .alert-login.danger { background: #fef2f2; color: #991b1b; border: 1px solid #fecaca; }
        .alert-login.warning { background: #fffbeb; color: #92400e; border: 1px solid #fde68a; }

        .btn-login-submit {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            font-weight: 700;
            font-family: 'Inter', sans-serif;
            color: #fff;
            background: var(--primary);
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: all .2s;
            margin-top: 6px;
        }
        .btn-login-submit:hover {
            background: var(--primary-hover);
            box-shadow: 0 6px 16px rgba(37,99,235,.35);
            transform: translateY(-1px);
        }
        .btn-login-submit:active { transform: scale(.98); }

        .form-divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 20px 0;
            color: var(--text-muted);
            font-size: 12.5px;
        }
        .form-divider::before,
        .form-divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border);
        }

        .form-footer {
            text-align: center;
            margin-top: 24px;
            font-size: 13px;
            color: var(--text-muted);
        }
        .form-footer a { color: var(--primary); font-weight: 600; }

        .remember-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }
        .remember-label {
            display: flex;
            align-items: center;
            gap: 7px;
            font-size: 13px;
            color: #374151;
            cursor: pointer;
        }
        .remember-label input[type="checkbox"] {
            accent-color: var(--primary);
            width: 15px; height: 15px;
        }
        .forgot-link { font-size: 13px; color: var(--primary); font-weight: 500; }
    </style>
</head>
<body>
<div class="login-split">

    <!-- Left Hero Panel -->
    <div class="login-hero">
        <div class="hero-brand">
            <div class="hero-brand-icon"><i class="bi bi-buildings-fill"></i></div>
            <span class="hero-brand-name">BDS<span>Việt</span></span>
        </div>
        <h1 class="hero-title">Hệ thống Quản lý<br>Bất Động Sản</h1>
        <p class="hero-subtitle">
            Nền tảng quản lý bất động sản chuyên nghiệp, hiện đại và bảo mật cao.
        </p>
        <div class="hero-stats">
            <div class="hero-stat">
                <div class="hero-stat-num">500+</div>
                <div class="hero-stat-label">Tòa nhà</div>
            </div>
            <div class="hero-stat">
                <div class="hero-stat-num">1.2K</div>
                <div class="hero-stat-label">Khách hàng</div>
            </div>
            <div class="hero-stat">
                <div class="hero-stat-num">99%</div>
                <div class="hero-stat-label">Hài lòng</div>
            </div>
        </div>
    </div>

    <!-- Right Form Panel -->
    <div class="login-form-panel">
        <div style="width:100%; max-width: 360px;">
            <div class="form-header">
                <div class="form-title">Chào mừng trở lại 👋</div>
                <div class="form-subtitle">Đăng nhập vào hệ thống quản trị</div>
            </div>

            <!-- Error alerts (JSTL giữ nguyên logic) -->
            <c:if test="${param.incorrectAccount != null}">
                <div class="alert-login danger">
                    <i class="bi bi-exclamation-circle-fill"></i>
                    Tên đăng nhập hoặc mật khẩu không đúng
                </div>
            </c:if>
            <c:if test="${param.accessDenied != null}">
                <div class="alert-login danger">
                    <i class="bi bi-shield-exclamation"></i>
                    Bạn không có quyền truy cập vào trang này
                </div>
            </c:if>
            <c:if test="${param.sessionTimeout != null}">
                <div class="alert-login warning">
                    <i class="bi bi-clock-history"></i>
                    Phiên đăng nhập đã hết hạn, vui lòng đăng nhập lại
                </div>
            </c:if>

            <!-- Login Form (giữ nguyên action, name, id) -->
            <form action="j_spring_security_check" id="formLogin" method="post">
                <div class="form-group">
                    <label for="userName">Tên đăng nhập</label>
                    <input type="text" class="form-control" id="userName" name="j_username"
                           placeholder="Nhập tên đăng nhập" autocomplete="username">
                </div>

                <div class="form-group">
                    <label for="password">Mật khẩu</label>
                    <input type="password" class="form-control" id="password" name="j_password"
                           placeholder="Nhập mật khẩu" autocomplete="current-password">
                </div>

                <div class="remember-row">
                    <label class="remember-label">
                        <input type="checkbox" value="" id="rememberMe">
                        Ghi nhớ đăng nhập
                    </label>
                    <a href="#!" class="forgot-link">Quên mật khẩu?</a>
                </div>

                <button type="submit" class="btn-login-submit">
                    Đăng nhập
                </button>
            </form>

            <div class="form-footer">
                Chưa có tài khoản? <a href="#!">Liên hệ quản trị viên</a>
            </div>
        </div>
    </div>

</div>
</body>
</html>