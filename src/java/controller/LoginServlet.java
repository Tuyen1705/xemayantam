package controller;

import data.dao.UserDao;
import data.impl.UserImpl;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User; 

/**
 *
 * @author Admin
 */

@WebServlet(urlPatterns = {"/login"}) 
public class LoginServlet extends HttpServlet {
    

    private static final String LOGIN_PAGE = "/WEB-INF/views/login.jsp"; 

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.getRequestDispatcher(LOGIN_PAGE).forward(request, response);
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        
        String username = request.getParameter("username");
        String password = data.utils.API.getMd5(request.getParameter("password"));
        
        UserDao userDao = new UserImpl(); 
        
       
        User user = userDao.findUser(username, password); 

        if (user != null) {
         
            request.getSession().setAttribute("user", user);
            response.sendRedirect("home"); 
        } else {
            request.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không chính xác.");
            request.setAttribute("username", username); 
        
            request.getRequestDispatcher(LOGIN_PAGE).forward(request, response); 
        }
        
    }

    
    @Override
    public String getServletInfo() {
        return "Login Servlet";
    }
    
}