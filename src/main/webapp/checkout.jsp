<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="com.jewels.model.CartItem" %>

<html>
<head>
    <title>Checkout | Antique Jewellery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
        body {
            background: #1a120b;
            color: #f8f3e6;
            font-family: 'Playfair Display', serif;
        }
        
        .checkout-container {
            max-width: 1200px;
            margin: 3rem auto;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
        }
        
        .checkout-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 2rem;
            font-weight: 400;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 1rem;
        }
        
        .checkout-title i {
            margin-right: 15px;
        }
        
        .checkout-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-bottom: 2rem;
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 8px;
            overflow: hidden;
        }
        
        .checkout-table thead {
            background: rgba(212, 175, 55, 0.1);
            font-family: 'Cinzel', serif;
        }
        
        .checkout-table th {
            padding: 1.2rem;
            text-align: center;
            color: #d4af37;
            letter-spacing: 1px;
            font-weight: 400;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            text-transform: uppercase;
        }
        
        .checkout-table td {
            padding: 1.5rem;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid rgba(212, 175, 55, 0.1);
        }
        
        .product-name {
            font-weight: 500;
            color: #f8f3e6;
        }
        
        .product-price {
            color: #e8d9b5;
        }
        
        .grand-total {
            font-family: 'Cinzel', serif;
            font-size: 1.8rem;
            color: #d4af37;
            letter-spacing: 1px;
            padding: 1.5rem 0;
            border-top: 1px solid rgba(212, 175, 55, 0.3);
        }
        
        .payment-section {
            text-align: center;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 8px;
            margin-top: 2rem;
        }
        
        .payment-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            margin-bottom: 1.5rem;
            letter-spacing: 1px;
        }
        
        .qr-code {
            width: 200px;
            border: 2px solid #d4af37;
            border-radius: 8px;
            padding: 10px;
            background: white;
            margin: 0 auto 1.5rem;
        }
        
        .payment-note {
            color: #e8d9b5;
            margin-bottom: 2rem;
            font-style: italic;
        }
        
        .confirm-btn {
            background: #d4af37;
            color: #1a120b;
            border: none;
            padding: 1rem 2.5rem;
            font-family: 'Cinzel', serif;
            letter-spacing: 1.5px;
            font-weight: 500;
            border-radius: 4px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            box-shadow: 0 4px 15px rgba(212, 175, 55, 0.3);
        }
        
        .confirm-btn:hover {
            background: #c9a227;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(212, 175, 55, 0.4);
        }
        
        .empty-cart {
            text-align: center;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.5);
            border-radius: 8px;
            border: 1px solid rgba(212, 175, 55, 0.3);
        }
        
        .empty-cart i {
            font-size: 2rem;
            color: #d4af37;
            margin-bottom: 1rem;
        }
        
        .shop-link {
            color: #d4af37;
            text-decoration: none;
            border-bottom: 1px dashed #d4af37;
            transition: all 0.3s ease;
        }
        
        .shop-link:hover {
            color: #f8f3e6;
            border-bottom-color: #f8f3e6;
        }
    </style>
</head>
<body>


<div class="checkout-container">
    <h1 class="checkout-title"><i class="fas fa-credit-card"></i>Checkout</h1>

    <form action="place-order" method="post">
        <table class="checkout-table">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
            <%
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                BigDecimal grandTotal = BigDecimal.ZERO;
                if (cart != null && !cart.isEmpty()) {
                    for (CartItem item : cart) {
                        grandTotal = grandTotal.add(item.getTotalPrice());
            %>
                <tr>
                    <td class="product-name"><%= item.getName() %></td>
                    <td class="product-price"><i class="fas fa-rupee-sign"></i> <%= item.getPrice() %></td>
                    <td><%= item.getQuantity() %></td>
                    <td class="product-price"><i class="fas fa-rupee-sign"></i> <%= item.getTotalPrice() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="4">
                        <div class="empty-cart">
                            <i class="fas fa-info-circle"></i>
                            <h4>Your cart is empty!</h4>
                            <a href="product-list.jsp" class="shop-link">Continue Shopping</a>
                        </div>
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <% if (cart != null && !cart.isEmpty()) { %>
            <div class="grand-total text-end">
                Grand Total: <i class="fas fa-rupee-sign"></i> <%= grandTotal %>
            </div>

            <div class="payment-section">
                <h3 class="payment-title">Scan to Pay</h3>
                <img src="images/vaibhavScanner.jpg" alt="UPI Payment QR" class="qr-code" />
                <p class="payment-note">Scan the QR code using any UPI app and click 'Confirm Payment' once done.</p>

                <button type="submit" class="confirm-btn">
                    <i class="fas fa-check-circle me-2"></i>Confirm Payment & Place Order
                </button>
            </div>
        <% } %>
    </form>
</div>

<jsp:include page="footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>