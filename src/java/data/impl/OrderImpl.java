package data.impl;

import data.dao.OrderDao;
import data.utils.Constant;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.CartItem;
import model.Order;

public class OrderImpl implements OrderDao {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(Constant.URL_DB, Constant.USER, Constant.PASS);
    }

    @Override
    public List<Order> findAll() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, u.name AS user_name FROM orders o "
                   + "JOIN users u ON o.user_id = u.id ORDER BY o.order_date DESC";
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql); 
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setUserName(rs.getString("user_name"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setTotalPrice(rs.getDouble("total_price"));
                o.setStatus(rs.getString("status"));
                o.setAddress(rs.getString("address"));
                o.setPhone(rs.getString("phone"));
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public void updateStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Order findById(int id) {
        return null;
    }

    @Override
    public void insertOrder(Order order, List<CartItem> items) {
        String sqlOrder = "INSERT INTO orders (user_id, total_price, status, address, phone) VALUES (?, ?, ?, ?, ?)";
        String sqlDetail = "INSERT INTO order_details (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        
        Connection conn = null;
        try {
            conn = getConnection();
            conn.setAutoCommit(false); // Bắt đầu Transaction

            // 1. Lưu vào bảng orders
            try (PreparedStatement psOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS)) {
                psOrder.setInt(1, order.getUserId());
                psOrder.setDouble(2, order.getTotalPrice());
                psOrder.setString(3, "Pending");
                psOrder.setString(4, order.getAddress());
                psOrder.setString(5, order.getPhone());
                psOrder.executeUpdate();

                // Lấy ID hóa đơn vừa tự động sinh ra
                ResultSet rs = psOrder.getGeneratedKeys();
                int orderId = 0;
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }

                // 2. Lưu vào bảng order_details
                try (PreparedStatement psDetail = conn.prepareStatement(sqlDetail)) {
                    for (CartItem item : items) {
                        psDetail.setInt(1, orderId);
                        psDetail.setInt(2, item.getProduct().getId());
                        psDetail.setInt(3, item.getQuantity());
                        psDetail.setDouble(4, item.getProduct().getPrice());
                        psDetail.addBatch();
                    }
                    psDetail.executeBatch();
                }
                
                conn.commit(); // Xác nhận lưu mọi thứ vào DB
                System.out.println("==> Đặt hàng thành công! Đã lưu ID: " + orderId);
            }
        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback(); // Hủy bỏ nếu có lỗi
                    System.err.println("==> Đã Rollback dữ liệu do lỗi SQL.");
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
        } finally {
            // Đóng kết nối để tránh rò rỉ bộ nhớ
            try {
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}