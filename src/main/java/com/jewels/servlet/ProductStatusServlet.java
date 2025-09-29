package com.jewels.servlet;

import com.jewels.model.SellRequest;
import com.jewels.model.User;
import com.jewels.util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/user/product-status")
public class ProductStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Check login
        HttpSession session = request.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = user.getId();
        List<SellRequest> requests = new ArrayList<>();

        // 2. Load from DB into List<SellRequest>
        String sql = "SELECT * FROM product_requests WHERE user_id = ? ORDER BY submitted_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SellRequest r = new SellRequest();
                    r.setId(rs.getInt("id"));
                    r.setUserId(rs.getInt("user_id"));
                    r.setProductName(rs.getString("name"));
                    r.setCategory(rs.getString("category"));
                    r.setPrice(rs.getBigDecimal("price"));
                    r.setWeightGrams(rs.getBigDecimal("weightGrams"));
                    r.setMaterial(rs.getString("material"));
                    r.setEra(rs.getString("era"));
                    r.setImagePath(rs.getString("primaryImagePath"));
                    r.setStatus(rs.getString("status"));
                    Timestamp ts = rs.getTimestamp("submitted_at");
                    if (ts != null) {
                        r.setSubmittedAt(ts.toLocalDateTime());
                    }
                    requests.add(r);
                }
            }

        } catch (Exception e) {
            throw new ServletException("Error loading product requests", e);
        }

        // 3. Forward to JSP
        request.setAttribute("requests", requests);
        request.getRequestDispatcher("/product-status.jsp")
               .forward(request, response);
    }
}
