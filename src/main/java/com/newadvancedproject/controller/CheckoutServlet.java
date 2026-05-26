package com.newadvancedproject.controller;

import com.newadvancedproject.dao.ItemDAO;
import com.newadvancedproject.model.Item;
import com.newadvancedproject.util.EmailSender;
import com.newadvancedproject.util.EmailType;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.*;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        String email = request.getParameter("email");
        // You can get the username from session or user object if you have authentication
        String username = email; // fallback

        ItemDAO itemDAO = new ItemDAO();
        double total = 0.0;
        StringBuilder orderDetails = new StringBuilder();

        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            Item item = itemDAO.getItemById(entry.getKey());
            int qty = entry.getValue();
            double subtotal = item.getPrice() * qty;
            total += subtotal;
            orderDetails.append(item.getName())
                        .append(" x ")
                        .append(qty)
                        .append(" = $")
                        .append(subtotal)
                        .append("<br>");
        }
        orderDetails.append("Total: $").append(total);

        // Send confirmation email using your API-based EmailSender
        Map<String, String> placeholders = new HashMap<>();
        placeholders.put("username", username);
        placeholders.put("orderDetails", orderDetails.toString());
        placeholders.put("total", String.valueOf(total));

        try {
            EmailSender sender = new EmailSender();
            sender.sendEmail(email, EmailType.ORDER_CONFIRMATION, placeholders);
        } catch (Exception e) {
            e.printStackTrace();
        }

        // (Optional) Save the order to your database here

        // Clear cart
        session.removeAttribute("cart");
        response.sendRedirect("thankyou.jsp");
    }
}