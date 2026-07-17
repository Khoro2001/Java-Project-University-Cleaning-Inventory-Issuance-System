/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.UserDAO;
import model.User;
import util.Validation;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.*;
import javax.servlet.ServletException;

/**
 *
 * @author tanya
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/RegisterServlet"})
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String role = request.getParameter("role");

            try {
                UserDAO dao = new UserDAO();
                if (dao.existsByUsernameOrEmail(username, email)) {
                    request.setAttribute("error", "Username or Email already exists");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                    return;
                }

                String hashedPassword = Validation.hashPassword(password);
                
                User user = new User();
                user.setUsername(username);
                user.setEmail(email);
                user.setPassword(password);
                user.setRole(role);
                
                if (dao.register(user)) {
                    response.sendRedirect("index.jsp?success=registered");
                } else {
                    request.setAttribute("error", "Registration failed");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                }
            } catch (Exception e) {
                throw new ServletException(e);
            }
    }
}

