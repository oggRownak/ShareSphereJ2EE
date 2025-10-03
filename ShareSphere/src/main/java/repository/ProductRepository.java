package repository;

import dao.Product;
import dao.dbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductRepository {

    // Insert Product
    public void saveProduct(Product product) throws Exception {
        String sql = "INSERT INTO products (name, cost, description, image_path) VALUES (?, ?, ?, ?)";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, product.getName());
            ps.setString(2, product.getCost());
            ps.setString(3, product.getDescription());
            ps.setString(4, product.getImagePath());
            ps.executeUpdate();
        }
    }

    // Update Product
    public void updateProduct(Product product) throws Exception {
        String sql = "UPDATE products SET name=?, cost=?, description=?, image_path=? WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, product.getName());
            ps.setString(2, product.getCost());
            ps.setString(3, product.getDescription());
            ps.setString(4, product.getImagePath());
            ps.setInt(5, product.getId());
            ps.executeUpdate();
        }
    }

    // Delete Product
    public void deleteProduct(int id) throws Exception {
        String sql = "DELETE FROM products WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    // Get Product by ID
    public Product getProductById(int id) throws Exception {
        String sql = "SELECT * FROM products WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractProduct(rs);
                }
            }
        }
        return null;
    }

    // Get All Products
    public List<Product> getAllProducts() throws Exception {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY id DESC";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractProduct(rs));
            }
        }
        return list;
    }

    // Helper
    private Product extractProduct(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setCost(rs.getString("cost"));
        product.setDescription(rs.getString("description"));
        product.setImagePath(rs.getString("image_path"));
        return product;
    }
    
    //count
    public int getProductCount() throws Exception {
        String sql = "SELECT COUNT(*) FROM products";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }


}
