<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel - Antique Jewellery</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .admin-header {
            background-color: #222;
            color: #fff;
            padding: 15px;
        }
        .admin-header h1 {
            display: inline;
        }
        .admin-nav {
            margin-top: 10px;
        }
        .admin-nav a {
            color: #fff;
            text-decoration: none;
            margin-right: 15px;
        }
        .admin-nav a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="admin-header">
    <h1>AntiqueJewelleryEcom - Admin</h1>
    <div class="admin-nav">
        <a href="${pageContext.request.contextPath}/admin">Dashboard</a>
        <a href="${pageContext.request.contextPath}/AdminOrderServlet">Manage Orders</a>
        <a href="${pageContext.request.contextPath}/AdminLogoutServlet">Logout</a>
    </div>
</div>
<hr>
