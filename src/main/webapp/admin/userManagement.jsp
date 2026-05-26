<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.newadvancedproject.dao.UserDAO,com.newadvancedproject.model.User,java.util.List" %>
<%
    UserDAO userDAO = new UserDAO();
    List<User> users = userDAO.getAllUsers();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Management - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../assets/css/style.css" rel="stylesheet">
</head>
<body>
<div class="container dashboard-section mt-5">
    <h2 class="dashboard-title mb-4"><i class="fas fa-users"></i> User Management</h2>
    <table class="table table-dark table-striped">
        <thead>
            <tr>
                <th>User ID</th>
                <th>Username</th>
                <th>Email</th>
                <th>Role</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (User user : users) {
        %>
            <tr>
                <td><%= user.getUserId() %></td>
                <td><%= user.getName() %></td>
                <td><%= user.getEmail() %></td>
                <td><%= user.getRole() %></td>
                <td>
                    <form action="../UserServlet" method="post" style="display:inline;" onsubmit="return confirm('Delete this user?');">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="userId" value="<%= user.getUserId() %>">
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