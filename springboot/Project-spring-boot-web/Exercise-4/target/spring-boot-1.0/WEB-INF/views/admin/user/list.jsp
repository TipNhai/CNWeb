<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="formUrl" value="/admin/user-list"/>
<c:url var="formAjax" value="/api/user"/>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Quản lý tài khoản</title>
</head>
<body>
<div class="main-content">
    <form:form modelAttribute="model" action="${formUrl}" id="listForm" method="GET">

        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">Quản lý Tài khoản</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb-modern">
                    <li><i class="bi bi-house-fill me-1"></i><a href="<c:url value='/admin/home'/>">Trang chủ</a></li>
                    <li class="active">Quản lý tài khoản</li>
                </ol>
            </nav>
        </div>

        <!-- Alert -->
        <c:if test="${messageResponse != null}">
            <div class="alert alert-${alert} mb-4">
                <i class="bi bi-info-circle-fill"></i>
                ${messageResponse}
                <button type="button" class="btn-close" onclick="this.parentElement.remove()"></button>
            </div>
        </c:if>

        <!-- Search Card -->
        <div class="search-card mb-4">
            <div class="search-card-header" data-bs-toggle="collapse" data-bs-target="#searchBody">
                <span class="search-card-title">
                    <i class="bi bi-funnel-fill text-primary"></i> Tìm kiếm
                </span>
                <i class="bi bi-chevron-down" style="color:#94a3b8;"></i>
            </div>
            <div class="collapse show" id="searchBody">
                <div class="search-card-body">
                    <div class="row g-3">
                        <div class="col-12 col-md-8">
                            <label class="form-label">Giá trị tìm kiếm</label>
                            <form:input path="searchValue" cssClass="form-control" placeholder="Tìm theo tên, username..." />
                        </div>
                        <div class="col-12 col-md-4 d-flex align-items-end">
                            <button id="btnSearch" type="button" class="btn btn-primary w-100">
                                <i class="bi bi-search"></i> Tìm kiếm
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Table Card -->
        <div class="table-wrapper">
            <div class="table-toolbar">
                <span class="table-toolbar-title">
                    <i class="bi bi-people-fill text-primary me-1"></i> Danh sách người dùng
                </span>
                <div class="d-flex gap-2">
                    <a href="<c:url value='/admin/user-edit'/>" class="btn btn-primary btn-sm">
                        <i class="bi bi-person-plus-fill"></i> Thêm người dùng
                    </a>
                    <button id="btnDelete" type="button" disabled
                            class="btn btn-danger btn-sm"
                            onclick="warningBeforeDelete()">
                        <i class="bi bi-trash3"></i> Xóa đã chọn
                    </button>
                </div>
            </div>

            <div class="table-responsive">
                <display:table name="model.listResult" cellspacing="0" cellpadding="0"
                    requestURI="${formUrl}" partialList="true" sort="external"
                    size="${model.totalItems}" defaultsort="2" defaultorder="ascending"
                    id="tableList" pagesize="${model.maxPageItems}" export="false"
                    class="table-modern w-100">

                    <display:column title="<input type='checkbox' id='checkAll' class='check-box-element' style='accent-color:#2563eb;width:15px;height:15px;'>"
                        class="col-check" headerClass="col-check">
                        <input type="checkbox" name="checkList" value="${tableList.id}"
                               id="checkbox_${tableList.id}" class="check-box-element"
                               style="accent-color:#2563eb;width:15px;height:15px;" />
                    </display:column>

                    <display:column headerClass="text-nowrap" property="userName" title="Tên đăng nhập" />
                    <display:column headerClass="text-nowrap" property="fullName" title="Tên đầy đủ" />

                    <display:column headerClass="col-actions text-nowrap" title="Thao tác">
                        <div class="d-flex gap-1 justify-content-center">
                            <c:if test="${tableList.roleCode != 'MANAGER'}">
                                <a class="btn btn-primary btn-sm btn-icon"
                                   title="Cập nhật người dùng"
                                   href="<c:url value='/admin/user-edit-${tableList.id}'/>">
                                    <i class="bi bi-pencil-fill"></i>
                                </a>
                            </c:if>
                            <c:if test="${tableList.roleCode == 'MANAGER'}">
                                <span class="badge-modern badge-warning">
                                    <i class="bi bi-shield-fill"></i> Manager
                                </span>
                            </c:if>
                        </div>
                    </display:column>
                </display:table>
            </div>
        </div>

    </form:form>
</div>

<script type="text/javascript">
    $(document).ready(function () {
        $('#btnSearch').click(function () {
            $('#listForm').submit();
        });

        $(document).on('change', '.check-box-element', function() {
            var anyChecked = $('tbody .check-box-element:checked').length > 0;
            $('#btnDelete').prop('disabled', !anyChecked);
        });

        $('#checkAll').change(function() {
            $('tbody .check-box-element').prop('checked', this.checked);
            $('#btnDelete').prop('disabled', !this.checked);
        });
    });

    function warningBeforeDelete() {
        showAlertBeforeDelete(function () {
            var dataArray = $('tbody input[type=checkbox]:checked').map(function () {
                return $(this).val();
            }).get();
            deleteUser(dataArray);
        });
    }

    function deleteUser(data) {
        $.ajax({
            url: '${formAjax}/',
            type: 'DELETE',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                window.location.href = "<c:url value='/admin/user-list?message=delete_success'/>";
            },
            error: function (res) {
                console.log(res);
                window.location.href = "<c:url value='/admin/user-list?message=error_system'/>";
            }
        });
    }
</script>
</body>
</html>