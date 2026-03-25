<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="formUrl" value="/admin/building-edit" />
<c:url var="apiUrl" value="/api/building" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Chỉnh sửa tòa nhà</title>
</head>
<body>
<div class="main-content">

    <!-- Page Header -->
    <div class="page-header">
        <h1 class="page-title">
            <c:choose>
                <c:when test="${not empty model.id}">Chỉnh sửa Tòa nhà</c:when>
                <c:otherwise>Thêm Tòa nhà mới</c:otherwise>
            </c:choose>
        </h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb-modern">
                <li><i class="bi bi-house-fill me-1"></i><a href="<c:url value='/admin/home'/>">Trang chủ</a></li>
                <li><a href="<c:url value='/admin/building-list'/>">Quản lý tòa nhà</a></li>
                <li class="active">
                    <c:choose>
                        <c:when test="${not empty model.id}">Chỉnh sửa</c:when>
                        <c:otherwise>Thêm mới</c:otherwise>
                    </c:choose>
                </li>
            </ol>
        </nav>
    </div>

    <!-- Alert thông báo kết quả -->
    <c:if test="${messageResponse != null}">
        <div class="alert alert-${alert} mb-4">
            <i class="bi bi-info-circle-fill"></i>
            ${messageResponse}
            <button type="button" class="btn-close" onclick="this.parentElement.remove()"></button>
        </div>
    </c:if>

    <!-- Validation Alert (giữ nguyên id để JS hoạt động) -->
    <div id="validationAlert" class="alert alert-danger mb-4" style="display:none;">
        <strong><i class="bi bi-exclamation-triangle-fill me-1"></i> Vui lòng nhập đầy đủ các trường bắt buộc:</strong>
        <ul id="validationErrors" style="margin: 8px 0 0 16px; padding: 0;"></ul>
        <button type="button" class="btn-close" onclick="$('#validationAlert').fadeOut();"></button>
    </div>

    <form:form modelAttribute="model" action="${formUrl}" id="editForm" method="POST" enctype="multipart/form-data">
        <form:input path="id" type="hidden" />

        <div class="row g-4">
            <!-- Main Form Column -->
            <div class="col-12 col-lg-8">

                <!-- Thông tin cơ bản -->
                <div class="card-modern mb-4">
                    <div class="card-modern-header">
                        <h5 class="card-modern-title">
                            <i class="bi bi-info-circle-fill"></i> Thông tin cơ bản
                        </h5>
                    </div>
                    <div class="card-modern-body">
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label">Tên tòa nhà <span style="color:#ef4444;">*</span></label>
                                <form:input type="text" path="name" cssClass="form-control" placeholder="Nhập tên tòa nhà..." />
                            </div>
                            <div class="col-12 col-md-4">
                                <label class="form-label">Quận <span style="color:#ef4444;">*</span></label>
                                <form:select path="district" cssClass="form-control">
                                    <form:option value="">--- Chọn Quận ---</form:option>
                                    <form:options items="${districtmaps}" />
                                </form:select>
                            </div>
                            <div class="col-12 col-md-4">
                                <label class="form-label">Phường <span style="color:#ef4444;">*</span></label>
                                <form:input type="text" path="ward" cssClass="form-control" placeholder="Tên phường..." />
                            </div>
                            <div class="col-12 col-md-4">
                                <label class="form-label">Đường <span style="color:#ef4444;">*</span></label>
                                <form:input type="text" path="street" cssClass="form-control" placeholder="Tên đường..." />
                            </div>
                            <div class="col-12">
                                <label class="form-label">Kết cấu</label>
                                <form:input type="text" path="structure" cssClass="form-control" placeholder="Mô tả kết cấu..." />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Thông tin diện tích & giá -->
                <div class="card-modern mb-4">
                    <div class="card-modern-header">
                        <h5 class="card-modern-title">
                            <i class="bi bi-rulers"></i> Diện tích &amp; Giá
                        </h5>
                    </div>
                    <div class="card-modern-body">
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="form-label">Số tầng hầm</label>
                                <form:input type="number" path="numberOfBasement" cssClass="form-control" placeholder="Số tầng..." />
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label">Diện tích sàn (m²) <span style="color:#ef4444;">*</span></label>
                                <form:input type="number" path="floorArea" cssClass="form-control" placeholder="m²" />
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label">Hướng</label>
                                <form:input type="text" path="direction" cssClass="form-control" placeholder="Đông, Tây, Nam, Bắc..." />
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label">Hạng</label>
                                <form:input type="text" path="level" cssClass="form-control" placeholder="A, B, C..." />
                            </div>
                            <div class="col-12">
                                <label class="form-label">Diện tích thuê</label>
                                <form:input type="text" path="strRentArea" cssClass="form-control" placeholder="VD: 50-100m²" />
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label">Giá thuê (nghìn đồng/m²) <span style="color:#ef4444;">*</span></label>
                                <form:input type="number" path="rentPrice" cssClass="form-control" placeholder="Giá..." />
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label">Mô tả giá <span style="color:#ef4444;">*</span></label>
                                <form:input type="text" path="rentPriceDescription" cssClass="form-control" placeholder="VD: Chưa bao gồm VAT..." />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Loại tòa nhà -->
                <div class="card-modern mb-4">
                    <div class="card-modern-header">
                        <h5 class="card-modern-title">
                            <i class="bi bi-tag-fill"></i> Loại tòa nhà <span style="color:#ef4444; font-size:11px; font-weight:400;">*</span>
                        </h5>
                    </div>
                    <div class="card-modern-body">
                        <div class="checkbox-group">
                            <c:forEach var="entry" items="${buildingTypeMaps}">
                                <label class="checkbox-item">
                                    <form:checkbox path="typeCode" value="${entry.key}" />
                                    ${entry.value}
                                </label>
                            </c:forEach>
                        </div>
                    </div>
                </div>

            </div>

            <!-- Side Column -->
            <div class="col-12 col-lg-4">

                <!-- Mô tả thêm -->
                <div class="card-modern mb-4">
                    <div class="card-modern-header">
                        <h5 class="card-modern-title"><i class="bi bi-card-text"></i> Mô tả thêm</h5>
                    </div>
                    <div class="card-modern-body">
                        <label class="form-label">Ghi chú</label>
                        <form:input type="text" path="note" cssClass="form-control" placeholder="Ghi chú thêm..." />
                    </div>
                </div>

                <!-- Hình đại diện -->
                <div class="card-modern mb-4">
                    <div class="card-modern-header">
                        <h5 class="card-modern-title"><i class="bi bi-image-fill"></i> Hình đại diện</h5>
                    </div>
                    <div class="card-modern-body">
                        <c:if test="${not empty model.image}">
                            <div class="mb-3 text-center">
                                <img src="<c:url value='${model.image}'/>" alt="Hình đại diện tòa nhà" class="img-thumbnail" style="max-height: 200px;" />
                            </div>
                        </c:if>
                        <div class="upload-area">
                            <i class="bi bi-cloud-upload fs-3 mb-2" style="display:block;"></i>
                            <span>Chọn ảnh để tải lên</span>
                            <input type="file" id="uploadImage" name="uploadImage" accept="image/*" />
                        </div>
                    </div>
                </div>

                <!-- Actions -->
                <div class="card-modern">
                    <div class="card-modern-body d-flex flex-column gap-2">
                        <button type="button" class="btn btn-primary w-100" id="btnAddOrUpdateBuilding">
                            <i class="bi bi-save-fill"></i>
                            <c:choose>
                                <c:when test="${not empty model.id}">Cập nhật tòa nhà</c:when>
                                <c:otherwise>Thêm tòa nhà</c:otherwise>
                            </c:choose>
                        </button>
                        <button type="button" class="btn btn-outline w-100"
                                onclick="window.location.href='<c:url value="/admin/building-list"/>'">
                            <i class="bi bi-arrow-left"></i> Hủy & Quay lại
                        </button>
                    </div>
                </div>

            </div>
        </div>
    </form:form>
</div>

<script>
    $(document).ready(function() {
        $('#btnAddOrUpdateBuilding').click(function (e) {
            e.preventDefault();

            // Validate required fields (giữ nguyên IDs)
            var errors = [];
            if ($('#name').val().trim() === '') errors.push('Tên tòa nhà');
            if ($('#district').val() === '' || $('#district').val() === null) errors.push('Quận');
            if ($('#ward').val().trim() === '') errors.push('Phường');
            if ($('#street').val().trim() === '') errors.push('Đường');
            if ($('#floorArea').val().trim() === '') errors.push('Diện tích sàn');
            if ($('#rentPrice').val().trim() === '') errors.push('Giá thuê');
            if ($('#rentPriceDescription').val().trim() === '') errors.push('Mô tả giá');
            if ($('input[name="typeCode"]:checked').length === 0) errors.push('Loại tòa nhà');

            if (errors.length > 0) {
                var list = '';
                $.each(errors, function(i, msg) { list += '<li>' + msg + '</li>'; });
                $('#validationErrors').html(list);
                $('#validationAlert').fadeIn();
                $('html, body').animate({ scrollTop: $('#validationAlert').offset().top - 80 }, 300);
                return;
            }
            $('#validationAlert').hide();

            var data = {};
            var typeCode = [];
            var formData = $('#editForm').serializeArray();
            $.each(formData, function (i, v) {
                if (v.value !== "") {
                    if (v.name == 'typeCode') { typeCode.push(v.value); }
                    else { data[v.name] = v.value; }
                }
            });
            data['typeCode'] = typeCode;

            var imageBase64 = '';
            var file = $('#uploadImage')[0].files[0];
            if (file) {
                var reader = new FileReader();
                reader.readAsDataURL(file);
                reader.onload = function () {
                    imageBase64 = reader.result;
                    data['imageBase64'] = imageBase64;
                    data['imageName'] = file.name;
                    submitData(data);
                };
                reader.onerror = function (error) { console.log('Error: ', error); };
            } else {
                submitData(data);
            }
        });

        function submitData(data) {
            $.ajax({
                type: 'POST',
                url: '${apiUrl}',
                data: JSON.stringify(data),
                dataType: 'json',
                contentType: 'application/json',
                success: function (res) {
                    window.location.href = "<c:url value='/admin/building-list?message=success'/>";
                },
                error: function (res) {
                    console.log('failed'); console.log(res);
                }
            });
        }
    });
</script>
</body>
</html>