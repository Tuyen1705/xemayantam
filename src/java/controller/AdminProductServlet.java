package controller; // Dòng này phải ở trên cùng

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

@WebServlet("/admin-product") 
public class AdminProductServlet extends HttpServlet {

    private ProductDao productDao = new ProductImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add":
               
                request.getRequestDispatcher("/WEB-INF/views/admin-product.jsp").forward(request, response);
                break;

            case "edit":
                
                int idEdit = Integer.parseInt(request.getParameter("id"));
                Product p = productDao.findById(idEdit);
                request.setAttribute("product", p);
                request.getRequestDispatcher("/WEB-INF/views/admin-product.jsp").forward(request, response);
                break;

            case "delete":
                
                int idDelete = Integer.parseInt(request.getParameter("id"));
                productDao.delete(idDelete);
                response.sendRedirect("admin-product?status=deleted");
                break;

            case "list":
            default:
              
                List<Product> list = productDao.findAll();
                request.setAttribute("products", list);
                request.getRequestDispatcher("/WEB-INF/views/admin-product.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

    try {
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String image = request.getParameter("image");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        int id_category = Integer.parseInt(request.getParameter("id_category"));
       
        boolean status = request.getParameter("status") != null;

        Product p = new Product();
        p.setName(name);
        p.setImage(image);
        p.setPrice(price);
        p.setQuantity(quantity);
        p.setId_category(id_category);
        p.setStatus(status);

        if (idStr == null || idStr.isEmpty()) {
            productDao.insert(p);
        } else {
            p.setId(Integer.parseInt(idStr));
            productDao.update(p);
        }
        
        response.sendRedirect("admin-product?status=added");
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("admin-product?status=error");
    }}}