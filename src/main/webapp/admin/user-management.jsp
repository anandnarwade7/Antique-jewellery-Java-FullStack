<%@ page import="java.util.List" %>
<%@ page import="com.jewels.model.User" %>
<html>
<head>
    <title>User Management | Antique Jewellery</title>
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
        
        .user-container {
            max-width: 1400px;
            margin: 2rem auto;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
            flex: 1;
        }
        
        .user-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 1.5rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 0.5rem;
        }
        
        .user-table {
            width: 100%;
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            color: #e8d9b5;
        }
        
        .user-table thead {
            background: rgba(212, 175, 55, 0.1);
            font-family: 'Cinzel', serif;
        }
        
        .user-table th {
            color: #d4af37;
            letter-spacing: 0.5px;
            padding: 1rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
        }
        
        .user-table td {
            padding: 1rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.1);
            vertical-align: middle;
        }
        
        .delete-btn {
            background: transparent;
            border: 1px solid #dc3545;
            color: #dc3545;
            padding: 0.25rem 0.75rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
        }
        
        .delete-btn:hover {
            background: rgba(220, 53, 69, 0.1);
            color: #ff6b7b;
        }
        
        .admin-label {
            color: #d4af37;
            font-family: 'Cinzel', serif;
        }
        
        .alert-info {
            background-color: rgba(23, 162, 184, 0.2);
            border: 1px solid #17a2b8;
            color: #17a2b8;
            font-family: 'Playfair Display', serif;
        }
        
        .empty-users {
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
                        <a class="nav-link active-nav" href="${pageContext.request.contextPath}/admin/users">
                            <i class="fas fa-users me-1"></i>USERS
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/AdminOrderServlet">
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

<div class="user-container">
    <h1 class="user-title"><i class="fas fa-users-cog me-2"></i>USER MANAGEMENT</h1>

    <% String msg = (String) request.getAttribute("message");
       if (msg != null) { %>
        <div class="alert alert-info mb-4">
            <i class="fas fa-info-circle me-2"></i><%= msg %>
        </div>
    <% } %>

    <div class="table-responsive">
        <table class="user-table table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>NAME</th>
                    <th>EMAIL</th>
                    <th>ROLE</th>
                    <th>PHONE</th>
                    <th>ADDRESS</th>
                    <th>CREATED AT</th>
                    <th>ACTION</th>
                </tr>
            </thead>
            <tbody>
            <%
                List<User> users = (List<User>) request.getAttribute("users");
                if (users != null && !users.isEmpty()) {
                    for (User user : users) {
            %>
                <tr>
                    <td><%= user.getId() %></td>
                    <td><%= user.getName() %></td>
                    <td><%= user.getEmail() %></td>
                    <td><%= user.getRole() %></td>
                    <td><%= user.getPhone() != null ? user.getPhone() : "-" %></td>
                    <td><%= user.getAddress() != null ? user.getAddress() : "-" %></td>
                    <td><%= user.getCreatedAt() != null ? user.getCreatedAt() : "-" %></td>
                    <td>
                        <% if (!"admin".equalsIgnoreCase(user.getRole())) { %>
                            <form method="post" action="users" style="display:inline;">
                                <input type="hidden" name="action" value="delete" />
                                <input type="hidden" name="userId" value="<%= user.getId() %>" />
                                <button type="submit" class="delete-btn"
                                        onclick="return confirm('Are you sure you want to delete this user and all related orders?');">
                                    <i class="fas fa-trash-alt me-1"></i>DELETE
                                </button>
                            </form>
                        <% } else { %>
                            <span class="admin-label">ADMIN</span>
                        <% } %>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="8" class="empty-users">
                        <i class="fas fa-user-slash me-2"></i>No users found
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