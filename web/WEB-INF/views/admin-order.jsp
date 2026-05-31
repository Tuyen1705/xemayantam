<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Quản lý đơn hàng - Admin</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
        <c:import url="/WEB-INF/inc/header.jsp" />
        <style>
            .status-pending { background-color: #ffc107; color: #000; }
            .status-done { background-color: #198754; color: #fff; }
            .table-container { background: #fff; padding: 20px; border-radius: 8px; shadow: 0 0 10px rgba(0,0,0,0.1); }
        </style>
    </head>
    <body class="bg-light">
        <c:import url="/WEB-INF/inc/navbar.jsp" />

        <div class="container my-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fw-bold text-dark"><i class="fa-solid fa-file-invoice-dollar me-2 text-primary"></i> QUẢN LÝ ĐƠN HÀNG</h2>
                <a href="admin" class="btn btn-secondary"><i class="fa-solid fa-arrow-left"></i> Quay lại kho hàng</a>
            </div>

            <div class="table-container shadow-sm">
                <table class="table table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Khách hàng</th>
                            <th>Ngày đặt</th>
                            <th>Tổng tiền</th>
                            <th>Địa chỉ & SĐT</th>
                            <th>Trạng thái</th>
                            <th class="text-center">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${listOrder}" var="o">
                            <tr>
                                <td class="fw-bold">#${o.id}</td>
                                <td>
                                    <div class="fw-bold">${o.userName}</div>
                                    <small class="text-muted">ID User: ${o.userId}</small>
                                </td>
                                <td>
                                    <fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                </td>
                                <td class="text-danger fw-bold">
                                    <fmt:formatNumber value="${o.totalPrice}" type="number"/> Triệu
                                </td>
                                <td>
                                    <small>
                                        <i class="fa-solid fa-location-dot me-1"></i> ${o.address}<br>
                                        <i class="fa-solid fa-phone me-1"></i> ${o.phone}
                                    </small>
                                </td>
                                <td>
                                    <span class="badge ${o.status eq 'Done' ? 'status-done' : 'status-pending'} p-2">
                                        <i class="fa-solid ${o.status eq 'Done' ? 'fa-check-circle' : 'fa-clock'} me-1"></i>
                                        ${o.status eq 'Done' ? 'Đã hoàn thành' : 'Đang xử lý'}
                                    </span>
                                </td>
                                <td class="text-center">
                                    <form action="admin-order" method="post" class="d-flex align-items-center justify-content-center">
                                        <input type="hidden" name="action" value="updateStatus">
                                        <input type="hidden" name="orderId" value="${o.id}">
                                        
                                        <select name="status" class="form-select form-select-sm me-2" style="width: 130px;">
                                            <option value="Pending" ${o.status eq 'Pending' ? 'selected' : ''}>Chờ xử lý</option>
                                            <option value="Done" ${o.status eq 'Done' ? 'selected' : ''}>Hoàn thành</option>
                                        </select>
                                        
                                        <button type="submit" class="btn btn-sm btn-primary">
                                            <i class="fa-solid fa-floppy-disk"></i>
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        
                        <c:if test="${empty listOrder}">
                            <tr>
                                <td colspan="7" class="text-center py-4 text-muted">Hiện chưa có đơn hàng nào được đặt.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <c:import url="/WEB-INF/inc/footer.jsp" />
    </body>
</html>