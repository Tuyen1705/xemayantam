package controller;

import data.dao.OrderDao;
import data.impl.OrderImpl;
import java.io.IOException;
import java.util.ArrayList; // Thêm import này
import java.util.List;
import java.util.Map; // Thêm import này
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Order;
import model.User;
import model.CartItem;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    private OrderDao orderDao = new OrderImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        if (request.getSession().getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // --- PHẦN SỬA LỖI ÉP KIỂU (CASTING) ---
        Object cartObj = session.getAttribute("cart");
        List<CartItem> cart = null;

        if (cartObj != null) {
            if (cartObj instanceof List) {
                // Nếu giỏ hàng đã là List
                cart = (List<CartItem>) cartObj;
            } else if (cartObj instanceof Map) {
                // Nếu giỏ hàng là Map (Lỗi 500 rơi vào đây)
                // Chúng ta chuyển đổi các giá trị (values) của Map thành một List
                Map<?, CartItem> cartMap = (Map<?, CartItem>) cartObj;
                cart = new ArrayList<>(cartMap.values());
            }
        }
        // --------------------------------------

        // 1. Kiểm tra đăng nhập
        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        // 2. Kiểm tra giỏ hàng có trống không
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("home?error=empty-cart");
            return;
        }

        try {
            // 3. Lấy thông tin giao hàng từ form
            String address = request.getParameter("address");
            String phone = request.getParameter("phone");
            String totalRaw = request.getParameter("total");
            double total = (totalRaw != null && !totalRaw.isEmpty()) ? Double.parseDouble(totalRaw) : 0;

            // 4. Khởi tạo đối tượng Order
            Order order = new Order();
            order.setUserId(user.getId());
            order.setAddress(address);
            order.setPhone(phone);
            order.setTotalPrice(total);
            order.setStatus("Pending");

            // 5. Lưu vào Database
            orderDao.insertOrder(order, cart);

            // 6. Xóa giỏ hàng sau khi đặt thành công
            session.removeAttribute("cart");
            
            // 7. Chuyển hướng
            response.sendRedirect("checkout?status=success");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home?msg=order-failed");
        }
    }
}