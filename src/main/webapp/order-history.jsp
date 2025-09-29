<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.jewels.model.Order" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy HH:mm");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Order History | Antique Jewellery</title>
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
        
        .cart-icon {
            color: #d4af37;
            font-size: 1.2rem;
            position: relative;
        }
        
        .cart-count {
            position: absolute;
            top: -10px;
            right: -10px;
            background: #d4af37;
            color: #1a120b;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.7rem;
            font-weight: bold;
        }
        
        main {
            flex: 1;
            padding: 2rem 0;
        }
        
        .order-history-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
        }
        
        .order-history-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 2rem;
            text-align: center;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 1rem;
        }
        
        .order-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 8px;
            overflow: hidden;
        }
        
        .order-table thead {
            background: rgba(212, 175, 55, 0.1);
            font-family: 'Cinzel', serif;
        }
        
        .order-table th {
            padding: 1.2rem;
            text-align: center;
            color: #d4af37;
            letter-spacing: 1px;
            font-weight: 400;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
        }
        
        .order-table td {
            padding: 1.2rem;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid rgba(212, 175, 55, 0.1);
        }
        
        .order-id {
            font-weight: 500;
            color: #f8f3e6;
        }
        
        .order-amount {
            color: #e8d9b5;
            font-weight: 500;
        }
        
        .order-date {
            color: #e8d9b5;
        }
        
        .order-status {
            font-family: 'Cinzel', serif;
            padding: 0.5rem 1rem;
            border-radius: 4px;
            font-weight: 500;
        }
        
        .status-pending {
            background-color: rgba(255, 193, 7, 0.1);
            color: #ffc107;
            border: 1px solid #ffc107;
        }
        
        .status-completed {
            background-color: rgba(40, 167, 69, 0.1);
            color: #28a745;
            border: 1px solid #28a745;
        }
        
        .status-shipped {
            background-color: rgba(23, 162, 184, 0.1);
            color: #17a2b8;
            border: 1px solid #17a2b8;
        }
        
        .empty-orders {
            text-align: center;
            padding: 3rem;
            background: rgba(20, 15, 8, 0.5);
            border-radius: 8px;
            border: 1px solid rgba(212, 175, 55, 0.3);
            font-family: 'Playfair Display', serif;
        }
        
        .empty-orders i {
            font-size: 2.5rem;
            color: #d4af37;
            margin-bottom: 1rem;
        }
        
        .shop-now-btn {
            background: #d4af37;
            color: #1a120b;
            padding: 0.7rem 1.8rem;
            font-family: 'Cinzel', serif;
            text-decoration: none;
            border-radius: 4px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-top: 1rem;
            display: inline-block;
            transition: all 0.3s ease;
        }
        
        .shop-now-btn:hover {
            background: #c9a227;
            transform: translateY(-2px);
            color: #1a120b;
            box-shadow: 0 4px 8px rgba(212, 175, 55, 0.3);
        }

        /* Responsive column hiding */
        @media (max-width: 1200px) {
            .hide-on-lg {
                display: none;
            }
        }
        
        @media (max-width: 992px) {
            .hide-on-md {
                display: none;
            }
        }
        
        @media (max-width: 768px) {
            .hide-on-sm {
                display: none;
            }
            
            .order-table th, 
            .order-table td {
                padding: 0.8rem;
            }
        }
        
        @media (max-width: 576px) {
            .hide-on-xs {
                display: none;
            }
            
            .order-history-container {
                padding: 1.5rem;
            }
            
            .order-history-title {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>

<header>
    <a href="home" class="logo">ANTIQUE JEWELLERY</a>
    <div class="nav-links">
        <a href="products" class="nav-link">SHOP</a>
        <a href="login" class="login">Logout</a>
        
    </div>
</header>

<main>
    <div class="order-history-container">
        <h1 class="order-history-title"><i class="fas fa-history me-2"></i>YOUR ORDER HISTORY</h1>

        <% if (orders != null && !orders.isEmpty()) { %>
            <div class="table-responsive">
                <table class="order-table">
                    <thead>
                        <tr>
                            <th class="hide-on-sm">ORDER ID</th>
                            <th>TOTAL AMOUNT (₹)</th>
                            <th class="hide-on-md">ORDER DATE</th>
                            <th>STATUS</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Order order : orders) { %>
                            <tr>
                                <td class="order-id hide-on-sm">#<%= order.getId() %></td>
                                <td class="order-amount">₹<%= String.format("%.2f", order.getTotalAmount()) %></td>
                                <td class="order-date hide-on-md"><%= order.getOrderDate() != null ? sdf.format(order.getOrderDate()) : "N/A" %></td>
                                <td>
                                    <span class="order-status 
                                        <% if (order.getStatus() != null) { %>
                                            <% if (order.getStatus().equalsIgnoreCase("completed")) { %>
                                                status-completed
                                            <% } else if (order.getStatus().equalsIgnoreCase("shipped")) { %>
                                                status-shipped
                                            <% } else { %>
                                                status-pending
                                            <% } %>
                                        <% } else { %>
                                            status-pending
                                        <% } %>">
                                        <%= (order.getStatus() != null && !order.getStatus().isEmpty()) ? order.getStatus() : "Pending" %>
                                    </span>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } else { %>
            <div class="empty-orders">
                <i class="fas fa-box-open"></i>
                <h3>NO ORDERS FOUND</h3>
                <p>You haven't placed any orders with us yet</p>
                <a href="products" class="shop-now-btn">
                    <i class="fas fa-gem me-1"></i> SHOP NOW
                </a>
            </div>
        <% } %>
    </div>
</main>

<jsp:include page="footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>