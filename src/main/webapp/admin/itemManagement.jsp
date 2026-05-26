<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.newadvancedproject.dao.ItemDAO,com.newadvancedproject.model.Item,java.util.List" %>
<%
    ItemDAO itemDAO = new ItemDAO();
    String action = request.getParameter("action");
    Item editItem = null;
    if ("edit".equals(action)) {
        int editId = Integer.parseInt(request.getParameter("itemId"));
        editItem = itemDAO.getItemById(editId);
    }
    List<Item> items = itemDAO.getAllItems();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Item Management - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../assets/css/style.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body>
<div class="container dashboard-section mt-5">
    <h2 class="dashboard-title mb-4"><i class="fas fa-boxes"></i> Item Management</h2>

    <!-- Add/Edit Item Form -->
    <form action="../ItemServlet" method="post" class="mb-4">
        <input type="hidden" name="action" value="<%= (editItem != null) ? "update" : "add" %>">
        <input type="hidden" name="itemId" value="<%= (editItem != null) ? editItem.getItemId() : "" %>">
        <div class="row g-2">
            <div class="col-md-2">
                <input type="text" name="name" class="form-control" placeholder="Name" required value="<%= (editItem != null) ? editItem.getName() : "" %>">
            </div>
            <div class="col-md-3">
                <input type="text" name="description" class="form-control" placeholder="Description" required value="<%= (editItem != null) ? editItem.getDescription() : "" %>">
            </div>
            <div class="col-md-2">
                <input type="number" step="0.01" name="price" class="form-control" placeholder="Price" required value="<%= (editItem != null) ? editItem.getPrice() : "" %>">
            </div>
            <div class="col-md-2">
                <input type="number" name="quantity" class="form-control" placeholder="Quantity" required value="<%= (editItem != null) ? editItem.getQuantity() : "" %>">
            </div>
            <div class="col-md-2">
                <input type="text" name="imageUrl" class="form-control" placeholder="Image URL" value="<%= (editItem != null) ? editItem.getImageUrl() : "" %>">
            </div>
            <div class="col-md-1 d-grid">
                <button type="submit" class="btn btn-primary">
                    <%= (editItem != null) ? "Update" : "Add" %>
                </button>
            </div>
        </div>
    </form>

    <!-- Item Table -->
    <table class="table table-dark table-striped">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Description</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Image</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (Item item : items) {
        %>
            <tr>
                <td><%= item.getItemId() %></td>
                <td><%= item.getName() %></td>
                <td><%= item.getDescription() %></td>
                <td>$<%= item.getPrice() %></td>
                <td><%= item.getQuantity() %></td>
                <td>
                    <img src="<%= item.getImageUrl() %>" alt="img" style="width:60px; border-radius:8px;">
                </td>
                <td>
                    <form action="itemManagement.jsp" method="get" style="display:inline;">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                        <button type="submit" class="btn btn-warning btn-sm">Edit</button>
                    </form>
                    <form action="../ItemServlet" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this item?');">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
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