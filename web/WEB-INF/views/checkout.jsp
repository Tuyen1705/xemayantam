<%-- 
    Document   : checkout.jsp
    Created on : Dec 18, 2025, 11:32:08 AM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:import url="/WEB-INF/inc/header.jsp" />

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm p-4">
                <h3 class="text-center mb-4 text-danger fw-bold">XÁC NHẬN ĐẶT XE</h3>
                
                <form action="checkout" method="post">
                    <div class="mb-3">
                        <label>Họ và tên: </label>
                        <%-- Đổi name thành "fullname" để tránh trùng với địa chỉ --%>
                        <input type="text" name="fullname" class="form-control" required>
                    </div>                
                    <div class="mb-3">
                        <label>Địa chỉ nhận xe:</label>
                        <input type="text" name="address" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label>Số điện thoại:</label>
                        <input type="text" name="phone" class="form-control" required>
                    </div>
                    <input type="hidden" name="total" value="${totalCartPrice}">
                    
                    <button type="submit" class="btn btn-success w-100">XÁC NHẬN ĐẶT HÀNG</button>
                </form>
            </div>
        </div>
    </div>
</div>

<c:import url="/WEB-INF/inc/footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
    // 1. Kiểm tra xem trên URL có tham số status=success hay không
    const urlParams = new URLSearchParams(window.location.search);
    
    if (urlParams.get('status') === 'success') {
        Swal.fire({
            title: 'Đặt xe thành công!',
            text: 'Cảm ơn bạn, chúng tôi sẽ sớm liên hệ xác nhận đơn hàng.',
            icon: 'success',
            confirmButtonText: 'Đóng',
            confirmButtonColor: '#28a745'
        }).then((result) => {
            // Sau khi bấm đóng, có thể chuyển hướng về trang chủ
            if (result.isConfirmed) {
                window.location.href = 'home'; 
            }
        });
    }
</script>