<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.jewels.model.Order" %>
<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    if (orders == null) {
        orders = new ArrayList<>(); // fallback
    }

    String message = (String) session.getAttribute("message");
%>

<html>
<head>
    <title>Order Management | Antique Jewellery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
        body {
            font-family: 'Playfair Display', serif;
            background: #1a120b;
            color: #f8f3e6;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* Header Styles - Matching the first example */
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
            max-width: 1400px;
            margin: 2rem auto;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
            flex: 1;
        }
        
        .order-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 1.5rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 0.5rem;
        }
        
        .order-table {
            width: 100%;
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            color: #e8d9b5;
        }
        
        .order-table thead {
            background: rgba(212, 175, 55, 0.1);
            font-family: 'Cinzel', serif;
        }
        
        .order-table th {
            color: #d4af37;
            letter-spacing: 0.5px;
            padding: 1rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            text-align: center;
        }
        
        .order-table td {
            padding: 1rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.1);
            vertical-align: middle;
            text-align: center;
        }
        
        .status-select {
            background: rgba(20, 15, 8, 0.7);
            color: #e8d9b5;
            border: 1px solid rgba(212, 175, 55, 0.3);
            padding: 0.5rem;
            font-family: 'Playfair Display', serif;
            border-radius: 4px;
        }
        
        .update-btn {
            background: transparent;
            border: 1px solid #d4af37;
            color: #d4af37;
            padding: 0.5rem 1rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            margin-left: 0.5rem;
            border-radius: 4px;
        }
        
        .update-btn:hover {
            background: rgba(212, 175, 55, 0.1);
            color: #f8e8b0;
        }
        
        .view-link {
            color: #e8d9b5;
            text-decoration: none;
            margin-left: 1rem;
            font-family: 'Cinzel', serif;
            transition: color 0.3s ease;
        }
        
        .view-link:hover {
            color: #d4af37;
            text-decoration: underline;
        }
        
        .alert-message {
            width: 90%;
            margin: 1rem auto;
            padding: 1rem;
            background: rgba(25, 135, 84, 0.2);
            border: 1px solid rgba(25, 135, 84, 0.5);
            color: #d1e7dd;
            font-family: 'Playfair Display', serif;
            border-radius: 4px;
        }
        
        .empty-orders {
            color: #e8d9b5;
            font-style: italic;
            text-align: center;
            padding: 2rem;
        }
    </style>
</head>
<body>

<header>
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/admin-dashboard">
                <i class="fas fa-crown me-2"></i>ANTIQUE JEWELLERY
            </a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/admin-dashboard">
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
    <h1 class="order-title"><i class="fas fa-receipt me-2"></i>ORDER MANAGEMENT</h1>

    <% if (message != null) { %>
        <div class="alert-message">
            <i class="fas fa-check-circle me-2"></i><%= message %>
        </div>
        <% session.removeAttribute("message"); %>
    <% } %>

    <div class="table-responsive">
        <table class="order-table table">
            <thead>
                <tr>
                    <th>ORDER ID</th>
                    <th>CUSTOMER</th>
                    <th>TOTAL</th>
                    <th>DATE</th>
                    <th>STATUS</th>
                    <th>ACTIONS</th>
                </tr>
            </thead>
            <tbody>
            <%
                if (!orders.isEmpty()) {
                    for (Order o : orders) {
            %>
                <tr>
                    <td><%= o.getId() %></td>
                    <td><%= o.getUser() != null ? o.getUser().getName() + "<br><small>" + o.getUser().getEmail() + "</small>" : "Guest" %></td>
                    <td>₹<%= o.getTotalAmount() %></td>
                    <td><%= o.getOrderDate() %></td>
                    <td><%= o.getStatus() %></td>
                    <td>
                        <form action="<%=request.getContextPath()%>/AdminOrderServlet" method="post">
                            <input type="hidden" name="orderId" value="<%= o.getId() %>">
                            <select name="status" class="status-select">
                                <option value="Pending" <%= o.getStatus().equals("Pending") ? "selected" : "" %>>Pending</option>
                                <option value="Shipped" <%= o.getStatus().equals("Shipped") ? "selected" : "" %>>Shipped</option>
                                <option value="Delivered" <%= o.getStatus().equals("Delivered") ? "selected" : "" %>>Delivered</option>
                                <option value="Cancelled" <%= o.getStatus().equals("Cancelled") ? "selected" : "" %>>Cancelled</option>
                            </select>
                            <button type="submit" class="update-btn">
                                <i class="fas fa-sync-alt me-1"></i>UPDATE
                            </button>
                        </form>
                        <a href="admin/admin-view-order.jsp?id=<%= o.getId() %>" class="view-link">
                            <i class="fas fa-eye me-1"></i>VIEW
                        </a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="6" class="empty-orders">
                        <i class="fas fa-box-open me-2"></i>No orders found
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>