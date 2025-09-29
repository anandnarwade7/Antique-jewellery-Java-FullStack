package com.jewels.dao;

import com.jewels.model.User;
import com.jewels.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // Fetch user by ID
    public User getUserById(int userId) throws SQLException, ClassNotFoundException {
        String sql = "SELECT * FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractUser(rs);
                }
            }
        }
        return null;
    }

    // Fetch all users
    public List<User> getAllUsers() {
        List<User> userList = new ArrayList<>();
        String sql = "SELECT * FROM users";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                userList.add(extractUser(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return userList;
    }

    // Delete user (safe deletion)
    public void deleteUserById(int userId) throws SQLException, ClassNotFoundException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false); // Start transaction

            // First delete order_items linked to the user's orders
            String deleteOrderItemsSQL = "DELETE FROM order_items WHERE order_id IN (SELECT id FROM orders WHERE user_id = ?)";
            try (PreparedStatement ps1 = conn.prepareStatement(deleteOrderItemsSQL)) {
                ps1.setInt(1, userId);
                ps1.executeUpdate();
            }

            // Then delete orders of the user
            String deleteOrdersSQL = "DELETE FROM orders WHERE user_id = ?";
            try (PreparedStatement ps2 = conn.prepareStatement(deleteOrdersSQL)) {
                ps2.setInt(1, userId);
                ps2.executeUpdate();
            }

            // Finally, delete the user
            String deleteUserSQL = "DELETE FROM users WHERE id = ?";
            try (PreparedStatement ps3 = conn.prepareStatement(deleteUserSQL)) {
                ps3.setInt(1, userId);
                ps3.executeUpdate();
            }

            conn.commit(); // Commit if everything succeeds
        } catch (SQLException e) {
            e.printStackTrace();
            throw e; // Let caller know it failed
        }
    }

    // Helper to map result to User object
    private User extractUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setName(rs.getString("name"));
        user.setEmail(rs.getString("email"));
        user.setPassword(rs.getString("password"));
        user.setRole(rs.getString("role"));
        user.setAddress(rs.getString("address"));
        user.setPhone(rs.getString("phone"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        return user;
    }
}
