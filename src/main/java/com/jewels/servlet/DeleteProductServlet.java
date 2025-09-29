package com.jewels.servlet;

import com.jewels.dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/delete-product")
public class DeleteProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            ProductDAO dao = new ProductDAO();
            boolean success = dao.deleteProductById(id);

            HttpSession session = request.getSession();
            if (success) {
                session.setAttribute("message", "Product deleted successfully!");
            } else {
                session.setAttribute("message", "Failed to delete product.");
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/admin-products.jsp");
    }
}
