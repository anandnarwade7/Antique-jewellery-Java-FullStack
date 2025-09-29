<%@ page import="com.jewels.model.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="/header.jsp" />

<style>
    @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
    
    .product-container {
        max-width: 1200px;
        margin: 3rem auto;
        padding: 2rem;
        display: flex;
        flex-wrap: wrap;
        gap: 3rem;
        position: relative;
        z-index: 1;
        color: #f8f3e6;
    }
    
    .product-image-container {
        flex: 1;
        min-width: 300px;
        position: relative;
    }
    
    .product-image {
        width: 70%;
        height: auto;
        border-radius: 8px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        border: 1px solid rgba(212, 175, 55, 0.3);
        transition: transform 0.3s ease;
    }
    
    .product-image:hover {
        transform: scale(1.02);
    }
    
    .product-details {
        flex: 1;
        min-width: 300px;
        padding: 1rem;
    }
    
    .product-title {
        font-family: 'Cinzel', serif;
        font-size: 2.5rem;
        margin-bottom: 1rem;
        color: red;
        letter-spacing: 1.5px;
        font-weight: 400;
    }
    
    .product-meta {
        font-family: 'Playfair Display', serif;
        font-size: 1.1rem;
        color: red;
        margin-bottom: 2rem;
        letter-spacing: 0.5px;
    }
    
    .product-price {
        font-family: 'Cinzel', serif;
        font-size: 1.8rem;
        color: red;
        margin-bottom: 2rem;
    }
    
    .product-description {
        font-family: 'Playfair Display', serif;
        line-height: 1.8;
        margin-bottom: 2rem;
        font-size: 1.1rem;
        color: red;
    }
    
    .stock-badge {
        display: inline-block;
        padding: 0.5rem 1rem;
        border-radius: 4px;
        font-family: 'Cinzel', serif;
        letter-spacing: 1px;
        margin-bottom: 2rem;
    }
    
    .in-stock {
        background-color: #AC7225
        border: 1px solid red;
        color: green;
    }
    
    .out-of-stock {
        background-color: rgba(220, 53, 69, 0.2);
        border: 1px solid #dc3545;
        color: #dc3545;
    }
    
    .add-to-cart-btn {
        background: transparent;
        border: 1px solid #d4af37;
        color: #d4af37;
        padding: 0.8rem 2.5rem;
        font-family: 'Cinzel', serif;
        letter-spacing: 1.5px;
        text-transform: uppercase;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.3s ease;
        position: relative;
        overflow: hidden;
    }
    
    .add-to-cart-btn:disabled {
        opacity: 0.6;
        cursor: not-allowed;
        border-color: #6c757d;
        color: #6c757d;
    }
    
    .product-not-found {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 50vh;
        position: relative;
        z-index: 1;
    }
    
    .error-message {
        font-family: 'Cinzel', serif;
        font-size: 2rem;
        color: #d4af37;
        letter-spacing: 2px;
    }
    
   
</style>

<%
    Product product = (Product) request.getAttribute("product");
    if (product == null) {
%>
    <div class="product-not-found">
        <div class="error-message">Product not found</div>
    </div>
<%
    } else {
%>

<div class="product-container">
    <div class="product-image-container">
        <img src="${pageContext.request.contextPath}/${product.primaryImagePath}" 
             class="product-image" 
             alt="${product.name}">
    </div>
    
    <div class="product-details">
        <h1 class="product-title">${product.name}</h1>
        <div class="product-meta">${product.material} • ${product.era}</div>
        <div class="product-price">$${product.price}</div>
        
        <p class="product-description">
            <%= product.getDescription() %>
        </p>
        
        <div class="stock-badge <%= product.getStockQuantity() > 0 ? "in-stock" : "out-of-stock" %>">
            <%= product.getStockQuantity() > 0 ? "IN STOCK" : "SOLD OUT" %>
        </div>
        
        <form action="cart" method="post">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="productId" value="${product.id}">
            <input type="hidden" name="name" value="${product.name}">
            <input type="hidden" name="price" value="${product.price}">
            <input type="hidden" name="imageUrl" value="${product.primaryImagePath}">
            <button type="submit" class="add-to-cart-btn" 
                    <%= product.getStockQuantity() <= 0 ? "disabled" : "" %>>
                <%= product.getStockQuantity() <= 0 ? "OUT OF STOCK" : "ADD TO CART" %>
            </button>
        </form>
    </div>
</div>

<% } %>

<!-- Enhanced Success Modal with Yellow/Gold Theme -->


<jsp:include page="/footer.jsp" />

