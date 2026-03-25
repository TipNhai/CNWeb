<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><dec:title default="Trang quản trị" /></title>
    <dec:head/>

    <!-- Google Fonts: Inter -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- Font Awesome 6 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <!-- SweetAlert2 -->
    <link rel="stylesheet" href="<c:url value='/admin/sweetalert/sweetalert2.min.css'/>">

    <!-- Custom Admin CSS -->
    <link rel="stylesheet" href="<c:url value='/assets/css/main-admin.css?v=103'/>">

    <!-- jQuery (Moved to head for inline scripts in children) -->
    <script src="<c:url value='/admin/js/2.1.4/jquery.min.js'/>"></script>
</head>
<body>

    <!-- TOP NAVBAR -->
    <%@ include file="/common/admin/header.jsp" %>

    <!-- SIDEBAR + MAIN WRAPPER -->
    <div class="main-wrapper" id="mainWrapper">

        <!-- SIDEBAR -->
        <%@ include file="/common/admin/menu.jsp" %>

        <!-- PAGE CONTENT -->
        <div class="main-content-wrapper">
            <dec:body />
            <%@ include file="/common/admin/footer.jsp" %>
        </div>

    </div>



    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <!-- SweetAlert2 -->
    <script src="<c:url value='/admin/sweetalert/sweetalert2.min.js'/>"></script>

    <!-- jQuery Validate -->
    <script src="<c:url value='/admin/js/jqueryvalidate/jquery.validate.min.js'/>"></script>

    <!-- Sidebar toggle script -->
    <script>
        // Toggle sidebar (mobile & desktop)
        document.addEventListener('DOMContentLoaded', function () {
            var sidebarToggle = document.getElementById('sidebarToggleBtn');
            var sidebar = document.getElementById('adminSidebar');
            if (sidebarToggle && sidebar) {
                sidebarToggle.addEventListener('click', function () {
                    if (window.innerWidth <= 992) {
                        sidebar.classList.toggle('show');
                    } else {
                        document.body.classList.toggle('sidebar-closed');
                    }
                });
            }
            // Sidebar accordion submenu
            document.querySelectorAll('.sidebar-nav-link[data-bs-toggle="collapse"]').forEach(function(link) {
                link.addEventListener('click', function(e) {
                    e.preventDefault();
                });
            });
        });

        console.log("Admin Global Script Loaded");

        // Global SweetAlert confirm delete
        function showAlertBeforeDelete(callback) {
            var swalElement = window.Swal || window.swal || window.Sweetalert2;
            if (!swalElement) {
                console.error("SweetAlert is NOT defined!");
                if (confirm('Bạn có chắc chắn muốn xóa?')) { callback(); }
                return;
            }
            swalElement({
                title: 'Xác nhận xóa',
                text: 'Bạn có chắc chắn muốn xóa những mục đã chọn?',
                type: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Xác nhận xóa',
                cancelButtonText: 'Hủy',
                confirmButtonColor: '#ef4444',
                cancelButtonColor: '#64748b'
            }).then(function (result) {
                if (result.value || result.isConfirmed) { 
                    callback(); 
                }
            });
        }
    </script>

</body>
</html>
