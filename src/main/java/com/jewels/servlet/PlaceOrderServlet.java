package com.jewels.servlet;

import com.jewels.dao.OrderDAO;
import com.jewels.model.CartItem;
import com.jewels.model.Order;
import com.jewels.model.OrderItem;
import com.jewels.model.User;
import com.jewels.util.EmailUtil;
import com.jewels.util.InvoiceGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("user");
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        BigDecimal totalAmount = BigDecimal.ZERO;
        List<OrderItem> orderItems = new ArrayList<>();

        for (CartItem item : cart) {
            totalAmount = totalAmount.add(item.getTotalPrice());

            OrderItem orderItem = new OrderItem();
            orderItem.setProductId(item.getProductId());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setPrice(item.getPrice());

            orderItems.add(orderItem);
        }

        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(totalAmount.doubleValue());
        order.setItems(orderItems);
        order.setStatus("Pending");

        try {
            OrderDAO orderDAO = new OrderDAO();
            int orderId = orderDAO.saveOrder(order);

            if (orderId > 0) {
                session.removeAttribute("cart");

                // ✅ Generate PDF invoice
                String invoicePath = getServletContext().getRealPath("/invoices/invoice_" + orderId + ".pdf");
                new java.io.File(invoicePath).getParentFile().mkdirs(); // ensure folder exists
                InvoiceGenerator.generateInvoice(invoicePath, orderId, user.getName(), cart, totalAmount.doubleValue());

                // ✅ Send confirmation email with invoice
                String subject = "Order Confirmation - AntiqueJewelleryEcom";
                String message = "Dear " + user.getName() + ",\n\n" +
                        "Thank you for your purchase!\nYour order (ID: " + orderId + ") has been placed.\n\n" +
                        "Total Amount: ₹" + totalAmount + "\n" +
                        "Your invoice is attached.\n\nRegards,\nAntique Jewellery Team";

                EmailUtil.sendEmailWithAttachment(user.getEmail(), subject, message, invoicePath);

                response.sendRedirect("order-success.jsp");
            } else {
                response.sendRedirect("checkout.jsp?error=Failed to place order");
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=Internal error");
        }
    }
}
