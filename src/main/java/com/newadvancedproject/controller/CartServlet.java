package com.newadvancedproject.controller;

import com.newadvancedproject.dao.ItemDAO;
import com.newadvancedproject.model.Item;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.*;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) cart = new HashMap<>();

        String itemIdStr = request.getParameter("itemId");
        if (itemIdStr != null) {
            int itemId = Integer.parseInt(itemIdStr);
            cart.put(itemId, cart.getOrDefault(itemId, 0) + 1);
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // For removing items (optional)
        HttpSession session = request.getSession();
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) cart = new HashMap<>();

        String removeId = request.getParameter("removeId");
        if (removeId != null) {
            int itemId = Integer.parseInt(removeId);
            cart.remove(itemId);
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}