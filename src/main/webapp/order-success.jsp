<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Order Confirmation | Antique Jewellery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
        body {
            background: #1a120b;
            color: #f8f3e6;
            font-family: 'Playfair Display', serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .confirmation-container {
            max-width: 800px;
            margin: 5rem auto;
            padding: 3rem;
            background: rgba(20, 15, 8, 0.7);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 10px;
            box-shadow: 0 0 30px rgba(212, 175, 55, 0.1);
            text-align: center;
            flex: 1;
        }
        
        .confirmation-icon {
            font-size: 5rem;
            color: #28a745;
            margin-bottom: 2rem;
            animation: pulse 1.5s infinite;
        }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }
        
        .confirmation-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            letter-spacing: 1.5px;
            margin-bottom: 1.5rem;
            font-size: 2.5rem;
        }
        
        .confirmation-message {
            font-size: 1.2rem;
            color: #e8d9b5;
            margin-bottom: 2.5rem;
            line-height: 1.6;
        }
        
        .continue-btn {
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
            text-decoration: none;
            display: inline-block;
            margin-top: 1rem;
        }
        
        .continue-btn:hover {
            background: #c9a227;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(212, 175, 55, 0.4);
            color: #1a120b;
        }
        
        .order-details {
            margin-top: 3rem;
            padding: 2rem;
            background: rgba(20, 15, 8, 0.5);
            border: 1px solid rgba(212, 175, 55, 0.2);
            border-radius: 8px;
            text-align: left;
        }
        
        .order-details-title {
            font-family: 'Cinzel', serif;
            color: #d4af37;
            margin-bottom: 1.5rem;
            letter-spacing: 1px;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
            padding-bottom: 0.5rem;
        }
        
        .order-number {
            font-weight: 500;
            color: #f8f3e6;
            margin-bottom: 1rem;
        }
        
        .confirmation-note {
            font-style: italic;
            color: #e8d9b5;
            margin-top: 2rem;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>


<div class="confirmation-container">
    <div class="confirmation-icon">
        <i class="fas fa-check-circle"></i>
    </div>
    
    <h1 class="confirmation-title">ORDER CONFIRMED</h1>
    
    <p class="confirmation-message">
        Thank you for your purchase! Your order has been placed successfully.<br>
        We're preparing your antique jewellery with the utmost care.
    </p>
    
    <div class="order-details">
        <h3 class="order-details-title"><i class="fas fa-receipt"></i> ORDER DETAILS</h3>
        <p class="order-number"><strong>Order Number:</strong> #${not empty orderId ? orderId : '------'}</p>
        <p>You'll receive a confirmation email with all the details shortly.</p>
    </div>
    
    <p class="confirmation-note">
        For any inquiries, please contact our customer support at support@antiquejewellery.com
    </p>
    
    <a href="products" class="continue-btn">
        <i class="fas fa-gem"></i> CONTINUE SHOPPING
    </a>
</div>

<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>