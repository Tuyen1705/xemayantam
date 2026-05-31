<%-- 
    Document   : login.jsp
    Created on : Dec 15, 2025, 10:44:30 PM
    Author     : Admin
--%>

<%-- 
    Document    : login.jsp
    Created on : Dec 15, 2025, 10:44:30 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
    <head>
        <c:import url="/WEB-INF/inc/header.jsp" /> 
        <title>Đăng nhập Tài khoản</title>
        <style>
            /* 1. THIẾT LẬP HÌNH NỀN CHO TOÀN BỘ TRANG */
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

            .login-container {
                /* Thiết lập form giới hạn kích thước và căn giữa */
                max-width: 400px; /* Nhỏ hơn form đăng ký */
                margin: 80px auto;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.5); /* Tăng bóng để nổi bật trên nền */
                
                /* 2. THIẾT LẬP NỀN HƠI TRONG SUỐT CHO FORM */
                background-color: rgba(255, 255, 255, 0.9); /* Màu trắng với độ trong suốt 90% */
                z-index: 10; /* Đảm bảo form ở trên hình nền */
            }
            
            /* Đảm bảo nội dung chính nằm giữa navbar và footer */
            .main-content-wrapper {
                flex-grow: 1; /* Cho phép nội dung chính chiếm không gian còn lại */
            }
        </style>
    </head>
    <body>
        <c:import url="/WEB-INF/inc/navbar.jsp" />

        <div class="main-content-wrapper">
            <div class="container">
                <div class="login-container">
                    <h3 class="text-center mb-4 text-danger">Đăng nhập</h3>
                    
                    <%-- HIỂN THỊ THÔNG BÁO LỖI HOẶC THÀNH CÔNG --%>
                    
                    <%-- Lỗi Đăng nhập (thường do Servlet gửi về) --%>
                    <c:if test="${error != null}">
                        <div class="alert alert-danger" role="alert">
                            ${error}
                        </div>
                    </c:if>
                    
                    <%-- Thông báo thành công (Ví dụ: Đăng ký thành công, cần đăng nhập) --%>
                    <c:if test="${success != null}">
                        <div class="alert alert-success" role="alert">
                            ${success}
                        </div>
                    </c:if>

                    <form action="login" method="POST">
                        
                        <%-- 1. EMAIL HOẶC TÊN ĐĂNG NHẬP --%>
                        <div class="mb-3">
                            <label for="username" class="form-label">Email đăng nhập</label>
                            <input type="text" class="form-control" id="username" name="username" required 
                                   value="${param.email}"> </div>
                        
                        <%-- 2. MẬT KHẨU --%>
                        <div class="mb-3">
                            <label for="password" class="form-label">Mật khẩu</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        
                        <button type="submit" class="btn btn-danger w-100 mb-3">Đăng nhập</button>
                        
                        <p class="text-center small">
                            <a href="#" class="text-decoration-none me-3">Quên mật khẩu?</a>
                            <span class="text-muted">|</span>
                            <a href="register" class="text-decoration-none ms-3">Tạo tài khoản mới</a>
                        </p>
                    </form>
                </div>
            </div>
        </div>

        <c:import url="/WEB-INF/inc/footer.jsp" />
    </body>
</html>
