package repository;

import dao.Cooking; 
import dao.dbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CookingRepository {

    // Insert Cooking
    public void saveCooking(Cooking cooking) throws Exception {
        String sql = "INSERT INTO cooking_posts (name, cost, description, image_path) VALUES (?, ?, ?, ?)";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, cooking.getName());
            ps.setString(2, cooking.getCost());   // cost as String (same as ProductRepository)
            ps.setString(3, cooking.getDescription());
            ps.setString(4, cooking.getImagePath());
            ps.executeUpdate();
        }
    }

    // Update Cooking
    public void updateCooking(Cooking cooking) throws Exception {
        String sql = "UPDATE cooking_posts SET name=?, cost=?, description=?, image_path=? WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, cooking.getName());
            ps.setString(2, cooking.getCost());   // cost as String
            ps.setString(3, cooking.getDescription());
            ps.setString(4, cooking.getImagePath());
            ps.setInt(5, cooking.getId());
            ps.executeUpdate();
        }
    }

    // Delete Cooking
    public void deleteCooking(int id) throws Exception {
        String sql = "DELETE FROM cooking_posts WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    // Get Cooking by ID
    public Cooking getCookingById(int id) throws Exception {
        String sql = "SELECT * FROM cooking_posts WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractCooking(rs);
                }
            }
        }
        return null;
    }

    // Get All Cooking
    public List<Cooking> getAllCooking() throws Exception {
        List<Cooking> list = new ArrayList<>();
        String sql = "SELECT * FROM cooking_posts ORDER BY id DESC";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractCooking(rs));
            }
        }
        return list;
    }

    // Helper
    private Cooking extractCooking(ResultSet rs) throws SQLException {
        Cooking cooking = new Cooking();
        cooking.setId(rs.getInt("id"));
        cooking.setName(rs.getString("name"));
        cooking.setCost(rs.getString("cost"));   // cost as String
        cooking.setDescription(rs.getString("description"));
        cooking.setImagePath(rs.getString("image_path"));
        return cooking;
    }
    
    //count
    public int getCookingCount() throws Exception {
        String sql = "SELECT COUNT(*) FROM cooking_posts";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

}
