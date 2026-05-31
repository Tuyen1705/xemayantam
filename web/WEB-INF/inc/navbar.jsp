<%-- navbar.jsp --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container">
        <a class="navbar-brand text-danger fw-bold" href="home">
            <i class="fa-solid fa-motorcycle"></i> Xe Máy An Tâm
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="home">Trang chủ</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Sản phẩm</a></li>
                
                <%-- HIỂN THỊ CÁC CHỨC NĂNG ADMIN TRÊN MENU CHÍNH --%>
                <c:if test="${sessionScope.user.role eq 'admin'}">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle text-warning fw-bold" href="#" data-bs-toggle="dropdown">
                            <i class="fa-solid fa-gears"></i> Quản lý hệ thống
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="admin">Quản lý Sản phẩm</a></li>
                            <li><a class="dropdown-item" href="admin-category">Quản lý Danh mục</a></li>
                            <li><a class="dropdown-item" href="admin-order">Quản lý Đơn hàng</a></li>
                            <li><a class="dropdown-item" href="admin-user">Quản lý Người dùng</a></li>
                        </ul>
                    </li>
                </c:if>
                
                <li class="nav-item"><a class="nav-link" href="https://www.facebook.com/tuyen.175.fml/">Liên hệ</a></li>
            </ul>
            
            <div class="d-flex align-items-center">
                <form action="product" method="get" class="d-flex mx-auto" style="max-width: 350px;">
    <input type="hidden" name="action" value="search">
    <input class="form-control me-2" type="search" name="keyword" 
           placeholder="Tìm xe máy (ví dụ: Vision, SH...)" aria-label="Search">
    <button class="btn btn-outline-danger" type="submit">
        <i class="fas fa-search"></i> Tìm
    </button>
</form>
                <%-- Giỏ hàng --%>
                <a href="cart" class="btn btn-outline-light me-3 position-relative">
                    <i class="fa-solid fa-cart-shopping"></i>
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                        ${sessionScope.cart != null ? sessionScope.cart.size() : 0}
                    </span>
                </a>
                
                <c:choose>
                    <c:when test="${sessionScope.user == null}">
                        <a href="login" class="btn btn-primary me-2">Đăng nhập</a>
                        <a href="register" class="btn btn-warning">Đăng ký</a>
                    </c:when>
                    <c:otherwise>
                        <div class="dropdown">
                            <button class="btn btn-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                <i class="fa-solid fa-user me-1"></i> Hello, ${sessionScope.user.name}
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <c:if test="${sessionScope.user.role eq 'admin'}">
                                    <li><a class="dropdown-item fw-bold text-primary" href="admin">Trang quản trị</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                </c:if>
                                <li><a class="dropdown-item" href="profile">Thông tin cá nhân</a></li>
                                <li><a class="dropdown-item" href="logout">Đăng xuất</a></li>
                            </ul>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>