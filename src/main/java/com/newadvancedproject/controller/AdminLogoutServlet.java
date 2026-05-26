package com.newadvancedproject.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLogoutServlet")
public class AdminLogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false); // Get existing session, don't create new
        if (session != null) {
            System.out.println("AdminLogoutServlet: Invalidating session for admin logout."); // Debug
            session.removeAttribute("currentAdmin"); // Remove the specific attribute
            session.invalidate(); // Invalidate the entire session
        } else { 
            System.out.println("AdminLogoutServlet: No session found to invalidate."); // Debug
        }
        // Redirect to login page
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}