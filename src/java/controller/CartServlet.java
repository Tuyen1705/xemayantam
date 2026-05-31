package controller;

import data.dao.Database;
import model.Product;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

@WebServlet(name = "CartServlet", urlPatterns = {"/cart", "/addToCart", "/removeCartItem", "/updateCart"})
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession();
        Map<Integer, Integer> cartMap = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cartMap == null) cartMap = new HashMap<>();

       
        if (path.equals("/addToCart")) {
            String idRaw = request.getParameter("productId");
            if (idRaw != null) {
                int productId = Integer.parseInt(idRaw);
                cartMap.put(productId, cartMap.getOrDefault(productId, 0) + 1);
                session.setAttribute("cart", cartMap);
            }
            response.sendRedirect("home"); 
            return;
        }

       
        if (path.equals("/removeCartItem")) {
            String idRaw = request.getParameter("productId");
            if (idRaw != null) {
                int productId = Integer.parseInt(idRaw);
                cartMap.remove(productId);
                session.setAttribute("cart", cartMap);
            }
            response.sendRedirect("cart"); 
            return;
        }

       
        if (path.equals("/updateCart")) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            String action = request.getParameter("action"); // 
            
            if ("add".equals(action)) {
                cartMap.put(productId, cartMap.get(productId) + 1);
            } else if ("sub".equals(action)) {
                int newQty = cartMap.get(productId) - 1;
                if (newQty <= 0) cartMap.remove(productId);
                else cartMap.put(productId, newQty);
            }
            session.setAttribute("cart", cartMap);
            response.sendRedirect("cart");
            return;
        }


        showCart(request, response, cartMap);
    }

    private void showCart(HttpServletRequest request, HttpServletResponse response, Map<Integer, Integer> cartMap)
            throws ServletException, IOException {
        List<Product> cartItemsList = new ArrayList<>();
        double cartTotal = 0;

        for (Map.Entry<Integer, Integer> entry : cartMap.entrySet()) {
            Product product = Database.getProductDao().findProduct(entry.getKey());
            if (product != null) {
                product.setQuantity(entry.getValue()); 
                cartItemsList.add(product);
                cartTotal += product.getPrice() * entry.getValue();
            }
        }

        request.setAttribute("cartItems", cartItemsList);
        request.setAttribute("cartTotal", cartTotal);
        request.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}