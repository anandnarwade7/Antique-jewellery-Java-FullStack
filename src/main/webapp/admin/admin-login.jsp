<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Login | Antique Jewellery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
        body {
            font-family: 'Playfair Display', serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            background: url('${pageContext.request.contextPath}/images/banner4.jpg') no-repeat center center fixed;
            background-size: cover;
            position: relative;
        }
        
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(20, 15, 8, 0.5);
            z-index: 0;
        }
        
        .login-container {
            max-width: 500px;
            margin: 0 auto;
            padding: 2.5rem;
            background: transparent;
            position: relative;
            z-index: 1;
            color: #f8f3e6;
        }
        
        .login-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 1.5rem;
            text-align: center;
            text-shadow: 0 2px 4px rgba(0,0,0,0.5);
        }
        
        .form-label {
            color: #e8d9b5;
            font-family: 'Playfair Display', serif;
            margin-bottom: 0.5rem;
            text-shadow: 0 1px 2px rgba(0,0,0,0.5);
        }
        
        .form-control {
            background: rgba(20, 15, 8, 0.3);
            border: 1px solid rgba(212, 175, 55, 0.5);
            color: #f8f3e6;
            padding: 0.75rem 1rem;
            transition: all 0.3s ease;
            backdrop-filter: blur(5px);
        }
        
        .form-control:focus {
            background: rgba(20, 15, 8, 0.5);
            border-color: #d4af37;
            color: #f8f3e6;
            box-shadow: 0 0 0 0.25rem rgba(212, 175, 55, 0.25);
        }
        
        .login-btn {
            background: rgba(212, 175, 55, 0.8);
            border: 1px solid #d4af37;
            color: #1a120b;
            font-family: 'Cinzel', serif;
            letter-spacing: 1px;
            padding: 0.7rem 2rem;
            width: 100%;
            transition: all 0.3s ease;
            backdrop-filter: blur(5px);
        }
        
        .login-btn:hover {
            background: rgba(201, 162, 39, 0.9);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(212, 175, 55, 0.3);
        }
        
        .alert-danger {
            background-color: rgba(220, 53, 69, 0.3);
            border: 1px solid #dc3545;
            color: #ff6b7b;
            font-family: 'Playfair Display', serif;
            backdrop-filter: blur(5px);
        }
        
        .form-icon {
            color: #d4af37;
            margin-right: 0.5rem;
            text-shadow: 0 1px 2px rgba(0,0,0,0.5);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="login-container">
        <h1 class="login-title"><i class="fas fa-lock form-icon"></i>ADMIN LOGIN</h1>
        
        <form action="${pageContext.request.contextPath}/admin-login" method="post">
            <div class="mb-4">
                <label class="form-label">
                    <i class="fas fa-envelope form-icon"></i>Email
                </label>
                <input type="email" name="email" class="form-control" required/>
            </div>
            
            <div class="mb-4">
                <label class="form-label">
                    <i class="fas fa-key form-icon"></i>Password
                </label>
                <input type="password" name="password" class="form-control" required/>
            </div>
            
            <% String errorMessage = (String) request.getAttribute("errorMessage");
               if (errorMessage != null) { %>
                <div class="alert alert-danger mt-3">
                    <i class="fas fa-exclamation-circle me-2"></i><%= errorMessage %>
                </div>
            <% } %>
            
            <button type="submit" class="btn login-btn mt-3">
                <i class="fas fa-sign-in-alt me-2"></i>LOGIN
            </button>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>