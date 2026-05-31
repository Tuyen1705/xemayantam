/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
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

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    private static final String REGISTER_PAGE = "/WEB-INF/views/register.jsp";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 1. Lấy tham số từ form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String hashedPassword = data.utils.API.getMd5(password);
        
        
        String role = "user"; 
        
        String usernameForCheck = email; 

  
        User newUser = new User(name, email, phone, hashedPassword, role);

        UserDao userDao = new UserImpl();

 
        if (userDao.isUsernameExist(usernameForCheck)) {
            request.setAttribute("error", "Email này đã được sử dụng.");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("phone", phone);
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }
        
        if (userDao.insertUser(newUser)) {
            request.getSession().setAttribute("message", "Đăng ký thành công! Vui lòng đăng nhập.");
            response.sendRedirect("login");
        } else {
            
            request.setAttribute("error", "Đăng ký thất bại. (Thử lại với Email hoặc SĐT khác)"); 
            request.getRequestDispatcher(REGISTER_PAGE).forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Register Servlet for new users";
    }
}