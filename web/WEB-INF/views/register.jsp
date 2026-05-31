<%-- 
    Document   : register.jsp
    Created on : Dec 15, 2025, 9:43:06 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
    <head>
        <c:import url="/WEB-INF/inc/header.jsp" /> 
        <title>Đăng ký Tài khoản</title>
        <style>
            body {
                background-image: url('https://demoda.vn/wp-content/uploads/2022/07/hinh-nen-xe-moto24-1.jpg'); /* THAY URL HÌNH ẢNH CỦA BẠN VÀO ĐÂY */
                background-size: cover; /* Đảm bảo hình ảnh phủ kín toàn bộ trang */
                background-position: center; /* Căn giữa hình ảnh */
                background-repeat: no-repeat;
                /* Chiều cao tối thiểu để body phủ hết viewport */
                min-height: 100vh;
                display: flex; /* Dùng flexbox để navbar, footer và container được sắp xếp */
                flex-direction: column;
            }
            .register-container {
                max-width: 500px;
                margin: 50px auto;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.5);
                background-color: rgba(255, 255, 255, 0.9); 
                z-index: 10;
            }
        </style>
    </head>
    <body>
        <c:import url="/WEB-INF/inc/navbar.jsp" />

        <div class="container">
            <div class="register-container">
                <h3 class="text-center mb-4 text-success">Tạo Tài khoản mới</h3>
                
                <%-- HIỂN THỊ THÔNG BÁO LỖI (Ví dụ: Email đã tồn tại) --%>
                <c:if test="${error != null}">
                    <div class="alert alert-danger" role="alert">
                        ${error}
                    </div>
                </c:if>

                <form action="register" method="POST">
                    
                    <%-- 1. HỌ VÀ TÊN (name) --%>
                    <div class="mb-3">
                        <label for="name" class="form-label">Họ và Tên (*)</label>
                        <input type="text" class="form-control" id="name" name="name" required value="${param.name}">
                    </div>
                    
                    <%-- 2. EMAIL --%>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email (*)</label>
                        <input type="email" class="form-control" id="email" name="email" required value="${param.email}">
                    </div>
                    
                    <%-- 3. SỐ ĐIỆN THOẠI (phone) --%>
                    <div class="mb-3">
                        <label for="phone" class="form-label">Số điện thoại (*)</label>
                        <input type="tel" class="form-control" id="phone" name="phone" required value="${param.phone}">
                    </div>
                    
                    <%-- 4. MẬT KHẨU (password) --%>
                    <div class="mb-3">
                        <label for="password" class="form-label">Mật khẩu (*)</label>
                        <input type="password" class="form-control" id="password" name="password" required>
                    </div>
                    
                    <button type="submit" class="btn btn-success w-100 mb-3">Đăng ký</button>
                    
                    <p class="text-center small">
                        <a href="login" class="text-decoration-none">Đã có tài khoản? Đăng nhập</a>
                    </p>
                </form>
            </div>
        </div>

        <c:import url="/WEB-INF/inc/footer.jsp" />
    </body>
</html>