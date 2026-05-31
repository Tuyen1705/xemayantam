package controller;

import data.dao.Database;
import data.impl.ProductImpl;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.HashMap;
import java.util.Map;
import model.Product;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
      
        ProductImpl productDao = new ProductImpl();
        
        // 2. Xử lý logic Thêm vào giỏ hàng (Check id_product)
        String id_prod_raw = request.getParameter("id_product");
        if (id_prod_raw != null && !id_prod_raw.isEmpty()) {
            try {
                int id_product = Integer.parseInt(id_prod_raw);
                HttpSession session = request.getSession();
                Map<Integer, Integer> cartMap = (Map<Integer, Integer>) session.getAttribute("cart");
                if (cartMap == null) cartMap = new HashMap<>();

                cartMap.put(id_product, cartMap.getOrDefault(id_product, 0) + 1);
                session.setAttribute("cart", cartMap);

                // Sau khi thêm, Redirect để xóa tham số id_product khỏi URL (tránh F5 bị thêm trùng)
                response.sendRedirect("home");
                return; 
            } catch (NumberFormatException e) {
                // log lỗi nếu cần
            }
        }

        // 3. Xử lý Lọc sản phẩm (Check id_category)
        String id_cat_raw = request.getParameter("id_category");
        List<Product> listProduct;
        int id_category_selected = 0; // Dùng int 0 để dễ so sánh ở JSP

        if (id_cat_raw != null && !id_cat_raw.isEmpty()) {
            try {
                id_category_selected = Integer.parseInt(id_cat_raw);
                listProduct = productDao.findProductByCategory(id_category_selected);
            } catch (NumberFormatException e) {
                listProduct = productDao.findAllProduct();
            }
        } else {
            listProduct = productDao.findAllProduct();
        }

        
        request.setAttribute("listProduct", listProduct);
        request.setAttribute("listCategory", Database.getCategoryDao().findAllCategory());
        request.setAttribute("id_category", id_category_selected);
        
        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}