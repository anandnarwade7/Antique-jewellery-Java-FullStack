<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile | Antique Jewellery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
        body {
            background: #1a120b;
            color: #f8f3e6;
            font-family: 'Playfair Display', serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* Header Styles */
        header {
            background: rgba(20, 15, 8, 0.9);
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding: 1.5rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
            z-index: 100;
        }
        
        .logo {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            font-size: 1.8rem;
            letter-spacing: 2px;
            text-decoration: none;
        }
        
        .nav-links {
            display: flex;
            gap: 2rem;
            align-items: center;
        }
        
        .nav-link {
            color: #e8d9b5;
            text-decoration: none;
            font-family: 'Cinzel', serif;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            position: relative;
        }
        
        .nav-link:hover {
            color: #d4af37;
        }
        
        .nav-link::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 1px;
            background: #d4af37;
            transition: width 0.3s ease;
        }
        
        .nav-link:hover::after {
            width: 100%;
        }
        
        .logout-btn {
            background: transparent;
            border: 1px solid #d4af37;
            color: #d4af37;
            padding: 0.5rem 1.2rem;
            border-radius: 4px;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
        }
        
        .logout-btn:hover {
            background: rgba(212, 175, 55, 0.1);
            color: #f8f3e6;
        }
        
        .profile-container {
            max-width: 800px;
            margin: 3rem auto;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
            flex: 1;
        }
        
        .profile-header {
            background: rgba(212, 175, 55, 0.1);
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding: 1.5rem;
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .profile-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 0.5rem;
        }
        
        .profile-subtitle {
            color: #e8d9b5;
            font-style: italic;
        }
        
        .form-label {
            color: #e8d9b5;
            font-family: 'Playfair Display', serif;
            margin-bottom: 0.5rem;
        }
        
        .form-control {
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            color: #f8f3e6;
            padding: 0.75rem 1rem;
        }
        
        .form-control:focus {
            background: rgba(20, 15, 8, 0.7);
            border-color: #d4af37;
            color: #f8f3e6;
            box-shadow: 0 0 0 0.25rem rgba(212, 175, 55, 0.25);
        }
        
        .profile-icon {
            color: #d4af37;
            margin-right: 0.5rem;
        }
        
        .btn-outline-secondary {
            border-color: #6c757d;
            color: #6c757d;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
        }
        
        .btn-outline-secondary:hover {
            background: rgba(108, 117, 125, 0.1);
            color: #f8f3e6;
        }
        
        .btn-primary {
            background: #d4af37;
            border-color: #d4af37;
            color: #1a120b;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            padding: 0.5rem 1.5rem;
        }
        
        .btn-primary:hover {
            background: #c9a227;
            border-color: #c9a227;
        }
        
        .alert {
            border: 1px solid transparent;
            border-radius: 4px;
            padding: 1rem;
            margin-bottom: 1.5rem;
        }
        
        .alert-success {
            background-color: rgba(40, 167, 69, 0.1);
            border-color: rgba(40, 167, 69, 0.3);
            color: #28a745;
        }
        
        .alert-danger {
            background-color: rgba(220, 53, 69, 0.1);
            border-color: rgba(220, 53, 69, 0.3);
            color: #dc3545;
        }
    </style>
</head>
<body>

<header>
    <a href="user-dashboard.jsp" class="logo">ANTIQUE JEWELLERY</a>
    <div class="nav-links">
        <span class="nav-link">
            <i class="fas fa-user me-1"></i> <%= session.getAttribute("user_name") %>
        </span>
        <form action="logout" method="post" class="mb-0">
            <button type="submit" class="logout-btn">
                <i class="fas fa-sign-out-alt me-1"></i> LOGOUT
            </button>
        </form>
    </div>
</header>

<main>
    <div class="profile-container">
        <div class="profile-header">
            <h1 class="profile-title"><i class="fas fa-user-circle me-2"></i>MY PROFILE</h1>
            <p class="profile-subtitle">Manage your personal details</p>
        </div>

        <% 
            String success = (String) request.getAttribute("success");
            String error = (String) request.getAttribute("error");
            if (success != null) {
        %>
            <div class="alert alert-success d-flex align-items-center">
                <i class="fas fa-check-circle me-2"></i>
                <%= success %>
            </div>
        <% } if (error != null) { %>
            <div class="alert alert-danger d-flex align-items-center">
                <i class="fas fa-exclamation-triangle me-2"></i>
                <%= error %>
            </div>
        <% } %>

        <form action="profile" method="post">
            <div class="row mb-4">
                <div class="col-md-6 mb-3">
                    <label class="form-label">
                        <i class="fas fa-user profile-icon"></i>Full Name
                    </label>
                    <input type="text" class="form-control" name="name" 
                           value="<%= request.getAttribute("name") %>" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label">
                        <i class="fas fa-envelope profile-icon"></i>Email
                    </label>
                    <input type="email" class="form-control" name="email" 
                           value="<%= request.getAttribute("email") %>" required>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label">
                    <i class="fas fa-home profile-icon"></i>Address
                </label>
                <textarea class="form-control" name="address" rows="3" style="resize: none;"><%= request.getAttribute("address") != null ? request.getAttribute("address") : "" %></textarea>
            </div>

            <div class="mb-4">
                <label class="form-label">
                    <i class="fas fa-phone profile-icon"></i>Phone
                </label>
                <input type="tel" class="form-control" name="phone" 
                       value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : "" %>">
            </div>

            <div class="d-flex justify-content-between mt-4">
                <a href="user-dashboard.jsp" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-1"></i> BACK TO DASHBOARD
                </a>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save me-1"></i> UPDATE PROFILE
                </button>
            </div>
        </form>
    </div>
</main>

<jsp:include page="footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>