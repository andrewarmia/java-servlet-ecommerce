<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    com.newadvancedproject.model.User loggedInUser = (com.newadvancedproject.model.User) session.getAttribute("user");
    if (loggedInUser == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Dashboard - Elexy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../assets/css/style.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #0f2027, #2c5364 80%);
            color: #fff;
            min-height: 100vh;
        }
        .dashboard-container {
            background: rgba(30, 40, 60, 0.95);
            border-radius: 20px;
            box-shadow: 0 4px 24px #00eaff22;
            padding: 2.5rem;
            max-width: 900px;
            margin: 4rem auto;
        }
        .dashboard-title {
            color: #00eaff;
            font-size: 2.2rem;
            font-weight: bold;
            text-shadow: 0 0 8px #00eaff99;
            margin-bottom: 1.5rem;
            text-align: center;
        }
        .nav-tabs .nav-link.active {
            background: #00eaff;
            color: #181a1b;
            font-weight: bold;
        }
        .tab-content {
            margin-top: 2rem;
        }
        .btn-logout {
            background: #00eaff;
            color: #181a1b;
            font-weight: bold;
            border-radius: 10px;
            padding: 0.8rem 2rem;
            border: none;
            transition: all 0.3s;
        }
        .btn-logout:hover {
            background: #00bcd4;
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <div class="dashboard-title">Welcome, <%= loggedInUser.getName() %>!</div>
        <ul class="nav nav-tabs" id="dashboardTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="profile-tab" data-bs-toggle="tab" data-bs-target="#profile" type="button" role="tab">Profile</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="orders-tab" data-bs-toggle="tab" data-bs-target="#orders" type="button" role="tab">Orders</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="addresses-tab" data-bs-toggle="tab" data-bs-target="#addresses" type="button" role="tab">Addresses</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="wishlist-tab" data-bs-toggle="tab" data-bs-target="#wishlist" type="button" role="tab">Wishlist</button>
            </li>
        </ul>
        <div class="tab-content" id="dashboardTabsContent">
            <div class="tab-pane fade show active" id="profile" role="tabpanel">
                <h4>Edit Account Info</h4>
                <form>
                    <!-- TODO: Implement account update form -->
                    <div class="mb-3">
                        <label class="form-label">Name</label>
                        <input type="text" class="form-control" value="<%= loggedInUser.getName() %>" disabled>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-control" value="<%= loggedInUser.getEmail() %>" disabled>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" class="form-control" value="********" disabled>
                    </div>
                    <button type="button" class="btn btn-secondary" disabled>Update (Coming Soon)</button>
                </form>
            </div>
            <div class="tab-pane fade" id="orders" role="tabpanel">
                <h4>Your Orders</h4>
                <!-- TODO: Implement order tracking table -->
                <div class="alert alert-info">Order tracking coming soon!</div>
            </div>
            <div class="tab-pane fade" id="addresses" role="tabpanel">
                <h4>Address Book</h4>
                <!-- TODO: Implement address management -->
                <div class="alert alert-info">Address management coming soon!</div>
            </div>
            <div class="tab-pane fade" id="wishlist" role="tabpanel">
                <h4>Your Wishlist</h4>
                <!-- TODO: Implement wishlist -->
                <div class="alert alert-info">Wishlist coming soon!</div>
            </div>
        </div>
        <div class="mt-4 text-center">
            <a href="../LoginServlet" class="btn btn-logout">Logout</a>
            <a href="../index.jsp" class="btn btn-secondary ms-2">Back to Home</a>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 