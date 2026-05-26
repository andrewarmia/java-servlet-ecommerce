package com.newadvancedproject.controller;

import com.newadvancedproject.dao.AdminDAO;
import com.newadvancedproject.model.Admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private AdminDAO adminDAO;

    public AdminLoginServlet() {
        super();
    }

    @Override
    public void init() throws ServletException {
        adminDAO = new AdminDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("adminUser") != null) {
            response.sendRedirect(request.getContextPath() + "/admin/adminDashboard.jsp");
        } else {
            request.getRequestDispatcher("/admin/adminLogin.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String errorMessage = null;

        if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {
            errorMessage = "Username and password are required.";
        } else {
            System.out.println("AdminLoginServlet - Attempting login for username: " + username);

            try {
                Admin admin = adminDAO.validateAdmin(username, password);

                if (admin != null) {
                    HttpSession session = request.getSession();
                    session.setAttribute("currentAdmin", admin);
                    System.out.println("Admin login successful for: " + username + ". Redirecting to dashboard.");
                    response.sendRedirect(request.getContextPath() + "/admin/adminDashboard.jsp");
                    return;
                } else {
                    errorMessage = "Invalid username or password.";
                    System.out.println("Admin login failed for: " + username);
                }
            } catch (Exception e) {
                e.printStackTrace();
                errorMessage = "An error occurred during login. Please try again later.";
                System.out.println("Error during admin login for: " + username + " - " + e.getMessage());
            }
        }

        if (errorMessage != null) {
            request.setAttribute("errorMessage", errorMessage);
        }

        request.getRequestDispatcher("/admin/adminLogin.jsp").forward(request, response);
    }
}
