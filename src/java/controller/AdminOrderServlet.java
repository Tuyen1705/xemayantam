package controller;

import data.dao.OrderDao; // Giả sử bạn đã có OrderDao
import data.impl.OrderImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Order;

@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/admin-order"})
public class AdminOrderServlet extends HttpServlet {
    
    private OrderDao orderDao = new OrderImpl(); // Khởi tạo Dao

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Lấy danh sách thực từ Database
        List<Order> list = orderDao.findAll();
        request.setAttribute("listOrder", list);
        request.getRequestDispatcher("/WEB-INF/views/admin-order.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("updateStatus".equals(action)) {
            int id = Integer.parseInt(request.getParameter("orderId"));
            String newStatus = request.getParameter("status");
            
            orderDao.updateStatus(id, newStatus); // Thực thi cập nhật
            response.sendRedirect("admin-order?msg=updated");
        }
    }
}