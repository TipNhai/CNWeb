<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bất Động Sản Việt</title>

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- Font Awesome 6 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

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
    <script src="web/vendor/jquery/jquery.min.js"></script>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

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