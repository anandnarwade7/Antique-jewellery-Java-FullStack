<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Dashboard | Antique Jewellery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
        body {
            font-family: 'Playfair Display', serif;
            min-height: 100vh;
            background: url('${pageContext.request.contextPath}/images/banner8.jpg') no-repeat center center fixed;
            background-size: cover;
            position: relative;
            color: #f8f3e6;
        }
        
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(20, 15, 8, 0.7);
            z-index: 0;
        }
        
         header {
            background: rgba(20, 15, 8, 0.9);
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding: 1rem 2rem;
            position: relative;
            z-index: 100;
        }
        
        .navbar-brand {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            font-size: 1.5rem;
            letter-spacing: 1.5px;
        }
        
        .nav-link {
            color: #e8d9b5;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            margin: 0 1rem;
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
        
        .active-nav {
            color: #d4af37;
            border-bottom: 1px solid #d4af37;
        }
        
        .dashboard-container {
            max-width: 1200px;
            margin: 3rem auto;
            padding: 2.5rem;
            background: rgba(20, 15, 8, 0.85);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.2);
            position: relative;
            z-index: 1;
        }
        
        .dashboard-header {
            text-align: center;
            margin-bottom: 3rem;
            color: #d4af37;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 1.5rem;
            position: relative;
        }
        
        .dashboard-header h1 {
            font-family: 'Cinzel', serif;
            letter-spacing: 1.5px;
            margin-bottom: 0.5rem;
        }
        
        .dashboard-header .lead {
            color: #e8d9b5;
            font-style: italic;
        }
        
        .logout-btn {
            position: absolute;
            top: 0;
            right: 0;
            background: transparent;
            border: 1px solid #dc3545;
            color: #dc3545;
            padding: 0.5rem 1.2rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
        }
        
        .logout-btn:hover {
            background: rgba(220, 53, 69, 0.1);
            color: #ff6b7b;
        }
        
        .button-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 2rem;
        }
        
        .dashboard-btn {
            padding: 2rem 1.5rem;
            background: rgba(20, 15, 8, 0.5);
            color: #e8d9b5;
            text-decoration: none;
            border-radius: 8px;
            font-size: 1.1rem;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(212, 175, 55, 0.3);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100%;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
        }
        
        .dashboard-btn:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(212, 175, 55, 0.2);
            background: rgba(212, 175, 55, 0.1);
            border-color: #d4af37;
            color: #f8f3e6;
        }
        
        .dashboard-btn i {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: #d4af37;
        }
        
        .product-count {
            margin-top: 0.5rem;
            font-weight: 600;
            color: #d4af37;
            font-size: 1.2rem;
        }
        
        .alert-info {
            background-color: rgba(23, 162, 184, 0.2);
            border: 1px solid #17a2b8;
            color: #17a2b8;
            font-family: 'Playfair Display', serif;
        }
    </style>
</head>
<body>

<%
    String message = (String) session.getAttribute("message");
    if (message != null) {
%>
<div class="alert alert-info alert-dismissible fade show" role="alert">
    <i class="fas fa-info-circle me-2"></i><%= message %>
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
</div>
<%
        session.removeAttribute("message");
    }
%>

<header>
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/admin-dashboard">
                <i class="fas fa-crown me-2"></i>ANTIQUE JEWELLERY
            </a>
             </div>
           <div class="collapse navbar-collapse" id="navbarNav">
    <div class="d-flex align-items-center">
        <a href="${pageContext.request.contextPath}/admin/logout" class="btn d-flex align-items-center" style="
            background: transparent;
            border: 1px solid #d4af37;
            color: #d4af37;
            padding: 0.5rem 1.2rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
        ">
            <i class="fas fa-sign-out-alt me-2"></i><span>LOGOUT</span>
        </a>
    </div>
</div>

       
    </nav>
</header>

<div class="dashboard-container">
    <div class="dashboard-header">
       
        <h1><i class="fas fa-crown me-2"></i> ADMIN DASHBOARD</h1>
        <p class="lead">Manage your antique jewellery store</p>
    </div>

    <div class="button-grid">
        <a href="${pageContext.request.contextPath}/admin/users" class="dashboard-btn">
            <i class="fas fa-users"></i>
            USER MANAGEMENT
        </a>

        <a href="${pageContext.request.contextPath}/AdminOrderServlet" class="dashboard-btn">
            <i class="fas fa-receipt"></i>
            ORDER MANAGEMENT
        </a>

        <a href="${pageContext.request.contextPath}/admin/add-jewelry.jsp" class="dashboard-btn">
            <i class="fas fa-plus-circle"></i>
            ADD JEWELLERY
        </a>

        <a href="${pageContext.request.contextPath}/admin/admin-products.jsp" class="dashboard-btn">
            <i class="fas fa-gem"></i>
            JEWELLERY INVENTORY
            <div class="product-count">
                <%= request.getAttribute("productCount") != null ? request.getAttribute("productCount") : 0 %> ITEMS
            </div>
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>