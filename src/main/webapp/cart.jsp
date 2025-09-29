<%@ page import="java.util.List" %>
<%@ page import="com.jewels.model.CartItem" %>
<%@ page session="true" %>
<%@ include file="header.jsp" %>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
    
    .cart-container {
        max-width: 1200px;
        margin: 3rem auto;
        padding: 2rem;
        color: #fff;
        position: relative;
        z-index: 1;
        background: rgba(10, 8, 5, 0.8);
        border-radius: 10px;
        box-shadow: 0 0 30px rgba(212, 175, 55, 0.2);
    }
    
    .cart-title {
        font-family: 'Cinzel', serif;
        color: #ffd700;
        letter-spacing: 2px;
        margin-bottom: 2rem;
        font-weight: 500;
        font-size: 2.2rem;
        text-align: center;
        text-shadow: 0 2px 4px rgba(0,0,0,0.3);
    }
    
    .cart-title i {
        margin-right: 15px;
        color: #ffd700;
    }
    
    .cart-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
        margin-bottom: 2rem;
        background: rgba(20, 15, 8, 0.7);
        border: 1px solid #ffd700;
        border-radius: 8px;
        overflow: hidden;
    }
    
    .cart-table thead {
        background: linear-gradient(to right, #3a2e1a, #5d4b2a);
        font-family: 'Cinzel', serif;
    }
    
    .cart-table th {
        padding: 1.2rem;
        text-align: center;
        color: #ffd700;
        letter-spacing: 1px;
        font-weight: 500;
        border-bottom: 2px solid #ffd700;
        text-transform: uppercase;
    }
    
    .cart-table td {
        padding: 1.5rem;
        text-align: center;
        vertical-align: middle;
        border-bottom: 1px solid rgba(255, 215, 0, 0.2);
        font-family: 'Playfair Display', serif;
    }
    
    .product-image {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 4px;
        border: 2px solid #ffd700;
        box-shadow: 0 2px 8px rgba(0,0,0,0.2);
    }
    
    .product-name {
        font-weight: 600;
        color: #fff;
        letter-spacing: 0.5px;
        font-size: 1.1rem;
    }
    
    .product-price {
        color: #ffd700;
        font-weight: 500;
        font-size: 1.1rem;
    }
    
    .quantity-input {
        width: 60px;
        background: rgba(255, 255, 255, 0.1);
        border: 2px solid #ffd700;
        color: #fff;
        text-align: center;
        padding: 0.5rem;
        border-radius: 4px;
        font-weight: 500;
    }
    
    .update-btn {
        background: linear-gradient(to right, #28a745, #2ecc71);
        border: none;
        color: white;
        padding: 0.5rem 1.2rem;
        margin-left: 0.8rem;
        border-radius: 4px;
        font-family: 'Cinzel', serif;
        letter-spacing: 0.5px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }
    
    .update-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.3);
        background: linear-gradient(to right, #2ecc71, #28a745);
    }
    
    .remove-btn {
        background: linear-gradient(to right, #dc3545, #e74c3c);
        border: none;
        color: white;
        padding: 0.5rem 1.2rem;
        border-radius: 4px;
        font-family: 'Cinzel', serif;
        letter-spacing: 0.5px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }
    
    .remove-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.3);
        background: linear-gradient(to right, #e74c3c, #dc3545);
    }
    
    .cart-summary {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 1.5rem 2rem;
        background: linear-gradient(to right, #3a2e1a, #5d4b2a);
        border: 2px solid #ffd700;
        border-radius: 8px;
        margin-top: 2rem;
    }
    
    .total-amount {
        font-family: 'Cinzel', serif;
        font-size: 1.8rem;
        color: #ffd700;
        text-shadow: 0 2px 4px rgba(0,0,0,0.3);
    }
    
    .total-amount i {
        margin-right: 10px;
    }
    
    .checkout-btn {
        background: linear-gradient(to right, #ffd700, #f1c40f);
        color: #1a120b;
        border: none;
        padding: 0.8rem 2.5rem;
        font-family: 'Cinzel', serif;
        letter-spacing: 1.5px;
        font-weight: 600;
        border-radius: 4px;
        transition: all 0.3s ease;
        text-transform: uppercase;
        box-shadow: 0 4px 10px rgba(255, 215, 0, 0.3);
        cursor: pointer;
    }
    
    .checkout-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 15px rgba(255, 215, 0, 0.5);
        background: linear-gradient(to right, #f1c40f, #ffd700);
    }
    
    .checkout-btn i {
        margin-right: 10px;
    }
    
    /* Responsive adjustments */
    @media (max-width: 768px) {
        .cart-table {
            display: block;
            overflow-x: auto;
        }
        
        .cart-summary {
            flex-direction: column;
            gap: 1.5rem;
        }
    }
</style>

<div class="cart-container">
    <h1 class="cart-title"><i class="fas fa-shopping-cart"></i>MY CART</h1>

    <%
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        double total = 0;
        if (cart == null || cart.isEmpty()) {
    %>
        <div class="empty-cart">
            <i class="fas fa-info-circle fa-3x" style="color:#ffd700; margin-bottom:1rem;"></i>
            <h3 style="color:#ffd700; font-family:'Cinzel', serif;">YOUR CART IS EMPTY</h3>
            <p style="color:#e8d9b5; font-family:'Playfair Display', serif;">Discover our exquisite collection of antique jewellery</p>
            <a href="product-list.jsp" style="
                display: inline-block;
                margin-top: 1rem;
                padding: 0.7rem 1.8rem;
                background: linear-gradient(to right, #ffd700, #f1c40f);
                color: #1a120b;
                font-family: 'Cinzel', serif;
                text-decoration: none;
                border-radius: 4px;
                font-weight: 600;
                letter-spacing: 1px;
                box-shadow: 0 4px 8px rgba(255, 215, 0, 0.3);
                transition: all 0.3s ease;
            ">SHOP NOW</a>
        </div>
    <% } else { %>
        <table class="cart-table">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Image</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% for (CartItem item : cart) {
                       double subTotal = item.getPrice() * item.getQuantity();
                       total += subTotal;
                %>
                    <tr>
                        <td class="product-name"><%= item.getName() %></td>
                        <td>
                            <img src="<%= item.getImageUrl() %>" class="product-image" alt="<%= item.getName() %>">
                        </td>
                        <td class="product-price">R$<%= String.format("%.2f", item.getPrice()) %></td>
                        <td>
                            <div style="display: flex; justify-content: center; align-items: center;">
                                <form action="cart" method="post" style="display: flex; align-items: center;">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="productId" value="<%= item.getProductId() %>">
                                    <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" class="quantity-input">
                                    <button type="submit" class="update-btn">
                                        <i class="fas fa-sync-alt"></i> UPDATE
                                    </button>
                                </form>
                            </div>
                        </td>
                        <td class="product-price">R$<%= String.format("%.2f", subTotal) %></td>
                        <td>
                            <form action="cart" method="post">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="productId" value="<%= item.getProductId() %>">
                                <button type="submit" class="remove-btn">
                                    <i class="fas fa-trash-alt"></i> REMOVE
                                </button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>

        <div class="cart-summary">
            <div class="total-amount">
                <i class="fas fa-rupee-sign"></i>TOTAL: R$<%= String.format("%.2f", total) %>
            </div>
            <a href="checkout.jsp" class="checkout-btn">
                <i class="fas fa-credit-card"></i>PROCEED TO CHECKOUT
            </a>
        </div>
    <% } %>
</div>

<%@ include file="footer.jsp" %>