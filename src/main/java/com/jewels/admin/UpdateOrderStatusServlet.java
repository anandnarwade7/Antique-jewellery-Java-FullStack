package com.jewels.admin;

import com.jewels.dao.OrderDAO;
import com.jewels.model.Order;
import com.jewels.util.EmailUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/UpdateOrderStatusServlet")
public class UpdateOrderStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");

        try {
            OrderDAO orderDAO = new OrderDAO();
            boolean updated = orderDAO.updateOrderStatus(orderId, status);

            if (updated) {
                // Get updated order with user email
                Order order = orderDAO.getOrderById(orderId);

                if (order != null && order.getUser() != null) {
                    String to = order.getUser().getEmail();
                    String subject = "Your Order #" + order.getId() + " Status Updated";
                    String body = "Dear " + order.getUser().getName() + ",\n\n" +
                            "Your order status has been updated to: " + status + ".\n\n" +
                            "Thank you for shopping with us!\nAntique Jewellery Team";

                    EmailUtil.sendEmail(to, subject, body);
                }

                request.getSession().setAttribute("msg", "Order status updated and email sent.");
            } else {
                request.getSession().setAttribute("msg", "Failed to update order status.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("msg", "Error: " + e.getMessage());
        }

        response.sendRedirect("admin-view-order.jsp?id=" + orderId);
    }
}
