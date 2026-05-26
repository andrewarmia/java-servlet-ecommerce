<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.newadvancedproject.dao.OrderDAO,com.newadvancedproject.model.Order,java.util.List" %>
<%
    OrderDAO orderDAO = new OrderDAO();
    List<Order> orders = orderDAO.getAllOrders();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Management - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../assets/css/style.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body>
<div class="container dashboard-section mt-5">
    <h2 class="dashboard-title mb-4"><i class="fas fa-clipboard-list"></i> Order Management</h2>
    <table class="table table-dark table-striped">
        <thead>
            <tr>
                <th>Order ID</th>
                <th>User ID</th>
                <th>Date</th>
                <th>Total</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (Order order : orders) {
        %>
            <tr>
                <td><%= order.getOrderId() %></td>
                <td><%= order.getUserId() %></td>
                <td><%= order.getOrderDate() %></td>
                <td>$<%= order.getTotalAmount() %></td>
                <td>
                    <form action="../OrderServlet" method="post" style="display:inline;" onsubmit="return confirm('Delete this order?');">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                        <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                    </form>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <a href="adminDashboard.jsp" class="btn btn-secondary mt-3"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
</div>
</body>
</html>