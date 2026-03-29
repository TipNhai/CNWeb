<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bất Động Sản Việt</title>

    <!-- DNS Prefetch & Preconnect cho CDN -->
    <link rel="dns-prefetch" href="//fonts.googleapis.com">
    <link rel="dns-prefetch" href="//cdn.jsdelivr.net">
    <link rel="preconnect" href="https://fonts.googleapis.com" crossorigin>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <!-- Google Fonts (Inter + Outfit) -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Outfit:wght@300;400;600;700;800&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <!-- Bootstrap Icons (dùng thay cho Font Awesome - tiết kiệm ~400KB) -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- Custom Web CSS -->
    <link rel="stylesheet" href="web/css/main-web.css">
</head>
<body>

    <!-- Navigation -->
    <%@ include file="/common/web/header.jsp" %>

    <!-- Page Body -->
    <dec:body/>

    <!-- Footer -->
    <%@ include file="/common/web/footer.jsp" %>

    <!-- jQuery -->
    <script src="web/vendor/jquery/jquery.min.js" defer></script>

    <!-- Bootstrap 5 JS (defer để không block render) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" defer></script>

    <!-- Mobile Menu Script -->
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var hamburger = document.getElementById('navHamburger');
            var mobileMenu = document.getElementById('mobileMenu');
            var overlay = document.getElementById('mobileMenuOverlay');

            function closeMobileMenu() {
                if (mobileMenu) mobileMenu.classList.remove('show');
                if (overlay) overlay.classList.remove('show');
            }

            if (hamburger) {
                hamburger.addEventListener('click', function () {
                    mobileMenu.classList.toggle('show');
                    overlay.classList.toggle('show');
                });
            }
            if (overlay) {
                overlay.addEventListener('click', closeMobileMenu);
            }
        });
    </script>

</body>
</html>