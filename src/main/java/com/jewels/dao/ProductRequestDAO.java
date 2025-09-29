//package com.jewels.dao;
//
//import java.sql.*;
//import java.util.*;
//
//import com.jewels.model.SellRequest;
//
//public class ProductRequestDAO {
//
//    public static void submitProductRequest(SellRequest req) {
//        try (Connection conn = DBUtil.getConnection()) {
//            String sql = "INSERT INTO product_requests (user_id, name, category, description, price, weightGrams, material, era, primaryImagePath, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
//            PreparedStatement ps = conn.prepareStatement(sql);
//            ps.setInt(1, req.getUserId());
//            ps.setString(2, req.getName());
//            ps.setString(3, req.getCategory());
//            ps.setString(4, req.getDescription());
//            ps.setDouble(5, req.getPrice());
//            ps.setDouble(6, req.getWeightGrams());
//            ps.setString(7, req.getMaterial());
//            ps.setString(8, req.getEra());
//            ps.setString(9, req.getPrimaryImagePath());
//            ps.setString(10, "Pending");
//            ps.executeUpdate();
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//    }
//
//    public static List<SellRequest> getAllRequests() {
//        List<SellRequest> list = new ArrayList<>();
//        try (Connection conn = DBUtil.getConnection()) {
//            String sql = "SELECT * FROM product_requests";
//            Statement stmt = conn.createStatement();
//            ResultSet rs = stmt.executeQuery(sql);
//            while (rs.next()) {
//                SellRequest req = new SellRequest();
//                req.setId(rs.getInt("id"));
//                req.setUserId(rs.getInt("user_id"));
//                req.setName(rs.getString("name"));
//                req.setCategory(rs.getString("category"));
//                req.setDescription(rs.getString("description"));
//                req.setPrice(rs.getDouble("price"));
//                req.setWeightGrams(rs.getDouble("weightGrams"));
//                req.setMaterial(rs.getString("material"));
//                req.setEra(rs.getString("era"));
//                req.setPrimaryImagePath(rs.getString("primaryImagePath"));
//                req.setStatus(rs.getString("status"));
//                list.add(req);
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return list;
//    }
//
//    public static void approveProduct(int requestId) {
//        try (Connection conn = DBUtil.getConnection()) {
//            String query = "UPDATE product_requests SET status='Approved' WHERE id=?";
//            PreparedStatement ps = conn.prepareStatement(query);
//            ps.setInt(1, requestId);
//            ps.executeUpdate();
//
//            // Insert into products
//            String insertSQL = "INSERT INTO products (name, category, description, price, weight_grams, material, era, image_path, stock_quantity) SELECT name, category, description, price, weightGrams, material, era, primaryImagePath, 1 FROM product_requests WHERE id=?";
//            PreparedStatement ps2 = conn.prepareStatement(insertSQL);
//            ps2.setInt(1, requestId);
//            ps2.executeUpdate();
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//    }
//}