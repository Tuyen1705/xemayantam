package controller;

import data.dao.ProductDao;
import data.impl.ProductImpl;
import model.Product;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/product") // Đường dẫn để gọi servlet này
public class ProductServlet extends HttpServlet {
    
    private ProductDao productDao = new ProductImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String keyword = request.getParameter("keyword");
        List<Product> list;

        if ("search".equals(action) && keyword != null && !keyword.isEmpty()) {
           
            list = productDao.searchByName(keyword);
            request.setAttribute("title", "Kết quả tìm kiếm cho: '" + keyword + "'");
        } else {
           
            list = productDao.findAll();
            request.setAttribute("title", "Tất cả xe máy");
        }

        request.setAttribute("listProduct", list);
       
        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }
}