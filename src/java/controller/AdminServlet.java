package controller;

import data.dao.ProductDao;
import data.impl.ProductImpl;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.Product;

@WebServlet(name = "AdminServlet", urlPatterns = {"/admin"})
public class AdminServlet extends HttpServlet {

    private ProductDao dao = new ProductImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        // Nếu không có action, mặc định hiển thị danh sách sản phẩm
        if (action == null || action.isEmpty()) {
            List<Product> list = dao.findAllProduct();
            request.setAttribute("listProduct", list);
            request.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(request, response);
            return;
        }

        switch (action) {
            case "delete":
                int idDelete = Integer.parseInt(request.getParameter("id"));
                dao.delete(idDelete);
                response.sendRedirect("admin?msg=deleted");
                break;

            case "edit":
                int idEdit = Integer.parseInt(request.getParameter("id"));
                Product p = dao.findById(idEdit);
                request.setAttribute("product", p);
                // Chuyển đến trang chỉnh sửa sản phẩm
                request.getRequestDispatcher("/WEB-INF/views/admin-edit.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("admin");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                Product p = new Product();
                p.setName(request.getParameter("name"));
                p.setPrice(Double.parseDouble(request.getParameter("price")));
                p.setImage(request.getParameter("image"));
                p.setId_category(Integer.parseInt(request.getParameter("id_category")));
                p.setQuantity(1);
                p.setStatus(true);
                p.setDescription(request.getParameter("description"));

                dao.insert(p);
                response.sendRedirect("admin?msg=added");
            } 
            else if ("update".equals(action)) {
                Product p = new Product();
                p.setId(Integer.parseInt(request.getParameter("id")));
                p.setName(request.getParameter("name"));
                p.setPrice(Double.parseDouble(request.getParameter("price")));
                p.setImage(request.getParameter("image"));
                p.setId_category(Integer.parseInt(request.getParameter("id_category")));
                p.setQuantity(Integer.parseInt(request.getParameter("quantity")));
                p.setStatus(true);
                p.setDescription(request.getParameter("description"));

                dao.update(p);
                response.sendRedirect("admin?msg=updated");
            }
        } catch (Exception e) {
            // Chuyển hướng về trang admin kèm thông báo lỗi nếu có ngoại lệ xảy ra
            response.sendRedirect("admin?error=action-failed");
        }
    }
}