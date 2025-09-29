package com.jewels.admin;

import com.jewels.dao.ProductDAO;
import com.jewels.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/updateProduct")
public class UpdateProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        try {
            // 1. Read Parameters from form
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            String category = request.getParameter("category");
            String priceStr = request.getParameter("price");
            String weightStr = request.getParameter("weightGrams");
            String discountStr = request.getParameter("discount");
            String material = request.getParameter("material");
            String era = request.getParameter("era");
            int stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
            String imagePath = request.getParameter("imagePath");
            String featuredStr = request.getParameter("featured");

            // 2. Handle BigDecimal safely
            BigDecimal price = (priceStr != null && !priceStr.isEmpty()) ? new BigDecimal(priceStr) : BigDecimal.ZERO;
            BigDecimal weight = (weightStr != null && !weightStr.isEmpty()) ? new BigDecimal(weightStr) : BigDecimal.ZERO;
            BigDecimal discount = (discountStr != null && !discountStr.isEmpty()) ? new BigDecimal(discountStr) : BigDecimal.ZERO;
            boolean featured = (featuredStr != null && featuredStr.equalsIgnoreCase("true"));

            // 3. Fill into Product object
            Product product = new Product();
            product.setId(id);
            product.setName(name);
            product.setDescription(description);
            product.setCategory(category);
            product.setPrice(price);
            product.setWeightGrams(weight);
            product.setMaterial(material);
            product.setEra(era);
            product.setStockQuantity(stockQuantity);
            product.setPrimaryImagePath(imagePath);
            product.setFeatured(featured);
            product.setDiscount(discount);

            // 4. Update using DAO
            ProductDAO dao = new ProductDAO();
            boolean success = dao.updateProduct(product);

            HttpSession session = request.getSession();

            if (success) {
                session.setAttribute("message", "✅ Product updated successfully!");
            } else {
                session.setAttribute("message", "❌ Failed to update product.");
            }

            response.sendRedirect(request.getContextPath() + "/admin/admin-products.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }
}
