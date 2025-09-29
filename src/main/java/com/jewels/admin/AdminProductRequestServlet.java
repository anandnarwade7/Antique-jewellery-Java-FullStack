package com.jewels.admin;

import com.jewels.util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.math.BigDecimal;

@WebServlet("/admin/product-requests")
public class AdminProductRequestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM product_requests WHERE status = 'Pending'";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            request.setAttribute("requests", rs);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/product-requests.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        int requestId = Integer.parseInt(request.getParameter("requestId"));

        try (Connection conn = DBConnection.getConnection()) {
            if ("approve".equals(action)) {
                // Fetch the product request details
                String sql = "SELECT * FROM product_requests WHERE id = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, requestId);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    String name = rs.getString("name");
                    String category = rs.getString("category");
                    String description = rs.getString("description");
                    BigDecimal price = rs.getBigDecimal("price");
                    BigDecimal weightGrams = rs.getBigDecimal("weightGrams");
                    String material = rs.getString("material");
                    String era = rs.getString("era");
                    String imagePath = rs.getString("primaryImagePath");

                    // Insert into main products table
                    String insertSql = "INSERT INTO products (name, category, description, price, weightGrams, material, era, primaryImagePath) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                    PreparedStatement insertStmt = conn.prepareStatement(insertSql);
                    insertStmt.setString(1, name);
                    insertStmt.setString(2, category);
                    insertStmt.setString(3, description);
                    insertStmt.setBigDecimal(4, price);
                    insertStmt.setBigDecimal(5, weightGrams);
                    insertStmt.setString(6, material);
                    insertStmt.setString(7, era);
                    insertStmt.setString(8, imagePath);
                    insertStmt.executeUpdate();
                }

                // Update status
                String updateSql = "UPDATE product_requests SET status = 'Approved' WHERE id = ?";
                PreparedStatement updateStmt = conn.prepareStatement(updateSql);
                updateStmt.setInt(1, requestId);
                updateStmt.executeUpdate();

            } else if ("reject".equals(action)) {
                // Just mark as rejected
                String updateSql = "UPDATE product_requests SET status = 'Rejected' WHERE id = ?";
                PreparedStatement updateStmt = conn.prepareStatement(updateSql);
                updateStmt.setInt(1, requestId);
                updateStmt.executeUpdate();
            }

            response.sendRedirect("product-requests");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
