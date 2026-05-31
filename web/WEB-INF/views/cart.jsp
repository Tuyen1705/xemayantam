<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
    <head>
        <c:import url="/WEB-INF/inc/header.jsp" /> 
        <title>Giỏ hàng của bạn</title>
    </head>
    <body class="bg-light">
        <c:import url="/WEB-INF/inc/navbar.jsp" />

        <div class="container my-5" style="min-height: 70vh;">
            <h2 class="mb-4 fw-bold"><i class="fa-solid fa-cart-shopping me-2"></i>Giỏ hàng của bạn</h2>

            <c:choose>
                <%-- Kiểm tra danh sách sản phẩm khớp với tên biến "cartItems" từ Servlet --%>
                <c:when test="${not empty cartItems}">
                    <div class="row">
                        <div class="col-lg-8">
                            <div class="card border-0 shadow-sm mb-4">
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle mb-0">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Sản phẩm</th>
                                                <th>Giá</th>
                                                <th style="width: 160px;">Số lượng</th>
                                                <th>Tổng</th>
                                                <th></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="item" items="${cartItems}">
                                                <tr>
                                                    <td>
                                                        <div class="d-flex align-items-center">
                                                            <img src="${item.image}" alt="${item.name}" class="rounded me-3" style="width: 60px; height: 60px; object-fit: cover;">
                                                            <span class="fw-bold">${item.name}</span>
                                                        </div>
                                                    </td>
                                                    <td class="text-danger fw-bold">
                                                        <fmt:formatNumber value="${item.price * 1000000}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                                    </td>
                                                    <td>
                                                        <%-- PHẦN THAY ĐỔI: Thêm nút Tăng (+) và Giảm (-) --%>
                                                        <div class="input-group input-group-sm" style="width: 120px;">
                                                            <a href="updateCart?productId=${item.id}&action=sub" class="btn btn-outline-secondary ${item.quantity <= 1 ? 'disabled' : ''}">-</a>
                                                            <input type="text" class="form-control text-center bg-white" value="${item.quantity}" readonly>
                                                            <a href="updateCart?productId=${item.id}&action=add" class="btn btn-outline-secondary">+</a>
                                                        </div>
                                                    </td>
                                                    <td class="text-danger fw-bold">
                                                        <fmt:formatNumber value="${item.price * 1000000 * item.quantity}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                                    </td>
                                                    <td>
                                                        <a href="removeCartItem?productId=${item.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Bạn có chắc muốn xóa xe này?')">
                                                            <i class="fa-solid fa-trash"></i> Xóa
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-4">
                            <div class="card border-0 shadow-sm p-4 text-dark">
                                <h4 class="fw-bold mb-4">Chi tiết thanh toán</h4>
                                <div class="d-flex justify-content-between mb-3">
                                    <span class="text-muted">Tổng tiền sản phẩm:</span>
                                    <span class="fw-bold">
                                        <fmt:formatNumber value="${cartTotal * 1000000}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                    </span>
                                </div>
                                <div class="d-flex justify-content-between mb-3 text-success">
                                    <span>Phí vận chuyển:</span>
                                    <span>Miễn phí</span>
                                </div>
                                <hr>
                                <div class="d-flex justify-content-between mb-4">
                                    <span class="h5 fw-bold text-uppercase">Thành tiền:</span>
                                    <span class="h5 fw-bold text-danger">
                                        <fmt:formatNumber value="${cartTotal * 1000000}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                    </span>
                                </div>
                                <a href="checkout" class="btn btn-danger btn-lg w-100 fw-bold shadow">
                                    TIẾN HÀNH ĐẶT HÀNG
                                </a>
                            </div>
                        </div>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="text-center py-5 shadow-sm bg-white rounded">
                        <img src="https://cdn-icons-png.flaticon.com/512/2038/2038854.png" width="120" class="mb-4 opacity-50">
                        <h4 class="text-muted text-dark">Giỏ hàng của bạn đang trống!</h4>
                        <p class="text-muted mb-4">Hãy quay lại trang chủ để chọn cho mình chiếc xe ưng ý nhất.</p>
                        <a href="home" class="btn btn-danger px-5 py-2 fw-bold">MUA SẮM NGAY</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <c:import url="/WEB-INF/inc/footer.jsp" />
    </body>
</html>