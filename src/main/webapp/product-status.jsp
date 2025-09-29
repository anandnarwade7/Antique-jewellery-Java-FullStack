<%@ page import="java.util.List" %>
<%@ page import="com.jewels.model.SellRequest" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>My Product Requests</title>
    <link rel="stylesheet" href="css/bootstrap.min.css"/>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        body { background: #f8f9fa; }
        .table { border-radius: 12px; overflow: hidden; box-shadow: 0 4px 8px rgba(0,0,0,0.1); background: #fff; }
        .page-title { font-weight: bold; margin-bottom: 20px; color: #343a40; }
    </style>
</head>
<body>
<div class="container mt-5">
    <h2 class="page-title text-center">
        <i class="fas fa-box-open"></i> My Product Request Status
    </h2>

    <%
        @SuppressWarnings("unchecked")
        List<SellRequest> requests = (List<SellRequest>) request.getAttribute("requests");
        if (requests == null || requests.isEmpty()) {
    %>
        <div class="alert alert-info text-center">
            <i class="fas fa-info-circle"></i>
            You haven't submitted any products yet!
        </div>
    <%
        } else {
    %>
        <table class="table table-bordered table-hover text-center align-middle">
            <thead class="table-dark">
            <tr>
                <th><i class="fas fa-ring"></i> Name</th>
                <th><i class="fas fa-layer-group"></i> Category</th>
                <th><i class="fas fa-dollar-sign"></i> Price</th>
                <th><i class="fas fa-balance-scale"></i> Weight (g)</th>
                <th><i class="fas fa-cogs"></i> Material</th>
                <th><i class="fas fa-clock"></i> Era</th>
                <th><i class="fas fa-bolt"></i> Status</th>
            </tr>
            </thead>
            <tbody>
            <% for (SellRequest req : requests) { %>
                <tr>
                    <td><%= req.getProductName() %></td>
                    <td><%= req.getCategory() %></td>
                    <td>$<%= req.getPrice() %></td>
                    <td><%= req.getWeightGrams() %></td>
                    <td><%= req.getMaterial() %></td>
                    <td><%= req.getEra() %></td>
                    <td>
                        <%
                            String s = req.getStatus();
                            if ("Pending".equalsIgnoreCase(s)) {
                        %>
                            <span class="badge bg-warning text-dark">
                                <i class="fas fa-hourglass-half"></i> Pending
                            </span>
                        <% } else if ("Approved".equalsIgnoreCase(s)) { %>
                            <span class="badge bg-success">
                                <i class="fas fa-check-circle"></i> Approved
                            </span>
                        <% } else { %>
                            <span class="badge bg-danger">
                                <i class="fas fa-times-circle"></i> Rejected
                            </span>
                        <% } %>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    <%
        }
    %>
</div>
<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
