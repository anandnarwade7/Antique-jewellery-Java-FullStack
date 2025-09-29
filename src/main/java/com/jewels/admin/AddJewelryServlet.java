package com.jewels.admin;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/admin/add-jewelry")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class AddJewelryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String SAVE_DIR = "uploadImages";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        if (category != null) {
            category = category.toLowerCase(); // Ensure it matches ENUM in DB
        }

        String priceStr = request.getParameter("price");
        String weightStr = request.getParameter("weight");
        String material = request.getParameter("material");
        String era = request.getParameter("era");
        String stockStr = request.getParameter("stock_quantity");

        double price = 0;
        double weight = 0;
        int stockQuantity = 0;

        try {
            price = Double.parseDouble(priceStr);
            weight = Double.parseDouble(weightStr);
            stockQuantity = Integer.parseInt(stockStr);
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Handle file upload
        Part part = request.getPart("image_path");
        String fileName = extractFileName(part);

        String appPath = request.getServletContext().getRealPath("");
        String savePath = appPath + File.separator + SAVE_DIR;
        File fileSaveDir = new File(savePath);
        if (!fileSaveDir.exists()) {
            fileSaveDir.mkdirs();
        }
        part.write(savePath + File.separator + fileName);

        // Create Product object
        com.jewels.model.Product product = new com.jewels.model.Product();
        product.setName(name);
        product.setDescription(description);
        product.setCategory(category);
        product.setPrice(BigDecimal.valueOf(price));
        product.setWeightGrams(BigDecimal.valueOf(weight));
        product.setMaterial(material);
        product.setEra(era);
        product.setStockQuantity(stockQuantity);
        product.setPrimaryImagePath(SAVE_DIR + "/" + fileName); // Save relative path

        // Save Product
        com.jewels.dao.ProductDAO dao = new com.jewels.dao.ProductDAO();
        boolean success = dao.addProduct(product);

        System.out.println("Product insert success? " + success);

        HttpSession session = request.getSession();
        if (success) {
            session.setAttribute("message", "Jewelry added successfully!");
        } else {
            session.setAttribute("message", "Failed to add jewelry.");
        }

        response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp");
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}
