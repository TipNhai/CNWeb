<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@include file="/common/taglib.jsp" %>
        <c:url var="formUrl" value="/admin/building-list" />
        <c:url var="formAjax" value="/api/building" />

        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
            <title>Quản lý tòa nhà</title>
        </head>

        <body>
            <div class="main-content">
                <form:form modelAttribute="model" action="${formUrl}" id="listForm" method="GET">

                    <!-- Page Header -->
                    <div class="page-header">
                        <h1 class="page-title">Quản lý Tòa nhà</h1>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb-modern">
                                <li><i class="bi bi-house-fill me-1"></i><a href="<c:url value='/admin/home'/>">Trang
                                        chủ</a></li>
                                <li class="active">Quản lý tòa nhà</li>
                            </ol>
                        </nav>
                    </div>

                    <!-- Alert message -->
                    <c:if test="${messageResponse != null}">
                        <div class="alert alert-${alert} mb-4" role="alert">
                            <i class="bi bi-info-circle-fill"></i>
                            ${messageResponse}
                            <button type="button" class="btn-close" onclick="this.parentElement.remove()"></button>
                        </div>
                    </c:if>

                    <!-- Search Filter Card -->
                    <div class="search-card mb-4">
                        <div class="search-card-header" data-bs-toggle="collapse" data-bs-target="#searchBody">
                            <span class="search-card-title">
                                <i class="bi bi-funnel-fill text-primary"></i> Bộ lọc tìm kiếm
                            </span>
                            <i class="bi bi-chevron-down" style="color:#94a3b8; transition: transform .2s;"></i>
                        </div>
                        <div class="collapse show" id="searchBody">
                            <div class="search-card-body">
                                <!-- Row 1 -->
                                <div class="row g-3 mb-3">
                                    <div class="col-12 col-md-6">
                                        <label class="form-label">Tên tòa nhà</label>
                                        <form:input path="name" cssClass="form-control"
                                            placeholder="Nhập tên tòa nhà..." />
                                    </div>
                                    <div class="col-12 col-md-6">
                                        <label class="form-label">Diện tích sàn</label>
                                        <form:input path="floorArea" cssClass="form-control" placeholder="m²" />
                                    </div>
                                </div>
                                <!-- Row 2 -->
                                <div class="row g-3 mb-3">
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Quận</label>
                                        <form:select path="district" cssClass="form-control">
                                            <form:option value="" label="--- Chọn Quận ---" />
                                            <form:options items="${districtmaps}" />
                                        </form:select>
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Phường</label>
                                        <form:input path="ward" cssClass="form-control" placeholder="Tên phường..." />
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Đường</label>
                                        <form:input path="street" cssClass="form-control" placeholder="Tên đường..." />
                                    </div>
                                </div>
                                <!-- Row 3 -->
                                <div class="row g-3 mb-3">
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Số tầng hầm</label>
                                        <form:input path="numberOfBasement" cssClass="form-control"
                                            placeholder="Số tầng..." />
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Hướng</label>
                                        <form:input path="direction" cssClass="form-control"
                                            placeholder="Đông, Tây..." />
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Hạng</label>
                                        <form:input path="level" cssClass="form-control" placeholder="A, B, C..." />
                                    </div>
                                </div>
                                <!-- Row 4 -->
                                <div class="row g-3 mb-3">
                                    <div class="col-6 col-md-3">
                                        <label class="form-label">Diện tích từ (m²)</label>
                                        <form:input path="areaFrom" cssClass="form-control" placeholder="Từ..." />
                                    </div>
                                    <div class="col-6 col-md-3">
                                        <label class="form-label">Diện tích đến (m²)</label>
                                        <form:input path="areaTo" cssClass="form-control" placeholder="Đến..." />
                                    </div>
                                    <div class="col-6 col-md-3">
                                        <label class="form-label">Giá thuê từ</label>
                                        <form:input path="rentPriceFrom" cssClass="form-control" placeholder="Từ..." />
                                    </div>
                                    <div class="col-6 col-md-3">
                                        <label class="form-label">Giá thuê đến</label>
                                        <form:input path="rentPriceTo" cssClass="form-control" placeholder="Đến..." />
                                    </div>
                                </div>
                                <!-- Row 5 -->
                                <div class="row g-3 mb-3">
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Tên quản lý</label>
                                        <form:input path="managerName" cssClass="form-control"
                                            placeholder="Tên quản lý..." />
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">SĐT quản lý</label>
                                        <form:input path="managerPhone" cssClass="form-control"
                                            placeholder="Số điện thoại..." />
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <label class="form-label">Nhân viên phụ trách</label>
                                        <div class="checkbox-group">
                                            <c:forEach var="item" items="${staffLists}">
                                                <label class="checkbox-item">
                                                    <form:checkbox path="staffIds" value="${item.key}" />
                                                    ${item.value}
                                                </label>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </div>
                                <!-- Row 6: Loại tòa nhà -->
                                <div class="mb-3">
                                    <label class="form-label">Loại tòa nhà</label>
                                    <div class="checkbox-group">
                                        <c:forEach var="entry" items="${buildingTypeMaps}">
                                            <label class="checkbox-item">
                                                <form:checkbox path="typeCode" value="${entry.key}" />
                                                ${entry.value}
                                            </label>
                                        </c:forEach>
                                    </div>
                                </div>
                                <!-- Search Button -->
                                <div>
                                    <button id="btnSearch" type="button" class="btn btn-primary">
                                        <i class="bi bi-search"></i> Tìm kiếm
                                    </button>
                                    <button type="reset" class="btn btn-outline ms-2">
                                        <i class="bi bi-arrow-counterclockwise"></i> Đặt lại
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Table Card -->
                    <div class="table-wrapper">
                        <div class="table-toolbar">
                            <span class="table-toolbar-title">
                                <i class="bi bi-list-ul text-primary me-1"></i> Danh sách tòa nhà
                            </span>
                            <div class="d-flex gap-2">
                                <a href="<c:url value='/admin/building-edit'/>" class="btn btn-primary btn-sm">
                                    <i class="bi bi-plus-lg"></i> Thêm tòa nhà
                                </a>
                                <button id="btnDelete" type="button" disabled class="btn btn-danger btn-sm">
                                    <i class="bi bi-trash3"></i> Xóa đã chọn
                                </button>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <display:table name="model.listResult" cellspacing="0" cellpadding="0"
                                requestURI="${formUrl}" partialList="true" sort="external" size="${model.totalItems}"
                                defaultsort="2" defaultorder="ascending" id="tableList" pagesize="${model.maxPageItems}"
                                export="false" class="table-modern w-100">

                                <display:column
                                    title="<input type='checkbox' id='checkAll' class='check-box-element' style='accent-color:#2563eb;width:15px;height:15px;'>"
                                    class="col-check" headerClass="col-check">
                                    <input type="checkbox" name="checkList" value="${tableList.id}"
                                        id="checkbox_${tableList.id}" class="check-box-element"
                                        style="accent-color:#2563eb;width:15px;height:15px;" />
                                </display:column>

                                <display:column headerClass="text-nowrap" property="name" title="Tên tòa nhà" />
                                <display:column headerClass="text-center" title="Hình ảnh">
                                    <c:if test="${not empty tableList.image}">
                                        <img src="<c:url value='${tableList.image}'/>" alt="Hình ảnh"
                                            style="max-width: 80px; max-height: 80px;" class="img-thumbnail" />
                                    </c:if>
                                    <c:if test="${empty tableList.image}">
                                        <span class="text-muted fst-italic">Không có ảnh</span>
                                    </c:if>
                                </display:column>
                                <display:column headerClass="text-nowrap" property="address" title="Địa chỉ" />
                                <display:column headerClass="text-nowrap" property="numberOfBasement"
                                    title="Tầng hầm" />
                                <display:column headerClass="text-nowrap" property="managerName" title="Quản lý" />
                                <display:column headerClass="text-nowrap" property="managerPhone" title="SĐT quản lý" />
                                <display:column headerClass="text-nowrap" property="floorArea" title="DT sàn" />
                                <display:column headerClass="text-nowrap" property="emptyArea" title="DT trống" />
                                <display:column headerClass="text-nowrap" property="rentArea" title="DT thuê" />
                                <display:column headerClass="text-nowrap" property="serviceFee" title="Phí môi giới" />

                                <display:column headerClass="col-actions text-nowrap" title="Thao tác">
                                    <div class="d-flex gap-1 justify-content-center">
                                        <button type="button" class="btn btn-success btn-sm btn-icon"
                                            title="Giao tòa nhà" onclick="openAssignModal(${tableList.id})">
                                            <i class="bi bi-people-fill"></i>
                                        </button>
                                        <a class="btn btn-primary btn-sm btn-icon" title="Chỉnh sửa"
                                            href="<c:url value='/admin/building-edit-${tableList.id}'/>">
                                            <i class="bi bi-pencil-fill"></i>
                                        </a>
                                        <button type="button" class="btn btn-danger btn-sm btn-icon btn-delete-building" title="Xóa"
                                            data-id="${tableList.id}">
                                            <i class="bi bi-trash3-fill"></i>
                                        </button>
                                    </div>
                                </display:column>
                            </display:table>
                        </div>
                    </div>

                </form:form>

                <!-- Modal giao tòa nhà (giữ nguyên logic) -->
                <div class="modal fade" id="assignModal" tabindex="-1" aria-labelledby="assignModalLabel">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title" id="assignModalLabel">
                                    <i class="bi bi-people-fill text-primary me-2"></i>Giao tòa nhà cho nhân viên
                                </h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                            </div>
                            <div class="modal-body">
                                <table class="table-modern w-100">
                                    <thead>
                                        <tr>
                                            <th style="width:50px; text-align:center;">Chọn</th>
                                            <th>Tên Nhân Viên</th>
                                        </tr>
                                    </thead>
                                    <tbody id="staffTableBody"></tbody>
                                </table>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn btn-primary" id="btnAssignConfirm">
                                    Xác nhận giao
                                </button>
                                <button type="button" class="btn btn-outline" data-bs-dismiss="modal">Đóng</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <script type="text/javascript">
                $(document).ready(function () {

                    $('#btnSearch').click(function (e) {
                        e.preventDefault();
                        $('#listForm').submit();
                    });

                    // Enable delete button when checkboxes selected
                    $(document).on('change', '.check-box-element', function () {
                        var anyChecked = $('.check-box-element:checked').length > 0;
                        $('#btnDelete').prop('disabled', !anyChecked);
                    });

                    // Check all
                    $('#checkAll').change(function () {
                        $('.check-box-element').prop('checked', this.checked);
                        $('#btnDelete').prop('disabled', !this.checked);
                    });

                    // Handle Multiple Delete Button Click
                    $('#btnDelete').click(function(e) {
                         e.preventDefault();
                         warningBeforeDelete();
                    });

                    // Handle Single Delete Button Click
                    $(document).on('click', '.btn-delete-building', function(e) {
                         e.preventDefault();
                         var id = $(this).data('id');
                         deleteSingleBuilding(id);
                    });
                });

                function warningBeforeDelete() {
                    showAlertBeforeDelete(function () {
                        var dataArray = $('input[name="checkList"]:checked').map(function () {
                            return $(this).val();
                        }).get();
                        deleteBuilding(dataArray);
                    });
                }

                function deleteBuilding(data) {
                    $.ajax({
                        url: '${formAjax}/' + data,
                        type: 'DELETE',
                        success: function (res) {
                            window.location.href = "<c:url value='/admin/building-list?message=delete_success'/>";
                        },
                        error: function (res) {
                            console.log(res);
                            window.location.href = "<c:url value='/admin/building-list?message=error_system'/>";
                        }
                    });
                }

                function deleteSingleBuilding(id) {
                    showAlertBeforeDelete(function () {
                        deleteBuilding([id]);
                    });
                }

                var currentBuildingId = null;

                function openAssignModal(buildingId) {
                    currentBuildingId = buildingId;
                    loadStaffs(buildingId);
                    var myModal = new bootstrap.Modal(document.getElementById('assignModal'));
                    myModal.show();
                }

                function loadStaffs(buildingId) {
                    $.ajax({
                        url: '${formAjax}/' + buildingId + '/staffs',
                        type: 'GET',
                        dataType: 'json',
                        success: function (res) {
                            var staffTableBody = $('#staffTableBody');
                            staffTableBody.empty();
                            $.each(res.data, function (index, item) {
                                var row = '<tr>' +
                                    '<td class="text-center">' +
                                    '<input type="checkbox" name="staffIds" value="' + item.staffId + '" class="staff-checkbox" ' + item.checked + ' style="accent-color:#2563eb;width:15px;height:15px;">' +
                                    '</td>' +
                                    '<td>' + item.fullName + '</td>' +
                                    '</tr>';
                                staffTableBody.append(row);
                            });
                        },
                        error: function (res) {
                            console.log(res);
                        }
                    });
                }

                $('#btnAssignConfirm').click(function () {
                    var selectedStaffs = [];
                    $('.staff-checkbox:checked').each(function () {
                        selectedStaffs.push($(this).val());
                    });

                    var data = {
                        buildingId: currentBuildingId,
                        staffs: selectedStaffs
                    };

                    assignment(data);
                });

                function assignment(data) {
                    $.ajax({
                        url: '${formAjax}/assignmentbuilding',
                        type: 'POST',
                        data: JSON.stringify(data),
                        contentType: 'application/json',
                        success: function (res) {
                            window.location.href = "<c:url value='/admin/building-list?message=assignment_success'/>";
                        },
                        error: function (res) {
                            console.log(res);
                            window.location.href = "<c:url value='/admin/building-list?message=error_system'/>";
                        }
                    });
                }
            </script>
        </body>

        </html>