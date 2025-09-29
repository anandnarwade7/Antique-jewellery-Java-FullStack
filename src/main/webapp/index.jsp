<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Antique Jewellery</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;700&family=Cinzel:wght@400;700&display=swap');
        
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
            background: rgba(20, 15, 8, 0.65);
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 0;
            backdrop-filter: blur(1px);
        }

        header {
            padding: 2rem;
            display: flex;
            justify-content: flex-end;
            position: relative;
            z-index: 1;
        }

        .auth-buttons {
            display: flex;
            gap: 1.5rem;
        }

        .auth-button {
            padding: 0.8rem 2rem;
            background: transparent;
            border: none;
            color: #e8d9b5;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.4s ease;
            text-decoration: none;
            font-weight: 500;
            letter-spacing: 1.5px;
            position: relative;
            text-transform: uppercase;
            font-family: 'Cinzel', serif;
        }

        .auth-button::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 1px;
            background: #d4af37;
            transition: width 0.4s ease;
        }

        .auth-button:hover {
            color: #d4af37;
        }

        .auth-button:hover::after {
            width: 100%;
        }

        main {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 2rem;
            position: relative;
            z-index: 1;
        }

        h1 {
            font-size: 4.5rem;
            margin-bottom: 1.5rem;
            font-weight: 400;
            letter-spacing: 4px;
            color: #f8f3e6;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
            font-family: 'Cinzel', serif;
            text-transform: uppercase;
            margin-top: -3rem;
        }

        .tagline {
            font-size: 1.4rem;
            max-width: 700px;
            margin-bottom: 3rem;
            letter-spacing: 1.2px;
            line-height: 1.6;
            font-weight: 300;
            opacity: 0;
            animation: fadeIn 2s ease-out forwards;
            animation-delay: 0.5s;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.5);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        footer {
            text-align: center;
            padding: 1.5rem;
            font-size: 0.9rem;
            letter-spacing: 1px;
            background: rgba(20, 15, 8, 0.5);
            position: relative;
            z-index: 1;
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
</head>
<body>
    <div class="content-overlay"></div>
    
    <!-- Gold particles will be added here by JavaScript -->
    
    <header>
        <div class="auth-buttons">
            <a href="${pageContext.request.contextPath}/register.jsp" class="auth-button">Register</a>
            <a href="${pageContext.request.contextPath}/login.jsp" class="auth-button">Login</a>
        </div>
    </header>

    <main>
        <h1>Antique Jewellery</h1>
        <div class="tagline">Discover the timeless beauty of our curated collection spanning centuries of craftsmanship</div>
    </main>

    <footer>
        © 2025 Antique Jewellery. All rights reserved.
    </footer>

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
        window.addEventListener('load', createParticles);
    </script>
</body>
</html>