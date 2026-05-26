package com.newadvancedproject.controller;

import com.newadvancedproject.dao.ItemDAO;
import com.newadvancedproject.model.Item;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

import javax.servlet.annotation.WebServlet;

@WebServlet("/ItemServlet")
public class ItemServlet extends HttpServlet {
    private ItemDAO itemDAO = new ItemDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Item item = new Item(
                0,
                request.getParameter("name"),
                request.getParameter("description"),
                Double.parseDouble(request.getParameter("price")),
                Integer.parseInt(request.getParameter("quantity")),
                request.getParameter("imageUrl")
            );
            itemDAO.addItem(item);
        } else if ("update".equals(action)) {
            Item item = new Item(
                Integer.parseInt(request.getParameter("itemId")),
                request.getParameter("name"),
                request.getParameter("description"),
                Double.parseDouble(request.getParameter("price")),
                Integer.parseInt(request.getParameter("quantity")),
                request.getParameter("imageUrl")
            );
            itemDAO.updateItem(item);
        } else if ("delete".equals(action)) {
            int itemId = Integer.parseInt(request.getParameter("itemId"));
            itemDAO.deleteItem(itemId);
        }
        response.sendRedirect("admin/itemManagement.jsp");
    }
}