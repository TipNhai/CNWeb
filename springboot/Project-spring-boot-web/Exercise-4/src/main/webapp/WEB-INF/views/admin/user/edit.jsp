<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="formUrl" value="/api/user" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <title>Chỉnh sửa người dùng</title>
</head>

<div class="main-content">
    <div class="page-header">
        <h1 class="page-title">
            <c:choose>
                <c:when test="${not empty model.id}">Chỉnh sửa Người dùng</c:when>
                <c:otherwise>Thêm Người dùng mới</c:otherwise>
            </c:choose>
        </h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb-modern">
                <li><i class="bi bi-house-fill me-1"></i><a href="#">Trang chủ</a></li>
                <li><a href="<c:url value='/admin/user-list'/>">Quản lý tài khoản</a></li>
                <li class="active">
                    <c:choose>
                        <c:when test="${not empty model.id}">Chỉnh sửa</c:when>
                        <c:otherwise>Thêm mới</c:otherwise>
                    </c:choose>
                </li>
            </ol>
        </nav>
    </div>

    <!-- Alert -->
    <c:if test="${not empty messageResponse}">
        <div class="alert alert-${alert} mb-4">
            <i class="bi bi-info-circle-fill"></i>
            ${messageResponse}
            <button type="button" class="btn-close" onclick="this.parentElement.remove()"></button>
        </div>
    </c:if>

    <div class="row g-4 justify-content-center">
        <div class="col-12 col-md-8 col-lg-6">
            <div class="card-modern">
                <div class="card-modern-header">
                    <h5 class="card-modern-title">
                        <i class="bi bi-person-fill"></i>
                        <c:choose>
                            <c:when test="${not empty model.id}">Thông tin người dùng</c:when>
                            <c:otherwise>Tạo tài khoản mới</c:otherwise>
                        </c:choose>
                    </h5>
                </div>
                <div class="card-modern-body">
                    <form:form id="formEdit" class="form-modern" modelAttribute="model">
                        <!-- Vai trò -->
                        <div class="mb-3">
                            <label class="form-label">Vai trò <span style="color:#ef4444;">*</span></label>
                            <form:select path="roleCode" id="roleCode" cssClass="form-control">
                                <form:option value="" label="--- Chọn vai trò ---" />
                                <form:options items="${model.roleDTOs}" />
                            </form:select>
                        </div>

                        <!-- Tên đăng nhập -->
                        <div class="mb-3">
                            <label class="form-label">
                                Tên đăng nhập
                                <c:if test="${not empty model.id}">
                                    <span class="badge-modern badge-warning ms-1" style="font-size:10px;">Không thể thay đổi</span>
                                </c:if>
                            </label>
                            <c:if test="${not empty model.id}">
                                <form:input path="userName" id="userName" cssClass="form-control"
                                    disabled="true" style="background:#f8fafc; cursor:not-allowed;" />
                            </c:if>
                            <c:if test="${empty model.id}">
                                <form:input path="userName" id="userName" cssClass="form-control"
                                    placeholder="Nhập tên đăng nhập..." />
                            </c:if>
                        </div>

                        <!-- Tên đầy đủ -->
                        <div class="mb-4">
                            <label class="form-label">Tên đầy đủ</label>
                            <form:input path="fullName" id="fullName" cssClass="form-control"
                                placeholder="Nhập tên đầy đủ..." />
                        </div>

                        <!-- Hidden fields -->
                        <form:hidden path="id" id="userId" />

                        <!-- Buttons -->
                        <div class="d-flex flex-column gap-2">
                            <c:if test="${not empty model.id}">
                                <button type="button" class="btn btn-primary w-100" id="btnAddOrUpdateUsers">
                                    <i class="bi bi-save-fill"></i> Cập nhật người dùng
                                </button>
                                <button type="button" class="btn btn-warning w-100" id="btnResetPassword">
                                    <i class="bi bi-key-fill"></i> Reset mật khẩu
                                </button>
                                <img src="/img/loading.gif" style="display:none; height:40px; margin:0 auto;" id="loading_image">
                            </c:if>
                            <c:if test="${empty model.id}">
                                <button type="button" class="btn btn-primary w-100" id="btnAddOrUpdateUsers">
                                    <i class="bi bi-person-plus-fill"></i> Thêm mới người dùng
                                </button>
                                <img src="/img/loading.gif" style="display:none; height:40px; margin:0 auto;" id="loading_image">
                            </c:if>
                            <a href="<c:url value='/admin/user-list'/>" class="btn btn-outline w-100">
                                <i class="bi bi-arrow-left"></i> Quay lại danh sách
                            </a>
                        </div>

                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    $("#btnAddOrUpdateUsers").click(function (event) {
        event.preventDefault();
        var formData = $("#formEdit").serializeArray();
        var dataArray = {};
        $.each(formData, function (i, v) {
            dataArray["" + v.name + ""] = v.value;
        });
        if ($('#userId').val() != "") {
            var userId = $('#userId').val();
            var roleCode = dataArray['roleCode'];
            if (roleCode != '') {
                updateUser(dataArray, $('#userId').val());
            } else {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + userId + "?message=role_require";
            }
        } else {
            var userName = dataArray['userName'];
            var roleCode = dataArray['roleCode'];
            if (userName != '' && roleCode != '') {
                $('#loading_image').show();
                addUser(dataArray);
            } else {
                window.location.href = "<c:url value='/admin/user-edit?message=username_role_require'/>";
            }
        }
    });

    $('#btnResetPassword').click(function (event) {
        event.preventDefault();
        $('#loading_image').show();
        resetPassword($('#userId').val());
    });

    function addUser(data) {
        $.ajax({
            url: '${formUrl}',
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                $('#loading_image').hide();
                window.location.href = "<c:url value='/admin/user-edit-'/>" + res.id + "?message=insert_success";
            },
            error: function (res) {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + res.id + "?message=error_system";
            }
        });
    }

    function updateUser(data, id) {
        $.ajax({
            url: '${formUrl}/' + id,
            type: 'PUT',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + res.id + "?message=update_success";
            },
            error: function (res) {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + id + "?message=error_system";
            }
        });
    }

    function resetPassword(id) {
        $.ajax({
            url: '${formUrl}/password/' + id + '/reset',
            type: 'PUT',
            dataType: 'json',
            success: function (res) {
                $('#loading_image').hide();
                window.location.href = "<c:url value='/admin/user-edit-'/>" + res.id + "?message=reset_password_success";
            },
            error: function (res) {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + id + "?message=error_system";
            }
        });
    }
</script>