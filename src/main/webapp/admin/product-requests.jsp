<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.SQLException" %>

<html>
<head>
    <title>Product Requests</title>
    <link rel="stylesheet" href="../css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>Pending Product Requests</h2>

    <%
        ResultSet rs = (ResultSet) request.getAttribute("requests");
        if (rs != null && rs.isBeforeFirst()) {
    %>
    <table class="table table-bordered">
        <thead>
        <tr>
            <th>ID</th><th>Name</th><th>Category</th><th>Price</th><th>Material</th><th>Era</th><th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <% while (rs.next()) { %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("category") %></td>
                <td><%= rs.getBigDecimal("price") %></td>
                <td><%= rs.getString("material") %></td>
                <td><%= rs.getString("era") %></td>
                <td>
                    <form action="${pageContext.request.contextPath}/admin/product-requests" method="post" style="display:inline;">
                        <input type="hidden" name="requestId" value="<%= rs.getInt("id") %>"/>
                        <input type="hidden" name="action" value="approve"/>
                        <button type="submit" class="btn btn-success btn-sm">Approve</button>
                    </form>
                    <form action="${pageContext.request.contextPath}/admin/product-requests" method="post" style="display:inline;">
                        <input type="hidden" name="requestId" value="<%= rs.getInt("id") %>"/>
                        <input type="hidden" name="action" value="reject"/>
                        <button type="submit" class="btn btn-danger btn-sm">Reject</button>
                    </form>
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>
    <% } else { %>
        <p>No pending requests.</p>
    <% } %>
</div>
</body>
</html>
