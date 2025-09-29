package com.jewels.servlet;

import com.jewels.model.CartItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        if ("add".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            String name = request.getParameter("name");
            double price = Double.parseDouble(request.getParameter("price"));
            String imageUrl = request.getParameter("imageUrl");

            // Ensure imageUrl is not null or empty
            if (imageUrl == null || imageUrl.isEmpty()) {
                imageUrl = "uploadImages/default.png"; // fallback image
            }

            // Avoid duplicate items
            boolean itemExists = false;
            for (CartItem item : cart) {
                if (item.getProductId() == productId) {
                    item.setQuantity(item.getQuantity() + 1);
                    itemExists = true;
                    break;
                }
            }

            // Add new item if not found
            if (!itemExists) {
                CartItem newItem = new CartItem(productId, name, price, 1, imageUrl);
                cart.add(newItem);
            }

        } else if ("remove".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            cart.removeIf(item -> item.getProductId() == productId);

        } else if ("update".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            for (CartItem item : cart) {
                if (item.getProductId() == productId) {
                    if (quantity > 0) {
                        item.setQuantity(quantity);
                    } else {
                        cart.remove(item);
                    }
                    break;
                }
            }
        }

        session.setAttribute("cart", cart);
        session.setAttribute("cartCount", cart.stream().mapToInt(CartItem::getQuantity).sum());

        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }
}
