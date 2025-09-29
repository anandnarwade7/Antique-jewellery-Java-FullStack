package com.jewels.admin;

import com.jewels.dao.OrderDAO;
import com.jewels.model.Order;
import com.jewels.model.User;
import com.jewels.util.EmailUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/AdminOrderServlet")
public class AdminOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
            return;
        }

        try {
        	  OrderDAO orderDAO = new OrderDAO();
        	  List<Order> orders = orderDAO.getAllOrders();
              request.setAttribute("orders", orders);
              request.getRequestDispatcher("/admin/admin-orders.jsp").forward(request, response);
          } catch (Exception e) {
              e.printStackTrace();
              response.sendRedirect("error.jsp");
          }
      }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
            return;
        }

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");

        OrderDAO orderDAO = new OrderDAO();
        try {
            boolean updated = orderDAO.updateOrderStatus(orderId, status);

            if (updated && "Shipped".equalsIgnoreCase(status)) {
                Order order = orderDAO.getOrderById(orderId);
                User user = order.getUser();

                if (user != null && user.getEmail() != null && !user.getEmail().isEmpty()) {
                    String to = user.getEmail();
                    String subject = "Your Order #" + orderId + " has been Shipped!";
                    String body = "Dear " + user.getName() + ",\n\n"
                            + "Good news! Your order #" + orderId + " has been shipped.\n\n"
                            + "Thank you for shopping with AntiqueJewelleryEcom.\n\n"
                            + "Best regards,\nAdmin Team";

                    EmailUtil.sendEmail(to, subject, body);
                }
            }

            session.setAttribute("message", "Order status updated successfully.");
            response.sendRedirect(request.getContextPath() + "/AdminOrderServlet");

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
