package com.jewels.admin;

import com.jewels.dao.ProductDAO;
import com.jewels.model.SellRequest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/sell-requests")
public class SellRequestServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action != null && request.getParameter("id") != null) {
            int id = Integer.parseInt(request.getParameter("id"));
            if ("approve".equals(action)) {
                productDAO.approveSellRequest(id);
            } else if ("reject".equals(action)) {
                productDAO.rejectSellRequest(id);
            }
            response.sendRedirect(request.getContextPath() + "/admin/sell-requests");
            return;
        }

        List<SellRequest> requests = productDAO.getAllSellRequests();
        request.setAttribute("requests", requests);
        request.getRequestDispatcher("/admin/sell-requests.jsp").forward(request, response);
    }
}
