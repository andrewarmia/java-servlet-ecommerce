<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${empty sessionScope.currentAdmin}">
    <c:redirect url="${pageContext.request.contextPath}/login.jsp" />
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - newadvancedproject</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../assets/css/style.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        .admin-navbar {
            background: rgba(10, 10, 30, 0.95) !important;
            box-shadow: 0 2px 16px #00eaff44;
        }
        .admin-navbar .navbar-brand {
            color: #00eaff !important;
            font-weight: bold;
            font-size: 2rem;
            letter-spacing: 2px;
        }
        .admin-navbar .nav-link {
            color: #e0e0e0 !important;
            font-weight: 500;
        }
        .admin-navbar .nav-link.active, .admin-navbar .nav-link:hover {
            color: #00eaff !important;
        }
        .dashboard-section {
            background: rgba(30, 40, 60, 0.92);
            border-radius: 18px;
            box-shadow: 0 4px 24px #00eaff22;
            padding: 2rem;
            margin-top: 3rem;
        }
        .dashboard-title {
            color: #00eaff;
            text-shadow: 0 0 8px #00eaff99;
            font-weight: bold;
        }
        .dashboard-btn {
            background: #00eaff;
            color: #181a1b;
            font-weight: bold;
            border-radius: 30px;
            padding: 1rem 2rem;
            margin: 1rem;
            box-shadow: 0 0 16px #00eaff99;
            transition: background 0.2s;
        }
        .dashboard-btn:hover {
            background: #00bcd4;
            color: #fff;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg admin-navbar">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">newadvancedproject Admin</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="adminDashboard.jsp">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="itemManagement.jsp">Item Management</a></li>
                <li class="nav-item"><a class="nav-link" href="orderManagement.jsp">Order Management</a></li>
                <li class="nav-item"><a class="nav-link" href="../AdminLogoutServlet">Logout (<c:out value="${sessionScope.currentAdmin.name}" />)</a></li>
            </ul>
        </div>
    </div>
</nav>
<div class="container dashboard-section">
    <h2 class="dashboard-title mb-4">Welcome, <c:out value="${sessionScope.currentAdmin.name}" />!</h2>
    <div class="row text-center">
        <div class="col-md-4">
            <a href="itemManagement.jsp" class="dashboard-btn btn btn-lg w-100 mb-3">
                <i class="fas fa-boxes"></i> Item Management
            </a>
        </div>
        <div class="col-md-4">
            <a href="orderManagement.jsp" class="dashboard-btn btn btn-lg w-100 mb-3">
                <i class="fas fa-clipboard-list"></i> Order Management
            </a>
        </div>
        <div class="col-md-4">
            <a href="userManagement.jsp" class="dashboard-btn btn btn-lg w-100 mb-3">
                <i class="fas fa-users"></i> User Management
            </a>
        </div>
    </div>
    <div class="mt-4 text-center">
        <p>Use the buttons above to manage products, orders, and users.</p>
    </div>
</div>
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>