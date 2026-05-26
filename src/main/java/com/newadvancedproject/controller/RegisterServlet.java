package com.newadvancedproject.controller;

import com.newadvancedproject.dao.UserDAO;
import com.newadvancedproject.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");

        User user = new User(0, username, password, email, "user");
        UserDAO userDAO = new UserDAO();
        boolean success = userDAO.addUser(user);

        if (success) {
            response.sendRedirect("login.html");
        } else {
            response.sendRedirect("register.html?error=1");
        }
    }
}