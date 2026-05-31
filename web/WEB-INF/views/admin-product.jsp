<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<c:import url="/WEB-INF/inc/header.jsp" />

<div class="container mt-5 mb-5">
    <c:if test="${not empty param.status}">
        <div class="alert ${param.status == 'added' ? 'alert-success' : 'alert-danger'} alert-dismissible fade show" role="alert">
            <i class="fa-solid ${param.status == 'added' ? 'fa-circle-check' : 'fa-trash-can'} me-2"></i>
            ${param.status == 'added' ? 'Lưu thông tin xe máy thành công!' : 'Đã xóa dữ liệu xe máy!'}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <div class="card shadow-lg border-0">
        <div class="card-header ${product == null ? 'bg-success' : 'bg-primary'} text-white py-3">
            <h4 class="mb-0">
                <i class="fa-solid ${product == null ? 'fa-plus' : 'fa-pen-to-square'} me-2"></i>
                ${product == null ? "THÊM XE MÁY MỚI" : "CHỈNH SỬA THÔNG TIN XE"}
            </h4>
        </div>
        <div class="card-body p-4">
            <form action="${pageContext.request.contextPath}/admin-product" method="post">
                <%-- Hidden ID để Servlet phân biệt Insert/Update --%>
                <input type="hidden" name="id" value="${product.id}">

                <div class="row">
                    <div class="col-md-8 mb-3">
                        <label class="form-label fw-bold">Tên xe máy:</label>
                        <input type="text" name="name" class="form-control" 
                               value="${product.name}" placeholder="Ví dụ: Honda SH 150i" required>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-bold">Giá bán (Triệu VNĐ):</label>
                        <input type="number" step="0.1" name="price" class="form-control" 
                               value="${product != null ? product.price : 0}" required>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Đường dẫn ảnh (URL):</label>
                        <input type="text" name="image" class="form-control" 
                               value="${product.image}" placeholder="https://..." required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-bold">Số lượng kho:</label>
                        <input type="number" name="quantity" class="form-control" 
                               value="${product != null ? product.quantity : 1}" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-bold">Danh mục (Hãng):</label>
                        <select name="id_category" class="form-select">
                            <option value="1" ${product.id_category == 1 ? 'selected' : ''}>Honda</option>
                            <option value="2" ${product.id_category == 2 ? 'selected' : ''}>Yamaha</option>
                            <option value="3" ${product.id_category == 3 ? 'selected' : ''}>Suzuki</option>
                        </select>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Mô tả chi tiết:</label>
                    <textarea name="description" class="form-control" rows="4" 
                              placeholder="Nhập thông số kỹ thuật, bảo hành...">${product.description}</textarea>
                </div>

                <div class="mb-4">
                    <div class="form-check form-switch">
                        <input type="checkbox" name="status" class="form-check-input" id="status" 
                               ${product == null || product.status ? "checked" : ""}>
                        <label class="form-check-label fw-bold" for="status">Cho phép hiển thị bán công khai</label>
                    </div>
                </div>
                    
                <hr>
                <div class="d-flex justify-content-between">
                    <a href="${pageContext.request.contextPath}/admin" class="btn btn-outline-secondary px-4">
                        <i class="fa-solid fa-arrow-left"></i> Quay lại danh sách
                    </a>
                    <button type="submit" class="btn btn-success px-5 shadow-sm">
                        <i class="fa-solid fa-floppy-disk"></i> Lưu dữ liệu
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<c:import url="/WEB-INF/inc/footer.jsp" />