<%@ page import="java.util.*" %>
<%@ page import="com.newadvancedproject.dao.ItemDAO" %>
<%@ page import="com.newadvancedproject.model.Item" %>
<%
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    if (cart == null || cart.isEmpty()) {
        response.sendRedirect("cart.jsp");
        return;
    }
    ItemDAO itemDAO = new ItemDAO();
    double total = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout - Elexy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container my-5">
    <h2>Checkout</h2>
    <form action="CheckoutServlet" method="post">
        <div class="mb-3">
            <label for="email" class="form-label">Your Email</label>
            <input type="email" class="form-control" name="email" required>
        </div>
        <h4>Order Summary:</h4>
        <ul class="list-group mb-3">
        <%
            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                Item item = itemDAO.getItemById(entry.getKey());
                int qty = entry.getValue();
                double subtotal = item.getPrice() * qty;
                total += subtotal;
        %>
            <li class="list-group-item d-flex justify-content-between align-items-center">
                <%= item.getName() %> x <%= qty %>
                <span>$<%= subtotal %></span>
            </li>
        <%
            }
        %>
        </ul>
        <h5>Total: $<%= total %></h5>
        <button type="submit" class="btn btn-primary">Place Order</button>
    </form>
</div>
</body>
</html>