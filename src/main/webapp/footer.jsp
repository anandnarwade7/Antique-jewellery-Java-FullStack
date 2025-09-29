<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer class="footer">
    <div class="container">
        <div class="footer-content">
            <!-- Brand Column -->
            <div class="footer-brand">
                <div class="brand-logo">
                    <i class="bi bi-gem"></i>
                    <span>ANTIQUE JEWELS</span>
                </div>
                <p class="brand-description">
                    Discover timeless elegance with our curated collection of antique jewelry pieces, 
                    each with a unique history and unparalleled craftsmanship.
                </p>
            </div>

            <!-- Links Column -->
            <div class="footer-links">
                <h4 class="links-title">Collections</h4>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/products">Rings</a></li>
                    <li><a href="${pageContext.request.contextPath}/products">Necklaces</a></li>
                    <li><a href="${pageContext.request.contextPath}/products">Earrings</a></li>
                    <li><a href="${pageContext.request.contextPath}/products">Bracelets</a></li>
                </ul>
            </div>

            <!-- Company Column -->
            <div class="footer-links">
                <h4 class="links-title">Company</h4>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/about">Our Story</a></li>
                    <li><a href="${pageContext.request.contextPath}/contact">Contact Us</a></li>
                    <li><a href="${pageContext.request.contextPath}/faq">FAQs</a></li>
                    <li><a href="${pageContext.request.contextPath}/privacy">Privacy Policy</a></li>
                </ul>
            </div>

            <!-- Contact Column -->
            <div class="footer-contact">
                <h4 class="links-title">Connect With Us</h4>
                <div class="contact-info">
                    <p><i class="bi bi-geo-alt"></i> 123 Heritage Lane, London, UK</p>
                    <p><i class="bi bi-telephone"></i> +44 20 7946 0958</p>
                    <p><i class="bi bi-envelope"></i> contact@antiquejewels.com</p>
                </div>
                <div class="social-links">
                    <a href="#"><i class="bi bi-instagram"></i></a>
                    <a href="#"><i class="bi bi-facebook"></i></a>
                    <a href="#"><i class="bi bi-pinterest"></i></a>
                    <a href="#"><i class="bi bi-twitter"></i></a>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <div class="divider"></div>
            <p class="copyright">© <%= java.time.Year.now() %> ANTIQUE JEWELS. All rights reserved.</p>
        </div>
    </div>
</footer>

<style>
    /* Footer Styles */
    .footer {
        background: rgba(20, 15, 8, 0.95);
        color: #e8d9b5;
        padding: 3rem 0 1.5rem;
        font-family: 'Montserrat', sans-serif;
    }

    .footer-content {
        display: flex;
        flex-wrap: wrap;
        gap: 2rem;
        margin-bottom: 2rem;
    }

    .footer-brand, 
    .footer-links, 
    .footer-contact {
        flex: 1;
        min-width: 200px;
    }

    .brand-logo {
        display: flex;
        align-items: center;
        margin-bottom: 1rem;
    }

    .brand-logo i {
        color: #d4af37;
        font-size: 1.8rem;
        margin-right: 0.8rem;
    }

    .brand-logo span {
        font-family: 'Cinzel', serif;
        font-size: 1.8rem;
        color: #f8f3e6;
        letter-spacing: 3px;
        position: relative;
    }

    .brand-logo span::after {
        content: '';
        position: absolute;
        width: 100%;
        height: 2px;
        bottom: -5px;
        left: 0;
        background: #d4af37;
        transform: scaleX(0);
        transition: transform 0.3s ease;
    }

    .brand-logo:hover span::after {
        transform: scaleX(1);
    }

    .brand-description {
        line-height: 1.6;
        margin-bottom: 0;
    }

    .links-title {
        color: #d4af37;
        font-family: 'Cinzel', serif;
        font-size: 1.2rem;
        margin-bottom: 1.5rem;
        position: relative;
        padding-bottom: 0.5rem;
    }

    .links-title::after {
        content: '';
        position: absolute;
        width: 50px;
        height: 1px;
        bottom: 0;
        left: 0;
        background: rgba(212, 175, 55, 0.5);
    }

    .footer-links ul {
        list-style: none;
        padding: 0;
    }

    .footer-links li {
        margin-bottom: 0.8rem;
    }

    .footer-links a {
        color: #e8d9b5;
        text-decoration: none;
        transition: color 0.3s ease;
        position: relative;
    }

    .footer-links a::after {
        content: '';
        position: absolute;
        width: 0;
        height: 1px;
        bottom: -2px;
        left: 0;
        background: #d4af37;
        transition: width 0.3s ease;
    }

    .footer-links a:hover {
        color: #d4af37;
    }

    .footer-links a:hover::after {
        width: 100%;
    }

    .contact-info p {
        display: flex;
        align-items: center;
        margin-bottom: 1rem;
    }

    .contact-info i {
        color: #d4af37;
        margin-right: 0.8rem;
        width: 20px;
        text-align: center;
    }

    .social-links {
        display: flex;
        gap: 1rem;
        margin-top: 1.5rem;
    }

    .social-links a {
        color: #d4af37;
        font-size: 1.2rem;
        transition: all 0.3s ease;
    }

    .social-links a:hover {
        color: #f8f3e6;
        transform: translateY(-3px);
    }

    .footer-bottom {
        text-align: center;
    }

    .divider {
        height: 1px;
        background: rgba(212, 175, 55, 0.2);
        margin: 1.5rem 0;
    }

    .copyright {
        color: #e8d9b5;
        font-size: 0.9rem;
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        .footer-content {
            flex-direction: column;
            gap: 2.5rem;
        }
        
        .links-title {
            margin-bottom: 1rem;
        }
    }
</style>

<!-- Bootstrap Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">