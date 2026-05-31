<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Trang chủ - Cửa hàng xe máy</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
        <c:import url="/WEB-INF/inc/header.jsp" />
        <style>
            .hero-section { 
                background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1558981403-c5f9899a28bc?auto=format&fit=crop&w=1350&q=80'); 
                background-size: cover; background-position: center; color: white; padding: 100px 0; 
            }
            .product-card { transition: all 0.3s; border: none; border-radius: 12px; overflow: hidden; position: relative; }
            .product-card:hover { transform: translateY(-10px); box-shadow: 0 10px 20px rgba(0,0,0,0.15) !important; }
            .admin-btn { position: fixed; bottom: 20px; right: 20px; z-index: 1000; }
            /* Style cho badge Admin trên card */
            .admin-controls { position: absolute; top: 10px; right: 10px; display: flex; gap: 5px; z-index: 10; }
        </style>
    </head>
    <body>
        
        <%-- Navbar giữ nguyên --%>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
            <div class="container">
                <a class="navbar-brand fw-bold" href="home">XE MÁY AN TÂM</a>
                <div class="collapse navbar-collapse">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link active" href="home">Trang chủ</a></li>
                    </ul>
                    <div class="d-flex align-items-center">
                        <c:if test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
                            <a href="admin" class="btn btn-sm btn-warning me-2">Quản trị</a>
                        </c:if>
                        <c:choose>
                            <c:when test="${empty sessionScope.user}">
                                <a href="login" class="btn btn-sm btn-outline-light">Đăng nhập</a>
                            </c:when>
                            <c:otherwise>
                                <span class="text-light me-3 small">Chào, <strong>${sessionScope.user.name}</strong></span>
                                <a href="logout" class="btn btn-sm btn-danger">Đăng xuất</a>
                            </c:otherwise>
                        </c:choose>
                        <a href="cart" class="btn btn-sm btn-outline-info ms-2"><i class="fa-solid fa-cart-shopping"></i> Giỏ hàng</a>
                    </div>
                </div>
            </div>
        </nav>

        <section class="hero-section text-center">
            <div class="container">
                <h1 class="display-4 fw-bold">Thế giới xe máy chính hãng</h1>
                <p class="lead mb-4">Tìm kiếm chiếc xe mơ ước của bạn ngay hôm nay</p>
                <div class="row justify-content-center">
                    <div class="col-md-6">
                        <form action="product" method="get" class="input-group mb-3 shadow-lg rounded-pill">
                            <input type="hidden" name="action" value="search">
                            <input type="text" name="keyword" class="form-control" style="border-radius: 25px 0 0 25px; padding-left: 20px;" placeholder="Nhập tên xe...">
                            <button class="btn btn-danger px-4" style="border-radius: 0 25px 25px 0;" type="submit">Tìm kiếm</button>
                        </form>
                    </div>
                </div>
            </div>
        </section>

        <div class="container my-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="fw-bold">Danh sách xe máy</h3>
                
                <%-- NÚT THÊM MỚI (CHỈ ADMIN THẤY) --%>
                <c:if test="${sessionScope.user.role eq 'admin'}">
                    <a href="admin-product?action=add" class="btn btn-success shadow-sm">
                        <i class="fa-solid fa-plus"></i> Thêm xe mới
                    </a>
                </c:if>
            </div>

            <div class="row g-4">
                <c:forEach items="${listProduct}" var="p">
                    <div class="col-md-3 col-sm-6">
                        <div class="card h-100 product-card shadow-sm border-0">
                            
                            <%-- NÚT SỬA/XÓA ĐÈ LÊN ẢNH (CHỈ ADMIN THẤY) --%>
                            <c:if test="${sessionScope.user.role eq 'admin'}">
                                <div class="admin-controls">
                                    <a href="admin-product?action=edit&id=${p.id}" class="btn btn-sm btn-light shadow-sm text-primary" title="Sửa">
                                        <i class="fa-solid fa-pen-to-square"></i>
                                    </a>
                                    <a href="admin-product?action=delete&id=${p.id}" 
                                       class="btn btn-sm btn-light shadow-sm text-danger" 
                                       title="Xóa"
                                       onclick="return confirm('Bạn có chắc chắn muốn xóa xe ${p.name}?')">
                                        <i class="fa-solid fa-trash"></i>
                                    </a>
                                </div>
                            </c:if>

                            <img src="${p.image}" class="card-img-top p-3" alt="${p.name}" style="height: 200px; object-fit: contain;">
                            <div class="card-body text-center">
                                <h5 class="card-title fw-bold text-dark text-truncate">${p.name}</h5>
                                <p class="text-danger fs-5 fw-bold">
                                    <fmt:formatNumber value="${p.price}" type="number"/> Triệu
                                </p>
                                
                                
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
        
        <c:import url="/WEB-INF/inc/footer.jsp" />
    </body>
</html>