<%@ page import="java.util.*" %>
<%@ page import="com.newadvancedproject.dao.ItemDAO" %>
<%@ page import="com.newadvancedproject.model.Item" %>
<%
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    if (cart == null) cart = new HashMap<>();
    ItemDAO itemDAO = new ItemDAO();
    double total = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart - Elexy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container my-5">
    <h2>Your Shopping Cart</h2>
    <table class="table table-dark table-striped">
        <thead>
            <tr>
                <th>Product</th>
                <th>Qty</th>
                <th>Price</th>
                <th>Subtotal</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                Item item = itemDAO.getItemById(entry.getKey());
                int qty = entry.getValue();
                double subtotal = item.getPrice() * qty;
                total += subtotal;
        %>
            <tr>
                <td><%= item.getName() %></td>
                <td><%= qty %></td>
                <td>$<%= item.getPrice() %></td>
                <td>$<%= subtotal %></td>
                <td>
                    <a href="CartServlet?removeId=<%= item.getItemId() %>" class="btn btn-danger btn-sm">Remove</a>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <h4>Total: $<%= total %></h4>
    <a href="checkout.jsp" class="btn btn-success">Proceed to Checkout</a>
</div>
</body>
</html>