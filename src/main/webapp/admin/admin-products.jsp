<%@ page import="com.jewels.dao.ProductDAO" %>
<%@ page import="com.jewels.model.Product" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    ProductDAO dao = new ProductDAO();
    List<Product> products = dao.getAllProducts();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Products - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #faf7f2;
            font-family: 'Poppins', sans-serif;
        }
        .card {
            transition: transform 0.3s;
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        }
        .product-img {
            height: 250px;
            object-fit: cover;
            border-radius: 15px 15px 0 0;
        }
        .card-body {
            text-align: center;
        }
        .btn-manage {
            margin: 5px;
        }
    </style>
</head>
<body>

<div class="container py-5">
    <h2 class="text-center mb-5 fw-semibold">Manage Antique Jewelry</h2>
    <div class="row g-4">
        <%
            if (products != null && !products.isEmpty()) {
                for (Product product : products) {
        %>
        <div class="col-md-4">
            <div class="card">
                <img src="<%=request.getContextPath()%>/<%=product.getPrimaryImagePath()%>" class="card-img-top product-img" alt="<%=product.getName()%> Image">
                <div class="card-body">
                    <h5 class="card-title"><%=product.getName()%></h5>
                    <p class="card-text">₹ <%=product.getPrice()%></p>
                    <a href="edit-product.jsp?id=<%=product.getId()%>" class="btn btn-warning btn-sm btn-manage">Edit</a>
                    <a href="delete-product?id=<%=product.getId()%>" class="btn btn-danger btn-sm btn-manage" onclick="return confirm('Are you sure you want to delete this product?');">Delete</a>
                </div>
            </div>
        </div>
        <%
                }
            } else {
        %>
        <div class="col-12">
            <p class="text-center text-muted">No products available to manage.</p>
        </div>
        <%
            }
        %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
