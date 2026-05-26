<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Elexy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #0f2027, #2c5364 80%);
            color: #ffffff;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-container {
            background: rgba(30, 40, 60, 0.95);
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 4px 24px #00eaff22;
            width: 100%;
            max-width: 400px;
        }
        .login-header {
            text-align: center;
            margin-bottom: 2rem;
        }
        .login-header h1 {
            color: #00eaff;
            font-size: 2.5rem;
            font-weight: bold;
            text-shadow: 0 0 8px #00eaff99;
        }
        .form-control {
            background: rgba(20, 30, 50, 0.95);
            border: 1px solid #00eaff33;
            color: #ffffff;
            padding: 0.8rem 1rem;
            border-radius: 10px;
            margin-bottom: 1rem;
        }
        .form-control:focus {
            background: rgba(20, 30, 50, 0.95);
            border-color: #00eaff;
            color: #ffffff;
            box-shadow: 0 0 0 0.25rem #00eaff33;
        }
        .btn-login {
            background: #00eaff;
            color: #181a1b;
            font-weight: bold;
            border-radius: 10px;
            padding: 0.8rem;
            width: 100%;
            border: none;
            margin-top: 1rem;
            transition: all 0.3s;
        }
        .btn-login:hover {
            background: #00bcd4;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px #00eaff55;
        }
        .register-link {
            text-align: center;
            margin-top: 1.5rem;
            color: #ffffff;
        }
        .register-link a {
            color: #00eaff;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        .register-link a:hover {
            color: #00bcd4;
        }
        .back-home {
            position: absolute;
            top: 20px;
            left: 20px;
            color: #00eaff;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
        }
        .back-home:hover {
            color: #00bcd4;
            transform: translateX(-5px);
        }
        .alert-danger {
            background: rgba(220, 53, 69, 0.2);
            border: 1px solid rgba(220, 53, 69, 0.3);
            color: #ff6b6b;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1.5rem;
            text-align: center;
        }
    </style>
</head>
<body>
    <a href="index.jsp" class="back-home">
        <i class="fas fa-arrow-left"></i> Back to Home
    </a>

    <div class="login-container">
        <div class="login-header">
            <h1>Login</h1>
            <h3>Welcome back to Elexy</h3>
        </div>
        
        <% if(request.getAttribute("error") != null) { %>
            <div class="error-message">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            
            <button type="submit" class="btn btn-login">Login</button>
        </form>
        
        <p class="register-link">
            Don't have an account? <a href="register.jsp">Register here</a>
        </p>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 