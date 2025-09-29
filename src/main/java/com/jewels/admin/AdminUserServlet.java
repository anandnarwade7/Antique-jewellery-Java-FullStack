package com.jewels.admin;

import com.jewels.dao.UserDAO;
import com.jewels.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<User> users = userDAO.getAllUsers();
        request.setAttribute("users", users);

        String message = (String) request.getSession().getAttribute("message");
        if (message != null) {
            request.setAttribute("message", message);
            request.getSession().removeAttribute("message");
        }

        request.getRequestDispatcher("/admin/user-management.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String userIdStr = request.getParameter("userId");

        if ("delete".equals(action) && userIdStr != null) {
            try {
                int userId = Integer.parseInt(userIdStr);
                userDAO.deleteUserById(userId);
                request.getSession().setAttribute("message", "User deleted successfully.");
            } catch (SQLException e) {
                // Check for integrity constraint violation
                if (e.getSQLState().startsWith("23")) { // SQLState "23" = Integrity Constraint Violation
                    request.getSession().setAttribute("message",
                            "Cannot delete user: linked orders/items exist.");
                } else {
                    request.getSession().setAttribute("message", "Database error: " + e.getMessage());
                }
            } catch (Exception e) {
                request.getSession().setAttribute("message", "Error deleting user: " + e.getMessage());
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/users");
    }

}
