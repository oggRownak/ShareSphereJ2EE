package repository;

import dao.Garden;
import dao.dbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GardenRepository {

    // Insert
    public void saveGarden(Garden garden) throws Exception {
        String sql = "INSERT INTO garden_posts (name, cost, description, image_path) VALUES (?, ?, ?, ?)";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, garden.getName());
            ps.setDouble(2, garden.getCost());
            ps.setString(3, garden.getDescription());
            ps.setString(4, garden.getImagePath());
            ps.executeUpdate();
        }
    }

    // Update
    public void updateGarden(Garden garden) throws Exception {
        String sql = "UPDATE garden_posts SET name=?, cost=?, description=?, image_path=? WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, garden.getName());
            ps.setDouble(2, garden.getCost());
            ps.setString(3, garden.getDescription());
            ps.setString(4, garden.getImagePath());
            ps.setInt(5, garden.getId());
            ps.executeUpdate();
        }
    }

    // Delete
    public void deleteGarden(int id) throws Exception {
        String sql = "DELETE FROM garden_posts WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    // Get by ID
    public Garden getGardenById(int id) throws Exception {
        String sql = "SELECT * FROM garden_posts WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return extractGarden(rs);
            }
        }
        return null;
    }

    // Get all
    public List<Garden> getAllGardens() throws Exception {
        List<Garden> list = new ArrayList<>();
        String sql = "SELECT * FROM garden_posts ORDER BY id DESC";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(extractGarden(rs));
        }
        return list;
    }

    // Helper
    private Garden extractGarden(ResultSet rs) throws SQLException {
        Garden g = new Garden();
        g.setId(rs.getInt("id"));
        g.setName(rs.getString("name"));
        g.setCost(rs.getDouble("cost"));
        g.setDescription(rs.getString("description"));
        g.setImagePath(rs.getString("image_path"));
        return g;
    }
    
    
    //count
    public int getGardenCount() throws Exception {
        String sql = "SELECT COUNT(*) FROM garden_posts";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

}
