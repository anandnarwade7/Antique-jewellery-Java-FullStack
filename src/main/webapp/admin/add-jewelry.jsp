<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Jewelry | Antique Jewellery</title>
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
        
        .form-container {
            max-width: 800px;
            margin: 2rem auto;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
        }
        
        .form-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 1.5rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 0.5rem;
            text-align: center;
        }
        
        .form-label {
            color: #e8d9b5;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            margin-bottom: 0.5rem;
        }
        
        .form-control, .form-select {
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            color: #f8f3e6;
            font-family: 'Playfair Display', serif;
            padding: 0.75rem;
        }
        
        .form-control:focus, .form-select:focus {
            background: rgba(20, 15, 8, 0.7);
            border-color: #d4af37;
            color: #f8f3e6;
            box-shadow: 0 0 0 0.25rem rgba(212, 175, 55, 0.25);
        }
        
        .alert-message {
            background: rgba(25, 135, 84, 0.2);
            border: 1px solid rgba(25, 135, 84, 0.5);
            color: #d1e7dd;
            font-family: 'Playfair Display', serif;
            border-radius: 4px;
            margin-bottom: 1.5rem;
        }
        
        .submit-btn {
            background: transparent;
            border: 1px solid #d4af37;
            color: #d4af37;
            padding: 0.75rem 2rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            margin-top: 1rem;
            width: 100%;
            max-width: 250px;
        }
        
        .submit-btn:hover {
            background: rgba(212, 175, 55, 0.1);
            color: #f8e8b0;
        }
        
        .back-btn {
            background: transparent;
            border: 1px solid #6c757d;
            color: #e8d9b5;
            padding: 0.5rem 1.5rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            margin-top: 1rem;
            text-decoration: none;
            display: inline-block;
            border-radius: 4px;
        }
        
        .back-btn:hover {
            background: rgba(108, 117, 125, 0.1);
            color: #f8f3e6;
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
                        <a class="nav-link" href="${pageContext.request.contextPath}/AdminOrderServlet">
                            <i class="fas fa-receipt me-1"></i>ORDERS
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active-nav" href="${pageContext.request.contextPath}/admin/admin-products.jsp">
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

<div class="form-container">
    <h1 class="form-title"><i class="fas fa-plus-circle me-2"></i>ADD NEW JEWELRY</h1>

    <% String msg = (String) session.getAttribute("message"); if (msg != null) { %>
        <div class="alert alert-message text-center">
            <i class="fas fa-info-circle me-2"></i><%= msg %>
        </div>
        <% session.removeAttribute("message"); %>
    <% } %>

    <form action="${pageContext.request.contextPath}/admin/add-jewelry" method="post" enctype="multipart/form-data">
        <div class="mb-4">
            <label class="form-label">Jewelry Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>
        <div class="mb-4">
            <label class="form-label">Description</label>
            <textarea name="description" class="form-control" rows="4" required></textarea>
        </div>
        <div class="mb-4">
            <label class="form-label">Category</label>
            <select name="category" class="form-select" required>
                <option value="">-- Select Category --</option>
                <option value="ring">Ring</option>
                <option value="necklace">Necklace</option>
                <option value="earring">Earring</option>
                <option value="bracelet">Bracelet</option>
                <option value="brooch">Brooch</option>
            </select>
        </div>
        <div class="row">
            <div class="col-md-6 mb-4">
                <label class="form-label">Price (₹)</label>
                <input type="number" step="0.01" min="0" name="price" class="form-control" required>
            </div>
            <div class="col-md-6 mb-4">
                <label class="form-label">Weight (grams)</label>
                <input type="number" step="0.01" name="weight" class="form-control" required>
            </div>
        </div>
        <div class="row">
            <div class="col-md-6 mb-4">
                <label class="form-label">Material</label>
                <input type="text" name="material" class="form-control" required>
            </div>
            <div class="col-md-6 mb-4">
                <label class="form-label">Era</label>
                <input type="text" name="era" class="form-control" required>
            </div>
        </div>
        <div class="mb-4">
            <label class="form-label">Stock Quantity</label>
            <input type="number" min="0" name="stock_quantity" class="form-control" required>
        </div>
        <div class="mb-4">
            <label class="form-label">Image</label>
            <input type="file" name="image_path" class="form-control" accept="image/*" required>
        </div>
        <div class="text-center">
            <button type="submit" class="submit-btn">
                <i class="fas fa-plus-circle me-2"></i>ADD JEWELRY
            </button>
        </div>
    </form>
    
    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/admin/admin-products.jsp" class="back-btn">
            <i class="fas fa-arrow-left me-2"></i>BACK TO INVENTORY
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>