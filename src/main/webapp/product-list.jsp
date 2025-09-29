<%@ page import="com.jewels.model.Product, java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Antique Jewellery - Collections</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&family=Montserrat:wght@300;400;600&display=swap');
        
        body {
            font-family: 'Cinzel', 'Playfair Display', serif;
            margin: 0;
            padding: 0;
            background: url('${pageContext.request.contextPath}/images/Vintage.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #f8f3e6;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        .content-overlay {
            background: rgba(20, 15, 8, 0.85);
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 0;
            backdrop-filter: blur(1px);
        }

        /* Hero Banner */
        .hero-banner {
            height: 400px;
            background: url('${pageContext.request.contextPath}/images/banner.jpg') no-repeat center center/cover;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 2rem 0;
        }

        .hero-banner .overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(20, 15, 8, 0.6);
            z-index: 1;
        }

        .hero-title {
            position: relative;
            z-index: 2;
            font-size: 3.5rem;
            color: #d4af37;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
            letter-spacing: 3px;
            text-align: center;
            padding: 0 2rem;
        }

        /* Product Container */
        .product-container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
            padding: 2rem 0;
        }

        .page-title {
            font-size: 2.5rem;
            color: #d4af37;
            text-align: center;
            margin-bottom: 3rem;
            letter-spacing: 3px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.7);
            position: relative;
            display: inline-block;
            align-self: center;
        }

        .page-title::after {
            content: '';
            position: absolute;
            width: 50%;
            height: 2px;
            bottom: -10px;
            left: 25%;
            background: linear-gradient(90deg, transparent, #d4af37, transparent);
        }

        .product-grid {
            display: grid;
            grid-template-columns: 250px 1fr;
            gap: 2rem;
        }

        /* Filters */
        .filters-card {
            background: rgba(40, 35, 25, 0.7);
            border-radius: 8px;
            padding: 1.5rem;
            backdrop-filter: blur(5px);
            height: fit-content;
            position: sticky;
            top: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            border-top: 3px solid #d4af37;
        }

        .filter-title {
            color: #d4af37;
            font-size: 1.2rem;
            margin-bottom: 1rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 0.5rem;
            font-family: 'Montserrat', sans-serif;
            font-weight: 400;
        }

        .filter-list {
            list-style: none;
            padding: 0;
        }

        .filter-list a {
            color: #e8d9b5;
            text-decoration: none;
            display: block;
            padding: 0.5rem 0;
            transition: color 0.3s ease;
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
            position: relative;
            padding-left: 1rem;
        }

        .filter-list a::before {
            content: '›';
            position: absolute;
            left: 0;
            color: #d4af37;
            opacity: 0;
            transition: all 0.3s ease;
        }

        .filter-list a:hover {
            color: #d4af37;
            padding-left: 1.5rem;
        }

        .filter-list a:hover::before {
            opacity: 1;
            left: 0.3rem;
        }

        .search-form {
            margin-top: 1.5rem;
        }

        .search-input {
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            color: #e8d9b5;
            padding: 0.7rem 1rem;
            width: 100%;
            font-family: 'Montserrat', sans-serif;
            border-radius: 3px;
            transition: all 0.3s ease;
        }

        .search-input:focus {
            outline: none;
            border-color: #d4af37;
            box-shadow: 0 0 10px rgba(212, 175, 55, 0.2);
        }

        .search-input::placeholder {
            color: rgba(232, 217, 181, 0.6);
            font-family: 'Montserrat', sans-serif;
        }

        .search-button {
            background: rgba(212, 175, 55, 0.2);
            border: 1px solid #d4af37;
            color: #d4af37;
            padding: 0.7rem 1rem;
            margin-top: 0.8rem;
            width: 100%;
            cursor: pointer;
            transition: all 0.3s ease;
            font-family: 'Montserrat', sans-serif;
            border-radius: 3px;
            letter-spacing: 1px;
        }

        .search-button:hover {
            background: rgba(212, 175, 55, 0.4);
        }

        /* Products Grid */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 2rem;
        }

        .product-card {
            background: rgba(40, 35, 25, 0.7);
            border-radius: 8px;
            overflow: hidden;
            transition: all 0.4s ease;
            backdrop-filter: blur(5px);
            position: relative;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            border-top: 3px solid #d4af37;
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.4);
        }

        .product-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.05), transparent);
            transform: translateX(-100%);
            transition: 0.6s;
        }

        .product-card:hover::before {
            transform: translateX(100%);
        }

        .product-image-container {
            position: relative;
            overflow: hidden;
        }

        .product-image {
            height: 300px;
            width: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .product-card:hover .product-image {
            transform: scale(1.05);
        }

        .product-badge {
            position: absolute;
            top: 10px;
            left: 10px;
            background: rgba(180, 0, 0, 0.8);
            color: white;
            padding: 0.3rem 0.8rem;
            border-radius: 3px;
            font-size: 0.8rem;
            font-family: 'Montserrat', sans-serif;
            z-index: 2;
        }

        .product-body {
            padding: 1.5rem;
        }

        .product-title {
            font-size: 1.2rem;
            color: #f8f3e6;
            margin-bottom: 0.5rem;
            letter-spacing: 1px;
        }

        .product-meta {
            color: #d4af37;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
        }

        .product-description {
            color: #e8d9b5;
            font-size: 0.9rem;
            margin-bottom: 1rem;
            line-height: 1.5;
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
        }

        .product-price {
            font-size: 1.5rem;
            color: #d4af37;
            margin-bottom: 1.5rem;
            font-weight: 700;
        }

        .product-actions {
            display: flex;
            justify-content: space-between;
            gap: 1rem;
        }

        .view-button, .cart-button {
            padding: 0.7rem 1rem;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            font-family: 'Montserrat', sans-serif;
            letter-spacing: 1px;
            border-radius: 3px;
            flex: 1;
            text-align: center;
            text-decoration: none;
        }

        .view-button {
            background: transparent;
            border: 1px solid #d4af37;
            color: #d4af37;
        }

        .view-button:hover {
            background: rgba(212, 175, 55, 0.2);
        }

        .cart-button {
            background: rgba(212, 175, 55, 0.4);
            border: 1px solid #d4af37;
            color: #f8f3e6;
        }

        .cart-button:hover {
            background: rgba(212, 175, 55, 0.6);
        }

        .cart-button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            background: rgba(100, 100, 100, 0.4);
            border-color: rgba(100, 100, 100, 0.6);
        }

        .no-products {
            grid-column: 1 / -1;
            text-align: center;
            color: #e8d9b5;
            padding: 2rem;
            background: rgba(40, 35, 25, 0.7);
            border-radius: 8px;
            border-top: 3px solid #d4af37;
        }

        .no-products h3 {
            color: #d4af37;
            margin-bottom: 1rem;
        }

        .no-products p {
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
        }

        /* Gold particle effects */
        .gold-particle {
            position: absolute;
            background-color: #d4af37;
            border-radius: 50%;
            pointer-events: none;
            z-index: 0;
        }
    </style>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body>
    <div class="content-overlay"></div>
    
    <!-- Gold particles will be added here by JavaScript -->
    
    <jsp:include page="/header.jsp"/>

    <!-- Hero Banner -->
    <div class="hero-banner">
        <div class="overlay"></div>
        <h1 class="hero-title">
            <%= request.getAttribute("category") != null ? request.getAttribute("category") + " Collection"
                : request.getAttribute("searchQuery") != null ? "Search Results" 
                : "Our Timeless Collection" %>
        </h1>
    </div>

    <!-- Product Listing -->
    <div class="product-container">
        <h1 class="page-title">
            <%= request.getAttribute("category") != null ? request.getAttribute("category") + " Collection"
                : request.getAttribute("searchQuery") != null ? "Search Results for \"" + request.getAttribute("searchQuery") + "\""
                : "Our Entire Collection" %>
        </h1>

        <div class="product-grid">
            <!-- Filter Sidebar -->
            <div class="filters-card">
                <h3 class="filter-title">Categories</h3>
                <ul class="filter-list">
                    <li><a href="<%= request.getContextPath() %>/products?action=category&name=ring">Rings</a></li>
                    <li><a href="<%= request.getContextPath() %>/products?action=category&name=necklace">Necklaces</a></li>
                    <li><a href="<%= request.getContextPath() %>/products?action=category&name=earring">Earrings</a></li>
                    <li><a href="<%= request.getContextPath() %>/products?action=category&name=bracelet">Bracelets</a></li>
                    <li><a href="<%= request.getContextPath() %>/products?action=category&name=brooch">Brooches</a></li>
                </ul>
                
                <div class="search-form">
                    <h3 class="filter-title">Search</h3>
                    <form action="<%= request.getContextPath() %>/products" method="get">
                        <input type="hidden" name="action" value="search">
                        <input type="text" name="query" class="search-input" placeholder="Search products..." required>
                        <button type="submit" class="search-button">Search</button>
                    </form>
                </div>
            </div>

            <!-- Product Grid -->
            <div class="products-grid">
                <%
                    List<Product> products = (List<Product>) request.getAttribute("products");
                    if (products != null && !products.isEmpty()) {
                        for (Product product : products) {
                %>
                <div class="product-card">
                    <div class="product-image-container">
                        <img src="<%= request.getContextPath() + "/" + product.getPrimaryImagePath() %>"
                             class="product-image" alt="<%= product.getName() %>">
                        <% if (product.getStockQuantity() <= 0) { %>
                            <div class="product-badge">Sold Out</div>
                        <% } %>
                    </div>
                    <div class="product-body">
                        <h3 class="product-title"><%= product.getName() %></h3>
                        <p class="product-meta">
                            <%= product.getMaterial() %> • <%= product.getEra() %>
                        </p>
                        <p class="product-description">
                            <%= product.getDescription().length() > 100
                                ? product.getDescription().substring(0, 100) + "..."
                                : product.getDescription() %>
                        </p>
                        <p class="product-price">₹<%= product.getPrice() %></p>
                        <div class="product-actions">
                            <a href="<%= request.getContextPath() %>/products?action=detail&id=<%= product.getId() %>"
                               class="view-button">View Details</a>
                            <form action="cart" method="post" class="d-inline">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="<%= product.getId() %>">
                                <input type="hidden" name="name" value="<%= product.getName() %>">
                                <input type="hidden" name="price" value="<%= product.getPrice() %>">
                                <input type="hidden" name="imageUrl" value="<%= request.getContextPath() + "/" + product.getPrimaryImagePath() %>">
                                <button type="submit" class="cart-button" <%= product.getStockQuantity() <= 0 ? "disabled" : "" %>>
                                    <%= product.getStockQuantity() <= 0 ? "Out of Stock" : "Add to Cart" %>
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <div class="no-products">
                    <h3>No products found</h3>
                    <p>We couldn't find any products matching your criteria.</p>
                </div>
                <% } %>
            </div>
        </div>
    </div>

    <jsp:include page="/footer.jsp"/>

    <script>
        // Create gold particles
        function createParticles() {
            const particles = [];
            const particleCount = 30;
            
            for (let i = 0; i < particleCount; i++) {
                const particle = document.createElement('div');
                particle.classList.add('gold-particle');
                
                // Random properties
                const size = Math.random() * 4 + 1;
                const posX = Math.random() * window.innerWidth;
                const posY = Math.random() * window.innerHeight;
                const opacity = Math.random() * 0.5 + 0.1;
                const animationDuration = Math.random() * 10 + 10;
                
                // Apply properties
                particle.style.width = `${size}px`;
                particle.style.height = `${size}px`;
                particle.style.left = `${posX}px`;
                particle.style.top = `${posY}px`;
                particle.style.opacity = opacity;
                particle.style.animation = `float ${animationDuration}s infinite ease-in-out`;
                
                document.body.appendChild(particle);
                particles.push(particle);
            }
            
            // Animation for particles
            const style = document.createElement('style');
            style.textContent = `
                @keyframes float {
                    0%, 100% { transform: translateY(0) translateX(0); }
                    25% { transform: translateY(-20px) translateX(10px); }
                    50% { transform: translateY(0) translateX(20px); }
                    75% { transform: translateY(20px) translateX(10px); }
                }
            `;
            document.head.appendChild(style);
        }

        // Initialize when page loads
        window.addEventListener('load', function() {
            createParticles();
        });
    </script>
</body>
</html>