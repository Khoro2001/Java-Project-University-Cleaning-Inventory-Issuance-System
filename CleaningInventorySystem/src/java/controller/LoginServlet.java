/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.UserDAO;
import model.User;
import util.Validation;
import javax.servlet.http.*;
import java.io.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.ServletException;

/**
 *
 * @author tanya
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
            String username = request.getParameter("username");
            String password = request.getParameter("password");

        try {
            
            UserDAO dao = new UserDAO();
            User user = dao.login(username, password);
            
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setMaxInactiveInterval(30*60);
                response.sendRedirect("dashboard.jsp");
            } else {
                
                request.setAttribute("error", "Invalid credentials");
                request.getRequestDispatcher("index.jsp").forward(request, response);
                
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
        
    }
}