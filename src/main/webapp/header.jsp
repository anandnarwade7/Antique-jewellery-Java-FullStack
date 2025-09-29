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
    <title>Antique Jewellery</title>
    <style>
        /* Navbar Styles */
        .navbar {
            background: rgba(20, 15, 8, 0.9);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.3);
            border-bottom: 1px solid rgba(212, 175, 55, 0.2);
            backdrop-filter: blur(5px);
        }

        .navbar-brand {
            display: flex;
            align-items: center;
            text-decoration: none;
        }

        .logo-icon {
            font-size: 1.8rem;
            color: #d4af37;
            margin-right: 0.8rem;
        }

        .brand-text {
            font-family: 'Cinzel', serif;
            font-size: 1.8rem;
            color: #f8f3e6;
            letter-spacing: 3px;
            position: relative;
            white-space: nowrap;
        }

        .brand-text::after {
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

        .navbar-brand:hover .brand-text::after {
            transform: scaleX(1);
        }

        .navbar-nav {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-right:3rem;
        }

        .nav-link {
            color: #e8d9b5;
            text-decoration: none;
            font-family: 'Montserrat', sans-serif;
            font-weight: 400;
            letter-spacing: 1px;
            position: relative;
            padding: 0.5rem 0;
            transition: color 0.3s ease;
            white-space: nowrap;
        }

        .nav-link::after {
            content: '';
            position: absolute;
            width: 0;
            height: 1px;
            bottom: 0;
            left: 0;
            background: #d4af37;
            transition: width 0.3s ease;
        }

        .nav-link:hover {
            color: #d4af37;
        }

        .nav-link:hover::after {
            width: 100%;
        }

        .user-greeting {
            color: #e8d9b5;
            font-family: 'Montserrat', sans-serif;
            font-weight: 300;
            margin-right: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            white-space: nowrap;
        }

        .user-greeting i {
            color: #d4af37;
        }

        .logout-btn {
            background: transparent;
            border: 1px solid rgba(212, 175, 55, 0.5);
            color: #e8d9b5;
            padding: 0.5rem 1rem;
            font-family: 'Montserrat', sans-serif;
            font-weight: 400;
            letter-spacing: 1px;
            cursor: pointer;
            transition: all 0.3s ease;
            border-radius: 3px;
            position: relative;
            overflow: hidden;
            white-space: nowrap;
        }

        .logout-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(212, 175, 55, 0.2), transparent);
            transition: 0.5s;
        }

        .logout-btn:hover {
            color: #d4af37;
            border-color: #d4af37;
        }

        .logout-btn:hover::before {
            left: 100%;
        }

        /* Main content padding to account for fixed navbar */
        main {
            padding-top: 80px;
        }

        /* Responsive adjustments */
        @media (max-width: 992px) {
            .navbar {
                padding: 1rem;
                flex-wrap: wrap;
            }
            
            .navbar-nav {
                gap: 0.5rem;
            }
            
            .brand-text {
                font-size: 1.5rem;
            }
            
            .nav-link {
                font-size: 0.9rem;
            }
            
            .user-greeting {
                margin-right: 0.5rem;
                font-size: 0.9rem;
            }
            
            .logout-btn {
                padding: 0.4rem 0.8rem;
                font-size: 0.9rem;
            }
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                align-items: flex-start;
                padding: 0.5rem 1rem;
            }
            
            .navbar-brand {
                margin-bottom: 0.5rem;
            }
            
            .navbar-nav {
                width: 100%;
                justify-content: space-between;
                flex-wrap: wrap;
            }
            
            .nav-link {
                padding: 0.3rem 0;
                font-size: 0.8rem;
            }
            
            main {
                padding-top: 120px;
            }
        }

        @media (max-width: 480px) {
            .brand-text {
                font-size: 1.2rem;
            }
            
            .navbar-nav {
                gap: 0.3rem;
            }
            
            .user-greeting {
                display: none;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body>
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/user-dashboard.jsp" class="navbar-brand">
            <i class="bi bi-gem logo-icon"></i>
            <span class="brand-text">ANTIQUE JEWELS</span>
        </a>
        
        <div class="navbar-nav">
            <a href="${pageContext.request.contextPath}/products" class="nav-link">Collections</a>
            <a href="${pageContext.request.contextPath}/orders" class="nav-link">Orders</a>
            <a href="${pageContext.request.contextPath}/profile" class="nav-link">Profile</a>
            
            <span class="user-greeting">
                <i class="bi bi-person-circle"></i> ${user.name}
            </span>
            
            <form action="${pageContext.request.contextPath}/logout" method="post">
                <button type="submit" class="logout-btn">Logout</button>
            </form>
        </div>
    </nav>
</body>
</html>