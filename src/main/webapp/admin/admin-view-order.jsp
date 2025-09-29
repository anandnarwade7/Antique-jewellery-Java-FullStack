<%@ page import="com.jewels.dao.OrderDAO, com.jewels.model.Order, com.jewels.model.OrderItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    int orderId = Integer.parseInt(request.getParameter("id"));
    OrderDAO orderDAO = new OrderDAO();
    Order order = orderDAO.getOrderById(orderId);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Details | Antique Jewellery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
        body {
            font-family: 'Playfair Display', serif;
            background: #1a120b;
            color: #f8f3e6;
            min-height: 100vh;
        }
        
        /* Header Styles */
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
        
        .order-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
        }
        
        .order-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 1.5rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 0.5rem;
        }
        
        .order-info {
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.2);
            border-radius: 8px;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .info-item {
            margin-bottom: 0.8rem;
            font-size: 1.05rem;
        }
        
        .info-icon {
            color: #d4af37;
            width: 25px;
            margin-right: 10px;
        }
        
        .status-badge {
            padding: 0.35rem 1rem;
            border-radius: 20px;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            font-weight: bold;
            display: inline-block;
            font-size: 0.9rem;
        }
        
        .pending {
            background-color: rgba(255, 193, 7, 0.2);
            color: #ffc107;
            border: 1px solid #ffc107;
        }
        
        .shipped {
            background-color: rgba(40, 167, 69, 0.2);
            color: #28a745;
            border: 1px solid #28a745;
        }
        
        .delivered {
            background-color: rgba(13, 110, 253, 0.2);
            color: #0d6efd;
            border: 1px solid #0d6efd;
        }
        
        .cancelled {
            background-color: rgba(220, 53, 69, 0.2);
            color: #dc3545;
            border: 1px solid #dc3545;
        }
        
        .items-table {
            width: 100%;
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            color: #e8d9b5;
            margin-top: 1.5rem;
        }
        
        .items-table thead {
            background: rgba(212, 175, 55, 0.1);
            font-family: 'Cinzel', serif;
        }
        
        .items-table th {
            color: #d4af37;
            letter-spacing: 0.5px;
            padding: 1rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            text-align: center;
        }
        
        .items-table td {
            padding: 1rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.1);
            vertical-align: middle;
            text-align: center;
        }
        
        .product-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 6px;
            border: 1px solid rgba(212, 175, 55, 0.3);
        }
        
        .no-items {
            color: #e8d9b5;
            font-style: italic;
            text-align: center;
            padding: 2rem;
        }
        
        .back-btn {
            background: transparent;
            border: 1px solid #d4af37;
            color: #d4af37;
            padding: 0.5rem 1.5rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            margin-top: 2rem;
            text-decoration: none;
            display: inline-block;
            border-radius: 4px;
        }
        
        .back-btn:hover {
            background: rgba(212, 175, 55, 0.1);
            color: #f8e8b0;
        }
    </style>
</head>
<body>

<header>
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
                <i class="fas fa-crown me-2"></i>ANTIQUE JEWELLERY
            </a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                            <i class="fas fa-tachometer-alt me-1"></i>DASHBOARD
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                            <i class="fas fa-users me-1"></i>USERS
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active-nav" href="${pageContext.request.contextPath}/AdminOrderServlet">
                            <i class="fas fa-receipt me-1"></i>ORDERS
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/admin-products.jsp">
                            <i class="fas fa-gem me-1"></i>INVENTORY
                        </a>
                    </li>
                </ul>
                <div class="d-flex">
                    <a href="${pageContext.request.contextPath}/admin/logout" class="btn" style="
                        background: transparent;
                        border: 1px solid #d4af37;
                        color: #d4af37;
                        padding: 0.5rem 1.2rem;
                        font-family: 'Cinzel', serif;
                        letter-spacing: 0.5px;
                    ">
                        <i class="fas fa-sign-out-alt me-1"></i>LOGOUT
                    </a>
                </div>
            </div>
        </div>
    </nav>
</header>

<div class="order-container">
    <h1 class="order-title"><i class="fas fa-clipboard-list me-2"></i>ORDER DETAILS - #<%= order.getId() %></h1>
    
    <div class="order-info">
        <div class="info-item">
            <i class="fas fa-user info-icon"></i>
            <strong>Customer:</strong> <%= order.getUser() != null ? order.getUser().getName() : "Guest" %>
        </div>
        <div class="info-item">
            <i class="fas fa-envelope info-icon"></i>
            <strong>Email:</strong> <%= order.getUser() != null ? order.getUser().getEmail() : "N/A" %>
        </div>
        <div class="info-item">
            <i class="fas fa-calendar-alt info-icon"></i>
            <strong>Order Date:</strong> <%= order.getOrderDate() %>
        </div>
        <div class="info-item">
            <i class="fas fa-tag info-icon"></i>
            <strong>Status:</strong> 
            <span class="status-badge 
                <% if (order.getStatus().equalsIgnoreCase("Pending")) { %>pending
                <% } else if (order.getStatus().equalsIgnoreCase("Shipped")) { %>shipped
                <% } else if (order.getStatus().equalsIgnoreCase("Delivered")) { %>delivered
                <% } else if (order.getStatus().equalsIgnoreCase("Cancelled")) { %>cancelled<% } %>">
                <i class="fas 
                    <% if (order.getStatus().equalsIgnoreCase("Pending")) { %>fa-clock
                    <% } else if (order.getStatus().equalsIgnoreCase("Shipped")) { %>fa-truck
                    <% } else if (order.getStatus().equalsIgnoreCase("Delivered")) { %>fa-check-circle
                    <% } else if (order.getStatus().equalsIgnoreCase("Cancelled")) { %>fa-times-circle<% } %> me-1"></i>
                <%= order.getStatus() %>
            </span>
        </div>
        <div class="info-item">
            <i class="fas fa-money-bill-wave info-icon"></i>
            <strong>Total Amount:</strong> ₹<%= order.getTotalAmount() %>
        </div>
    </div>
    
    <h3 class="order-title"><i class="fas fa-box-open me-2"></i>ORDERED ITEMS</h3>
    
    <table class="items-table table">
        <thead>
            <tr>
                <th>IMAGE</th>
                <th>PRODUCT</th>
                <th>QUANTITY</th>
                <th>PRICE</th>
            </tr>
        </thead>
        <tbody>
        <%
            if (order.getItems() != null && !order.getItems().isEmpty()) {
                for (OrderItem item : order.getItems()) {
        %>
            <tr>
                <td>
                    <img src="<%= item.getProductImage() != null ? item.getProductImage() : "https://via.placeholder.com/80?text=No+Image" %>" 
                         class="product-image" 
                         alt="<%= item.getProductName() %>">
                </td>
                <td><%= item.getProductName() %></td>
                <td><%= item.getQuantity() %></td>
                <td>₹<%= item.getPrice() %></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="4" class="no-items">
                    <i class="fas fa-box-open me-2"></i>No items found for this order
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    
    <a href="${pageContext.request.contextPath}/AdminOrderServlet" class="back-btn">
        <i class="fas fa-arrow-left me-1"></i>BACK TO ORDERS
    </a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>