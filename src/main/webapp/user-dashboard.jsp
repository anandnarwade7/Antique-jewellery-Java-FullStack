<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.jewels.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Antique Jewellery - Dashboard</title>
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

        /* New Navbar Design */
        header {
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
            z-index: 1;
            background: rgba(20, 15, 8, 0.9);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.3);
            border-bottom: 1px solid rgba(212, 175, 55, 0.2);
        }

        .brand-container {
            display: flex;
            flex-direction: column;
        }

        .typewriter-text {
            font-family: 'Montserrat', sans-serif;
            font-size: 0.9rem;
            color: #d4af37;
            letter-spacing: 3px;
            margin-bottom: 0.3rem;
            height: 1rem;
        }

        .brand {
            font-size: 1.8rem;
            color: #f8f3e6;
            text-decoration: none;
            letter-spacing: 5px;
            font-weight: 700;
            position: relative;
            display: inline-block;
        }

        .brand::after {
            content: '';
            position: absolute;
            width: 100%;
            transform: scaleX(0);
            height: 2px;
            bottom: -5px;
            left: 0;
            background-color: #d4af37;
            transform-origin: bottom right;
            transition: transform 0.5s ease-out;
        }

        .brand:hover::after {
            transform: scaleX(1);
            transform-origin: bottom left;
        }

        .user-nav {
            display: flex;
            align-items: center;
            gap: 1.5rem;
        }

        .user-greeting {
            color: #e8d9b5;
            font-size: 1rem;
            letter-spacing: 1px;
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
        }

        .nav-button {
            padding: 0.7rem 1.5rem;
            background: transparent;
            border: 1px solid rgba(212, 175, 55, 0.5);
            color: #e8d9b5;
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.4s ease;
            text-decoration: none;
            font-weight: 400;
            letter-spacing: 1.5px;
            position: relative;
            text-transform: uppercase;
            font-family: 'Montserrat', sans-serif;
            border-radius: 3px;
            overflow: hidden;
        }

        .nav-button::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(212, 175, 55, 0.2), transparent);
            transition: 0.5s;
        }

        .nav-button:hover {
            color: #d4af37;
            border-color: #d4af37;
            box-shadow: 0 0 10px rgba(212, 175, 55, 0.3);
        }

        .nav-button:hover::before {
            left: 100%;
        }

        /* Carousel Styles */
        .carousel-container {
            width: 100%;
            height: 70vh;
            position: relative;
            overflow: hidden;
            margin-bottom: 3rem;
        }

        .carousel-slide {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            opacity: 0;
            transition: opacity 1.5s ease-in-out;
            background-size: cover;
            background-position: center;
        }

        .carousel-slide.active {
            opacity: 1;
        }

        .carousel-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(20, 15, 8, 0.5);
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .carousel-content {
            max-width: 800px;
            padding: 2rem;
        }

        .carousel-title {
            font-size: 3.5rem;
            color: #d4af37;
            margin-bottom: 1.5rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.7);
            letter-spacing: 3px;
        }

        .carousel-text {
            font-size: 1.3rem;
            color: #f8f3e6;
            margin-bottom: 2rem;
            line-height: 1.6;
        }

        .carousel-btn {
            padding: 1rem 2.5rem;
            background: transparent;
            border: 1px solid #d4af37;
            color: #d4af37;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.4s ease;
            text-decoration: none;
            font-weight: 500;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            position: relative;
            overflow: hidden;
        }

        .carousel-btn:hover {
            background: rgba(212, 175, 55, 0.2);
        }

        main {
            flex: 1;
            display: flex;
            flex-direction: column;
            padding: 2rem;
            position: relative;
            z-index: 1;
        }

        .dashboard-title {
            font-size: 2.5rem;
            margin-bottom: 2rem;
            font-weight: 400;
            letter-spacing: 3px;
            color: #f8f3e6;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
            text-align: center;
            margin-top: 1rem;
            position: relative;
            display: inline-block;
            align-self: center;
        }

        .dashboard-title::after {
            content: '';
            position: absolute;
            width: 50%;
            height: 2px;
            bottom: -10px;
            left: 25%;
            background: linear-gradient(90deg, transparent, #d4af37, transparent);
        }

        /* Updated Dashboard Grid with New Card Designs */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin: 0 auto;
            width: 90%;
            max-width: 1200px;
        }

        .dashboard-card {
            background: rgba(40, 35, 25, 0.7);
            border-radius: 8px;
            padding: 2rem;
            text-align: center;
            transition: all 0.4s ease;
            backdrop-filter: blur(5px);
            height: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
            border: none;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        /* Individual Card Designs */
        .dashboard-card:nth-child(1) {
            background: linear-gradient(135deg, rgba(40, 35, 25, 0.7), rgba(70, 60, 40, 0.7));
            border-top: 3px solid #d4af37;
        }

        .dashboard-card:nth-child(2) {
            background: linear-gradient(135deg, rgba(25, 30, 40, 0.7), rgba(45, 50, 70, 0.7));
            border-top: 3px solid #a78bfa;
        }

        .dashboard-card:nth-child(3) {
            background: linear-gradient(135deg, rgba(40, 25, 30, 0.7), rgba(70, 40, 50, 0.7));
            border-top: 3px solid #f472b6;
        }

        .dashboard-card::before {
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

        .dashboard-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.4);
        }

        .dashboard-card:hover::before {
            transform: translateX(100%);
        }

        .card-icon {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            transition: all 0.4s ease;
        }

        .dashboard-card:nth-child(1) .card-icon {
            color: #d4af37;
        }

        .dashboard-card:nth-child(2) .card-icon {
            color: #a78bfa;
        }

        .dashboard-card:nth-child(3) .card-icon {
            color: #f472b6;
        }

        .card-title {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #f8f3e6;
            letter-spacing: 1px;
            position: relative;
            display: inline-block;
        }

        .card-title::after {
            content: '';
            position: absolute;
            width: 50%;
            height: 1px;
            bottom: -8px;
            left: 25%;
            background: rgba(248, 243, 230, 0.3);
        }

        .card-text {
            font-size: 1rem;
            margin-bottom: 2rem;
            color: #e8d9b5;
            line-height: 1.6;
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
        }

        .card-button {
            padding: 0.8rem 2rem;
            background: transparent;
            border: 1px solid;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.4s ease;
            text-decoration: none;
            font-weight: 500;
            letter-spacing: 1px;
            text-transform: uppercase;
            font-family: 'Montserrat', sans-serif;
            border-radius: 3px;
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

        .dashboard-card:nth-child(1) .card-button {
            border-color: #d4af37;
            color: #d4af37;
        }

        .dashboard-card:nth-child(2) .card-button {
            border-color: #a78bfa;
            color: #a78bfa;
        }

        .dashboard-card:nth-child(3) .card-button {
            border-color: #f472b6;
            color: #f472b6;
        }

        .card-button::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 0;
            height: 100%;
            z-index: -1;
            transition: width 0.4s ease;
        }

        .dashboard-card:nth-child(1) .card-button::before {
            background: rgba(212, 175, 55, 0.1);
        }

        .dashboard-card:nth-child(2) .card-button::before {
            background: rgba(167, 139, 250, 0.1);
        }

        .dashboard-card:nth-child(3) .card-button::before {
            background: rgba(244, 114, 182, 0.1);
        }

        .card-button:hover::before {
            width: 100%;
        }

        .card-button:hover {
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        footer {
            text-align: center;
            padding: 2rem;
            font-size: 0.9rem;
            letter-spacing: 1px;
            background: rgba(20, 15, 8, 0.7);
            position: relative;
            z-index: 1;
            margin-top: 3rem;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
        }

        .footer-section {
            flex: 1;
            min-width: 250px;
            margin-bottom: 1.5rem;
        }

        .footer-title {
            color: #d4af37;
            margin-bottom: 1rem;
            font-size: 1.2rem;
        }

        .footer-links {
            list-style: none;
            padding: 0;
        }

        .footer-links a {
            color: #e8d9b5;
            text-decoration: none;
            transition: color 0.3s ease;
            display: block;
            margin-bottom: 0.5rem;
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
        }

        .footer-links a:hover {
            color: #d4af37;
        }

        .copyright {
            width: 100%;
            text-align: center;
            margin-top: 2rem;
            padding-top: 1rem;
            border-top: 1px solid rgba(212, 175, 55, 0.2);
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
    
    <header>
        <div class="brand-container">
            <div class="typewriter-text" id="typewriter"></div>
            <a href="${pageContext.request.contextPath}/user-dashboard.jsp" class="brand">ANTIQUE JEWELRY</a>
        </div>
        <div class="user-nav">
            <span class="user-greeting"><i class="bi bi-person-circle"></i> Welcome, ${user.name}</span>
            <form action="${pageContext.request.contextPath}/logout" method="post">
                <button type="submit" class="nav-button">Logout</button>
            </form>
        </div>
    </header>

    <!-- Carousel Section -->
    <div class="carousel-container">
        <!-- Slide 1 -->
        <div class="carousel-slide active" style="background-image: url('${pageContext.request.contextPath}/images/banner3.jpg')">
            <div class="carousel-overlay">
                <div class="carousel-content">
                    <h2 class="carousel-title">Timeless Elegance</h2>
                    <p class="carousel-text">Discover our curated collection of antique jewellery pieces that have stood the test of time, each with its own unique story to tell.</p>
                    <a href="${pageContext.request.contextPath}/products" class="carousel-btn">Explore Collection</a>
                </div>
            </div>
        </div>
        
        <!-- Slide 2 -->
        <div class="carousel-slide" style="background-image: url('${pageContext.request.contextPath}/images/Special.jpg')">
            <div class="carousel-overlay">
                <div class="carousel-content">
                    <h2 class="carousel-title">Craftsmanship Perfected</h2>
                    <p class="carousel-text">Experience the exquisite detail and unparalleled craftsmanship of our 19th century jewellery collection.</p>
                    <a href="${pageContext.request.contextPath}/products" class="carousel-btn">View Masterpieces</a>
                </div>
            </div>
        </div>
        
        <!-- Slide 3 -->
        <div class="carousel-slide" style="background-image: url('${pageContext.request.contextPath}/images/banner11.jpg')">
            <div class="carousel-overlay">
                <div class="carousel-content">
                    <h2 class="carousel-title">Heritage Pieces</h2>
                    <p class="carousel-text">Own a piece of history with our authenticated antique jewellery from royal collections around the world.</p>
                    <a href="${pageContext.request.contextPath}/products" class="carousel-btn">Browse Heritage</a>
                </div>
            </div>
        </div>
    </div>

    <main>
        <h1 class="dashboard-title">Your Dashboard</h1>
        
        <div class="dashboard-grid">
            <div class="dashboard-card">
                <i class="bi bi-gem card-icon"></i>
                <h3 class="card-title">Our Collection</h3>
                <p class="card-text">Browse centuries of exquisite antique jewelry pieces from around the world.</p>
                <a href="${pageContext.request.contextPath}/products" class="card-button">View Catalog</a>
            </div>
            
            <div class="dashboard-card">
                <i class="bi bi-receipt card-icon"></i>
                <h3 class="card-title">Your Orders</h3>
                <p class="card-text">Review your purchase history and track current orders.</p>
                <a href="${pageContext.request.contextPath}/orders" class="card-button">Order History</a>
            </div>
            
            <div class="dashboard-card">
                <i class="bi bi-person card-icon"></i>
                <h3 class="card-title">Your Profile</h3>
                <p class="card-text">Manage your account details and preferences.</p>
                <a href="${pageContext.request.contextPath}/profile" class="card-button">Account Settings</a>
            </div>
        </div>
    </main>

    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <h3 class="footer-title">ANTIQUE JEWELS</h3>
                <p>Curating timeless pieces since 1895</p>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-title">Quick Links</h3>
                <ul class="footer-links">
                    <li><a href="${pageContext.request.contextPath}/products">Collections</a></li>
                    <li><a href="#">Our Story</a></li>
                    <li><a href="#">Authentication</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-title">Contact Us</h3>
                <ul class="footer-links">
                    <li><a href="#"><i class="bi bi-envelope"></i> contact@antiquejewels.com</a></li>
                    <li><a href="#"><i class="bi bi-telephone"></i>7743901468</a></li>
                </ul>
            </div>
        </div>
        
        <div class="copyright">
            © 2025 Antique Jewellery. All rights reserved.
        </div>
    </footer>

    <script>
        // Typewriter Effect
        function typeWriter() {
            const text = "EST. 1895 · LUXURY ANTIQUES";
            const speed = 50;
            const typewriterElement = document.getElementById("typewriter");
            
            let i = 0;
            function typing() {
                if (i < text.length) {
                    typewriterElement.innerHTML += text.charAt(i);
                    i++;
                    setTimeout(typing, speed);
                } else {
                    // Blinking cursor effect
                    setInterval(() => {
                        if (typewriterElement.innerHTML.endsWith('|')) {
                            typewriterElement.innerHTML = typewriterElement.innerHTML.slice(0, -1);
                        } else {
                            typewriterElement.innerHTML += '|';
                        }
                    }, 500);
                }
            }
            typing();
        }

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
        
        // Carousel functionality
        function initCarousel() {
            const slides = document.querySelectorAll('.carousel-slide');
            let currentSlide = 0;
            
            function showSlide(n) {
                slides[currentSlide].classList.remove('active');
                currentSlide = (n + slides.length) % slides.length;
                slides[currentSlide].classList.add('active');
            }
            
            function nextSlide() {
                showSlide(currentSlide + 1);
            }
            
            // Change slide every 5 seconds
            setInterval(nextSlide, 5000);
        }
        
        // Initialize when page loads
        window.addEventListener('load', function() {
            typeWriter();
            createParticles();
            initCarousel();
        });
    </script>
</body>
</html>