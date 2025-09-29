package com.jewels.servlet;

import com.jewels.dao.OrderDAO;
import com.jewels.model.Order;
import com.jewels.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/orders")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");

            try {
                List<Order> orders;

                // ✅ Check if admin
                if (user.isAdmin()) {
                    System.out.println("Admin user detected. Fetching all orders.");
                    orders = orderDAO.getAllOrders();
                } else {
                    System.out.println("Regular user detected. Fetching own orders.");
                    orders = orderDAO.getOrdersByUser(user.getId());
                }

                // ✅ Fetch items for each order
                for (Order order : orders) {
                    order.setItems(orderDAO.getOrderItemsByOrderId(order.getId()));
                }

                request.setAttribute("orders", orders);

                // ✅ Dispatch based on user type
                if (user.isAdmin()) {
                    request.getRequestDispatcher("admin/admin-orders.jsp").forward(request, response);
                } else {
                    request.getRequestDispatcher("order-history.jsp").forward(request, response);
                }

            } catch (Exception e) {
                e.printStackTrace();
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to fetch orders");
            }

        } else {
            response.sendRedirect("login.jsp");
        }
    }
}
