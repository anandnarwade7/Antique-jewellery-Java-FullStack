<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Antique Jewellery - Register</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        body, html {
            height: 100%;
            margin: 0;
            font-family: 'Playfair Display', serif;
            background: url('https://images.unsplash.com/photo-1605100804763-247f67b3557e?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            color: #f5e9d9;
        }

        .overlay {
            background: linear-gradient(to bottom, rgba(10, 10, 10, 0.9), rgba(20, 20, 20, 0.7));
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
        }

        .register-container {
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .form-box {
            background: rgba(15, 15, 15, 0.15);
            border-radius: 12px;
            padding: 40px;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(245, 233, 217, 0.15);
            color: #f5e9d9;
            animation: fadeIn 1.2s ease-out;
        }

        .form-box h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: 400;
            letter-spacing: 2px;
            color: #f5e9d9;
            text-shadow: 0 2px 8px rgba(0,0,0,0.6);
        }

        .form-control {
            background-color: rgba(20, 20, 20, 0.4);
            border: 1px solid rgba(245, 233, 217, 0.25);
            color: #f5e9d9;
            padding: 12px 18px;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .form-control:focus {
            background-color: rgba(30, 30, 30, 0.5);
            color: #f5e9d9;
            box-shadow: 0 0 0 0.25rem rgba(245, 233, 217, 0.15);
            border-color: rgba(245, 233, 217, 0.4);
        }

        .form-control::placeholder {
            color: rgba(245, 233, 217, 0.5);
            font-style: italic;
        }

        .btn-primary {
            background-color: transparent;
            border: 2px solid #f5e9d9;
            color: #f5e9d9;
            padding: 12px;
            transition: all 0.3s ease;
            margin-top: 15px;
            letter-spacing: 1.5px;
            font-weight: 500;
            backdrop-filter: blur(5px);
        }

        .btn-primary:hover {
            background-color: rgba(245, 233, 217, 0.9);
            color: #222;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        label {
            margin-bottom: 10px;
            display: block;
            letter-spacing: 1px;
            font-weight: 500;
            color: rgba(245, 233, 217, 0.9);
        }

        .alert-danger {
            background-color: rgba(120, 30, 40, 0.4);
            border: 1px solid rgba(220, 53, 69, 0.5);
            color: #f5e9d9;
            margin-bottom: 25px;
            backdrop-filter: blur(5px);
            padding: 12px;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        .auth-buttons {
            position: absolute;
            top: 30px;
            right: 30px;
            display: flex;
            gap: 1.2rem;
            z-index: 10;
        }

        .auth-button {
            padding: 0.8rem 1.8rem;
            background: rgba(20, 20, 20, 0.4);
            border: 2px solid #f5e9d9;
            color: #f5e9d9;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            border-radius: 5px;
            text-decoration: none;
            backdrop-filter: blur(8px);
            font-weight: 500;
        }

        .auth-button:hover {
            background: rgba(245, 233, 217, 0.9);
            color: #222;
            transform: translateY(-2px);
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            color: rgba(245, 233, 217, 0.7);
            font-size: 0.95rem;
        }

        .login-link a {
            color: #f5e9d9;
            text-decoration: none;
            border-bottom: 1px solid rgba(245, 233, 217, 0.4);
            transition: all 0.3s ease;
            font-weight: 500;
            padding-bottom: 2px;
        }

        .login-link a:hover {
            border-bottom-color: #f5e9d9;
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="overlay"></div>
    
    <div class="auth-buttons">
        <a href="${pageContext.request.contextPath}/register.jsp" class="auth-button">Register</a>
        <a href="${pageContext.request.contextPath}/login.jsp" class="auth-button">Login</a>
    </div>

    <div class="register-container">
        <div class="form-box">
            <h2>Create Account</h2>

            <% String error = request.getParameter("error");
               if (error != null && !error.trim().isEmpty()) { %>
                <div class="alert alert-danger text-center">
                    <%= error %>
                </div>
            <% } %>

            <form action="register" method="post">
                <div class="mb-3">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" class="form-control" required placeholder="Enter your full name">
                </div>
                <div class="mb-3">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" class="form-control" required placeholder="Your email address">
                </div>
                <div class="mb-3">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control" required placeholder="Create secure password">
                </div>
                <button type="submit" class="btn btn-primary w-100">Register</button>
                <div class="login-link">
                    Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Sign in</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>