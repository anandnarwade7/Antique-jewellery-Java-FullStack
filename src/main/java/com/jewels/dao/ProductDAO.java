package com.jewels.dao;

import com.jewels.model.Product;
import com.jewels.model.SellRequest;
import com.jewels.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    private static final String INSERT_PRODUCT_SQL = 
        "INSERT INTO products (name, description, category, price, weight_grams, material, era, stock_quantity, image_path, featured, discount) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String UPDATE_PRODUCT_SQL = 
        "UPDATE products SET name=?, description=?, category=?, price=?, weight_grams=?, material=?, era=?, stock_quantity=?, image_path=?, featured=?, discount=? WHERE id=?";

    private static final String UPDATE_STOCK_SQL = 
        "UPDATE products SET stock_quantity = stock_quantity + ? WHERE id = ?";

    private static final String SELECT_ALL_PRODUCTS = "SELECT * FROM products";
    private static final String SELECT_PRODUCT_BY_ID = "SELECT * FROM products WHERE id=?";
    private static final String SELECT_PRODUCTS_BY_CATEGORY = "SELECT * FROM products WHERE category=?";
    private static final String SEARCH_PRODUCTS_SQL = "SELECT * FROM products WHERE name LIKE ? OR description LIKE ?";
    private static final String DELETE_PRODUCT_SQL = "DELETE FROM products WHERE id=?";
    private static final String GET_PRODUCT_STOCK_SQL = "SELECT stock_quantity FROM products WHERE id=?";
    private static final String GET_LOW_STOCK_PRODUCTS_SQL = "SELECT * FROM products WHERE stock_quantity < ?";

    private static final String GET_ALL_SELL_REQUESTS = "SELECT * FROM sell_requests";
    private static final String APPROVE_SELL_REQUEST = "UPDATE sell_requests SET status='approved' WHERE id=?";
    private static final String REJECT_SELL_REQUEST = "UPDATE sell_requests SET status='rejected' WHERE id=?";

    public boolean addProduct(Product product) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(INSERT_PRODUCT_SQL, Statement.RETURN_GENERATED_KEYS)) {

            setProductParameters(ps, product);
            int affectedRows = ps.executeUpdate();

            if (affectedRows > 0) {
                try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        product.setId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateProduct(Product product) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(UPDATE_PRODUCT_SQL)) {

            setProductParameters(ps, product);
            ps.setInt(12, product.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateProductStock(int productId, int quantityChange) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(UPDATE_STOCK_SQL)) {

            ps.setInt(1, quantityChange);
            ps.setInt(2, productId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteProduct(int id) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(DELETE_PRODUCT_SQL)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_ALL_PRODUCTS);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                products.add(mapResultSetToProduct(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public Product getProductById(int id) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_PRODUCT_BY_ID)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToProduct(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Product> getProductsByCategory(String category) {
        List<Product> products = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_PRODUCTS_BY_CATEGORY)) {

            ps.setString(1, category);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    products.add(mapResultSetToProduct(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<Product> searchProducts(String query) {
        List<Product> products = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(SEARCH_PRODUCTS_SQL)) {

            String searchQuery = "%" + query + "%";
            ps.setString(1, searchQuery);
            ps.setString(2, searchQuery);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    products.add(mapResultSetToProduct(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public int getProductStock(int productId) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(GET_PRODUCT_STOCK_SQL)) {

            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("stock_quantity");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<Product> getLowStockProducts(int threshold) {
        List<Product> products = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(GET_LOW_STOCK_PRODUCTS_SQL)) {

            ps.setInt(1, threshold);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    products.add(mapResultSetToProduct(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<SellRequest> getAllSellRequests() {
        List<SellRequest> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM sell_requests");
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                SellRequest req = new SellRequest();
                req.setId(rs.getInt("id"));
                req.setUserId(rs.getInt("user_id"));
                req.setProductName(rs.getString("name"));
                req.setCategory(rs.getString("category"));
                req.setPrice(rs.getBigDecimal("price"));
                req.setDescription(rs.getString("description"));
                req.setWeightGrams(rs.getBigDecimal("weight_grams"));
                req.setMaterial(rs.getString("material"));
                req.setEra(rs.getString("era"));
                req.setImagePath(rs.getString("primaryImagePath"));
                req.setStatus(rs.getString("status"));
                req.setSubmittedAt(rs.getTimestamp("submitted_at").toLocalDateTime());
                list.add(req);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean approveSellRequest(int requestId) {
        try (Connection conn = DBConnection.getConnection()) {
            // Get sell request details
            String query = "SELECT * FROM sell_requests WHERE id = ?";
            PreparedStatement selectStmt = conn.prepareStatement(query);
            selectStmt.setInt(1, requestId);
            ResultSet rs = selectStmt.executeQuery();

            if (rs.next()) {
                // Insert into products table
                String insertProduct = "INSERT INTO products (name, description, category, price, weight_grams, material, era, stock_quantity, image_path) " +
                                       "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = conn.prepareStatement(insertProduct);
                ps.setString(1, rs.getString("name"));
                ps.setString(2, rs.getString("description"));
                ps.setString(3, rs.getString("category"));
                ps.setBigDecimal(4, rs.getBigDecimal("price"));
                ps.setBigDecimal(5, rs.getBigDecimal("weight_grams"));
                ps.setString(6, rs.getString("material"));
                ps.setString(7, rs.getString("era"));
                ps.setInt(8, 1); // Initial stock
                ps.setString(9, rs.getString("primaryImagePath"));
                ps.executeUpdate();

                // Mark request as approved
                PreparedStatement updateStmt = conn.prepareStatement("UPDATE sell_requests SET status='approved' WHERE id=?");
                updateStmt.setInt(1, requestId);
                return updateStmt.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }


    public boolean rejectSellRequest(int requestId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(REJECT_SELL_REQUEST)) {

            stmt.setInt(1, requestId);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    private void setProductParameters(PreparedStatement ps, Product product) throws SQLException {
        ps.setString(1, product.getName());
        ps.setString(2, product.getDescription());
        ps.setString(3, product.getCategory());
        ps.setBigDecimal(4, product.getPrice());
        ps.setBigDecimal(5, product.getWeightGrams());
        ps.setString(6, product.getMaterial());
        ps.setString(7, product.getEra());
        ps.setInt(8, product.getStockQuantity());
        ps.setString(9, product.getPrimaryImagePath());
        ps.setBoolean(10, product.isFeatured());
        ps.setBigDecimal(11, product.getDiscount());
    }


    private Product mapResultSetToProduct(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setDescription(rs.getString("description"));
        product.setCategory(rs.getString("category"));
        product.setPrice(rs.getBigDecimal("price"));
        product.setWeightGrams(rs.getBigDecimal("weight_grams"));
        product.setMaterial(rs.getString("material"));
        product.setEra(rs.getString("era"));
        product.setStockQuantity(rs.getInt("stock_quantity"));
        product.setPrimaryImagePath(rs.getString("image_path"));
        product.setFeatured(rs.getBoolean("featured"));
        product.setDiscount(rs.getBigDecimal("discount"));
        return product;
    }
    
//    public boolean addProductSimple(Product product) {
//    	String sql = "INSERT INTO products (name, description, category, price, weight_grams, material, era, stock_quantity, image_path, featured, discount) " +
//                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
//        try (Connection conn = DBConnection.getConnection(); // your connection method
//             PreparedStatement stmt = conn.prepareStatement(sql)) {
//
//            stmt.setString(1, product.getName());
//            stmt.setString(2, product.getDescription());
//            stmt.setString(3, product.getCategory());
//            stmt.setBigDecimal(4, product.getPrice());
//            stmt.setBigDecimal(5, product.getWeightGrams());
//            stmt.setString(6, product.getMaterial());
//            stmt.setString(7, product.getEra());
//            stmt.setInt(8, product.getStockQuantity());
//            stmt.setString(9, product.getPrimaryImagePath());
//            stmt.setBoolean(10, product.isFeatured());
//            stmt.setBigDecimal(11, product.getDiscount());
//
//            return stmt.executeUpdate() > 0;
//        } catch (Exception e) {
//            e.printStackTrace(); // <== make sure this logs to server console!
//            return false;
//        }
//    }


    public boolean deleteProductById(int id) {
        boolean success = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM products WHERE id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            
            int rows = stmt.executeUpdate();
            success = rows > 0;
        } catch (SQLException | ClassNotFoundException e) { // catch both
            e.printStackTrace();
        }
        return success;
    }
    
    public int getTotalProductCount() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM products";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return count;
    }



    
    
}
