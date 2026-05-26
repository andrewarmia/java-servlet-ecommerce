package com.newadvancedproject.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.newadvancedproject.dao.UserDAO;
import com.newadvancedproject.model.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    public void init() {
        try {
            userDAO = new UserDAO();
            System.out.println("[DEBUG] LoginServlet initialized successfully");
        } catch (Exception e) {
            System.err.println("[DEBUG] Error initializing LoginServlet: " + e.getMessage());
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        System.out.println("[DEBUG] doPost called in LoginServlet");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        System.out.println("[DEBUG] Received email: " + email);
        System.out.println("[DEBUG] Received password: " + (password != null ? password.replaceAll(".", "*") : null));
        
        try {
            if (userDAO == null) {
                System.out.println("[DEBUG] UserDAO is null, reinitializing...");
                userDAO = new UserDAO();
            }
            System.out.println("[DEBUG] Calling userDAO.validateUser");
            User user = userDAO.validateUser(email, password);
            System.out.println("[DEBUG] userDAO.validateUser returned: " + (user != null ? "User found: " + user.getEmail() : "null (invalid credentials)"));
            
            if (user != null) {
                System.out.println("[DEBUG] Login successful for user: " + user.getName());
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getUserId());
                session.setAttribute("userName", user.getName());
                session.setAttribute("userRole", user.getRole());
                
                // Redirect based on role
                if ("admin".equals(user.getRole())) {
                    session.setAttribute("currentAdmin", user);
                }
                System.out.println("[DEBUG] Redirecting to home page after login");
                response.sendRedirect("index.jsp");
            } else {
                System.out.println("[DEBUG] Login failed - Invalid credentials");
                request.setAttribute("error", "Invalid email or password");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.err.println("[DEBUG] Error during login: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during login");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Handle logout
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
            System.out.println("[DEBUG] User logged out successfully");
        }
        response.sendRedirect("login.jsp");
    }
} 