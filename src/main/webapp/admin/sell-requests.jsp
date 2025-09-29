<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.jewels.model.SellRequest" %>
<%@ include file="../header.jsp" %>

<div class="container mt-5">
    <h2 class="mb-4 text-center">Sell Requests Management</h2>
    <table class="table table-bordered table-hover">
        <thead class="table-dark">
        <tr>
            <th>#</th>
            <th>Product</th>
            <th>User ID</th>
            <th>Price (₹)</th>
            <th>Category</th>
            <th>Status</th>
            <th>Submitted At</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<SellRequest> requests = (List<SellRequest>) request.getAttribute("requests");
            if (requests != null && !requests.isEmpty()) {
                int count = 1;
                for (SellRequest r : requests) {
        %>
        <tr>
            <td><%= count++ %></td>
            <td><%= r.getProductName() %></td>
            <td><%= r.getUserId() %></td>
            <td><%= r.getPrice() %></td>
            <td><%= r.getCategory() %></td>
            <td>
                <%
                    String badgeClass = switch (r.getStatus().toLowerCase()) {
                        case "approved" -> "success";
                        case "rejected" -> "danger";
                        default -> "warning";
                    };
                %>
                <span class="badge bg-<%= badgeClass %>"><%= r.getStatus().toUpperCase() %></span>
            </td>
            <td><%= r.getSubmittedAt() != null ? r.getSubmittedAt().toLocalDate() : "-" %></td>
            <td>
                <% if ("pending".equalsIgnoreCase(r.getStatus())) { %>
                    <a href="sell-requests?action=approve&id=<%= r.getId() %>" class="btn btn-sm btn-success">✅ Approve</a>
                    <a href="sell-requests?action=reject&id=<%= r.getId() %>" class="btn btn-sm btn-danger">❌ Reject</a>
                <% } else { %>
                    <span class="text-muted">✓ Action Taken</span>
                <% } %>
            </td>
        </tr>
        <% }} else { %>
        <tr>
            <td colspan="8" class="text-center text-muted">No Sell Requests Found</td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>

<%@ include file="../footer.jsp" %>
