package com.jewels.servlet;

import com.jewels.model.User;
import com.jewels.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/sell-product")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize       = 5 * 1024 * 1024,
    maxRequestSize    = 10 * 1024 * 1024
)
public class ProductRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // 1) Ensure user is logged in
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // 2) Read text fields
        String name        = request.getParameter("name");
        String category    = request.getParameter("category");
        String description = request.getParameter("description");
        String priceStr    = request.getParameter("price");
        String weightStr   = request.getParameter("weightGrams");
        String material    = request.getParameter("material");
        String era         = request.getParameter("era");

        // 3) Parse numbers (will throw if invalid/missing)
        BigDecimal price       = new BigDecimal(priceStr);
        BigDecimal weightGrams = new BigDecimal(weightStr);

        // 4) Handle the uploaded image
        Part imagePart = request.getPart("image");
        String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
        String uploadDir = getServletContext().getRealPath("/uploadImages");
        File uploads = new File(uploadDir);
        if (!uploads.exists()) uploads.mkdirs();
        File file = new File(uploads, fileName);
        imagePart.write(file.getAbsolutePath());
        String primaryImagePath = "uploadImages/" + fileName;

        // 5) Insert into DB (with user_id, status, submitted_at)
        String sql = """
            INSERT INTO product_requests
              (name, category, description, price, weightGrams,
               material, era, primaryImagePath, user_id,
               status, submitted_at)
            VALUES (?, ?, ?, ?, ?,
                    ?, ?, ?, ?, 'Pending', NOW())
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name);
            stmt.setString(2, category);
            stmt.setString(3, description);
            stmt.setBigDecimal(4, price);
            stmt.setBigDecimal(5, weightGrams);
            stmt.setString(6, material);
            stmt.setString(7, era);
            stmt.setString(8, primaryImagePath);
            stmt.setInt   (9, user.getId());

            stmt.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/user-dashboard.jsp?sellSuccess=true");

        } catch (Exception e) {
            throw new ServletException("Error saving sell request", e);
        }
    }
}
