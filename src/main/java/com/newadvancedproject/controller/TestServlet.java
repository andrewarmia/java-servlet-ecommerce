package com.newadvancedproject.controller; // Assuming this is your actual package now

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/TestServlet")
public class TestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public TestServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Set a message to be displayed on the JSP
        String message = "Hello from your TestServlet! Dynamic content is working!";
        request.setAttribute("greetingMessage", message);

        // Forward the request to testView.jsp
        request.getRequestDispatcher("/testView.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // For this simple test, we can have doPost call doGet,
        // or leave it empty if POST requests to /TestServlet are not expected.
        // doGet(request, response);
    }
}