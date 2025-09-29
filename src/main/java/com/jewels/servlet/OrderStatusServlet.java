package com.jewels.servlet;

import com.jewels.dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/update-order-status")
public class OrderStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderIdStr = request.getParameter("orderId");

        if (orderIdStr != null) {
            int orderId = Integer.parseInt(orderIdStr);

            try {
                OrderDAO orderDAO = new OrderDAO();
                orderDAO.updateOrderStatus(orderId, "Accepted by Customer");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("order-history.jsp");
    }
}
