<%@ page import="java.util.List" %>
<%@ page import="com.newadvancedproject.dao.ItemDAO" %>
<%@ page import="com.newadvancedproject.model.Item" %>
<%
    ItemDAO itemDAO = new ItemDAO();
    List<Item> items = itemDAO.getAllItems();
    com.newadvancedproject.model.User loggedInUser = (com.newadvancedproject.model.User) session.getAttribute("user");
    String userRole = (String) session.getAttribute("userRole");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Elexy - The Future of Shopping</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #0f2027, #2c5364 80%);
            color: #ffffff;
        }
        .navbar {
            background: rgba(10, 10, 30, 0.95) !important;
            box-shadow: 0 2px 16px #00eaff44;
            padding: 1rem 0;
        }
        .navbar-brand {
            font-weight: bold;
            font-size: 2.2rem;
            letter-spacing: 2px;
            color: #00eaff !important;
            text-shadow: 0 0 8px #00eaff99;
        }
        .nav-link {
            color: #ffffff !important;
            font-weight: 500;
            font-size: 1.1rem;
            margin: 0 10px;
            transition: color 0.3s;
        }
        .nav-link:hover {
            color: #00eaff !important;
        }
        .btn-admin {
            background: #00eaff;
            color: #181a1b !important;
            border-radius: 25px;
            margin-left: 15px;
            font-weight: bold;
            padding: 8px 20px;
            box-shadow: 0 0 8px #00eaff99;
            transition: all 0.3s;
        }
        .btn-admin:hover {
            background: #00bcd4;
            transform: translateY(-2px);
        }
        .hero {
            background: linear-gradient(120deg, #00eaff99 0%, #181a1b 100%);
            min-height: 500px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            text-align: center;
            position: relative;
            overflow: hidden;
            padding: 4rem 0;
        }
        .hero-content {
            z-index: 2;
            position: relative;
            max-width: 800px;
            padding: 0 20px;
        }
        .hero::before {
            content: "";
            position: absolute;
            top: -80px; left: -80px; width: 300px; height: 300px;
            background: #00eaff44;
            filter: blur(60px);
            border-radius: 50%;
            z-index: 1;
        }
        .hero h1 {
            font-size: 3.5rem;
            font-weight: bold;
            letter-spacing: 2px;
            text-shadow: 0 0 16px #00eaff99;
            margin-bottom: 1.5rem;
        }
        .hero p {
            font-size: 1.4rem;
            margin-bottom: 2.5rem;
            line-height: 1.6;
        }
        .btn-shop {
            background: #00eaff;
            color: #181a1b;
            font-weight: bold;
            border-radius: 30px;
            padding: 1rem 2.5rem;
            font-size: 1.1rem;
            box-shadow: 0 0 16px #00eaff99;
            transition: all 0.3s;
            border: none;
        }
        .btn-shop:hover {
            background: #00bcd4;
            transform: translateY(-2px);
            box-shadow: 0 0 20px #00eaff99;
        }
        .section-title {
            color: #00eaff;
            text-shadow: 0 0 8px #00eaff99;
            margin-bottom: 3rem;
            font-weight: bold;
            font-size: 2.5rem;
            text-align: center;
            position: relative;
            padding-bottom: 15px;
        }
        .section-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 3px;
            background: #00eaff;
            border-radius: 2px;
        }
        .product-card {
            background: rgba(30, 40, 60, 0.95);
            border: none;
            border-radius: 20px;
            box-shadow: 0 4px 24px #00eaff22;
            transition: all 0.3s;
            height: 100%;
            overflow: hidden;
        }
        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 32px #00eaff55;
        }
        .product-card img {
            border-radius: 20px 20px 0 0;
            height: 250px;
            object-fit: cover;
            transition: transform 0.3s;
        }
        .product-card:hover img {
            transform: scale(1.05);
        }
        .card-body {
            padding: 1.5rem;
            background: rgba(20, 30, 50, 0.95);
        }
        .card-title {
            color: #00eaff;
            font-size: 1.4rem;
            font-weight: bold;
            margin-bottom: 1rem;
        }
        .card-text {
            color: #ffffff;
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 1rem;
        }
        .card-text.fw-bold {
            color: #00eaff;
            font-size: 1.3rem;
            margin-bottom: 1.5rem;
        }
        .footer {
            background: #101113;
            color: #00eaff;
            padding: 2rem 0;
            margin-top: 4rem;
            text-align: center;
            letter-spacing: 1px;
            font-size: 1.1rem;
        }
        #shop {
            padding: 4rem 0;
        }
        .row {
            margin: 0 -15px;
        }
        .col-md-4 {
            padding: 15px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Elexy</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="#shop">Shop</a></li>
      </ul>
      <ul class="navbar-nav">
        <% if (loggedInUser != null) { %>
            <li class="nav-item">
                <% if ("admin".equals(userRole)) { %>
                    <a class="btn btn-admin" href="admin/adminDashboard.jsp">
                        Hi, <%= loggedInUser.getName() %>
                    </a>
                <% } else { %>
                    <a class="btn btn-admin" href="user/dashboard.jsp">
                        Hi, <%= loggedInUser.getName() %>
                    </a>
                <% } %>
            </li>
            <% if ("admin".equals(userRole)) { %>
                <li class="nav-item">
                    <a class="btn btn-admin" href="admin/adminDashboard.jsp">Admin Dashboard</a>
                </li>
            <% } else { %>
                <li class="nav-item">
                    <a class="btn btn-admin" href="user/dashboard.jsp">User Dashboard</a>
                </li>
            <% } %>
            <li class="nav-item">
                <a class="btn btn-admin" href="LoginServlet">Logout</a>
            </li>
        <% } else { %>
            <li class="nav-item">
                <a class="btn btn-admin" href="login.jsp"><i class="fas fa-sign-in-alt"></i> Login</a>
            </li>
        <% } %>
        <li class="nav-item"><a class="nav-link" href="cart.jsp"><i class="fas fa-shopping-cart"></i> Cart (<span id="cart-count">0</span>)</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- Hero Section -->
<div class="hero">
    <div class="hero-content">
        <h1>Welcome to <span style="color:#00eaff;">Elexy</span></h1>
        <p>The Future of Online Shopping. Discover the latest in smart tech, fashion, and more!</p>
        <a href="#shop" class="btn btn-shop btn-lg mt-3">Shop Now</a>
    </div>
</div>

<!-- Products Section -->
<div class="container my-5" id="shop">
    <h2 class="section-title text-center">Featured Products</h2>
    <div class="row" id="product-list">
    <% for (Item item : items) { %>
        <div class="col-md-4 mb-4">
            <div class="card product-card">
                <img src="<%= item.getImageUrl() %>" class="card-img-top" alt="<%= item.getName() %>">
                <div class="card-body">
                    <h5 class="card-title"><%= item.getName() %></h5>
                    <p class="card-text"><%= item.getDescription() %></p>
                    <p class="card-text fw-bold">$<%= item.getPrice() %></p>
                    <form action="CartServlet" method="post">
                        <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                        <button type="submit" class="btn btn-shop w-100">Add to Cart</button>
                    </form>
                </div>
            </div>
        </div>
    <% } %>
    </div>
</div>

<!-- Categories Section -->
<div class="container my-5" id="categories">
    <!-- ... your categories HTML ... -->
</div>

<!-- Testimonials Section -->
<div class="container my-5" id="testimonials">
    <!-- ... your testimonials HTML ... -->
</div>

<!-- Newsletter Section -->
<div class="container my-5" id="newsletter">
    <!-- ... your newsletter HTML ... -->
</div>

<!-- Footer -->
<div class="footer">
    &copy; 2025 Elexy. All rights reserved.
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>