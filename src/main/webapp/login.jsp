<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link href="css/bootstrap.min.css" rel="stylesheet">

    <style>
        body, html {
            height: 100%;
            margin: 0;
            background: url('images/banner.jpg') no-repeat center center fixed;
            background-size: cover;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 40px 30px;
            width: 100%;
            max-width: 400px;
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            box-shadow: 0 6px 30px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 1s ease-in-out;
            border: 1px solid rgba(255, 255, 255, 0.18);
        }

        .login-container h2 {
            color: white;
            margin-bottom: 20px;
            text-align: center;
            font-weight: bold;
        }

        .login-container label {
            color: #f0f0f0;
            font-weight: 500;
        }

        .form-control {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: #fff;
            font-weight: 500;
        }

        .form-control::placeholder {
            color: #e0e0e0;
        }

        .btn-primary {
            width: 100%;
            background-color: #6a1b9a;
            border: none;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .btn-primary:hover {
            background-color: #5e1586;
        }

        .alert-danger {
            background: rgba(255, 0, 0, 0.3);
            color: white;
            border: none;
        }

        a {
            color: #f1f1f1;
            text-decoration: underline;
        }

        @keyframes fadeInUp {
            0% { opacity: 0; transform: translateY(40px); }
            100% { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Login</h2>

        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null && !error.trim().isEmpty()) { %>
            <div class="alert alert-danger text-center"><%= error %></div>
        <% } %>

        <form action="login" method="post">
            <div class="mb-3">
                <label for="email">Email:</label>
                <input type="email" name="email" class="form-control" id="email" placeholder="Enter email" required>
            </div>
            <div class="mb-3">
                <label for="password">Password:</label>
                <input type="password" name="password" class="form-control" id="password" placeholder="Enter password" required>
            </div>
            <button type="submit" class="btn btn-primary">Login</button>
        </form>
        <p class="mt-3 text-center text-white">Don't have an account? <a href="register.jsp">Register</a></p>
    </div>
</body>
</html>
