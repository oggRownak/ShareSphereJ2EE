package repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dao.admin;
import dao.dbConnection;

public class adminRepository {

    private Connection con;

    public adminRepository() throws Exception {
        this.con = dbConnection.getConnection();
    }

    // Create admin, return true if success
    public boolean create(admin admin) throws SQLException {
        // Check duplicates first
        if (existsByUsername(admin.getUsername()) || existsByEmail(admin.getEmail())) {
            return false;
        }

        String sql = "INSERT INTO admins (username, email, password, role, profile_image, created_at) VALUES (?, ?, ?, ?, ?, NOW())";
        try (PreparedStatement stmt = this.con.prepareStatement(sql)) {
            stmt.setString(1, admin.getUsername());
            stmt.setString(2, admin.getEmail());
            stmt.setString(3, admin.getPassword());
            stmt.setString(4, admin.getRole());
            stmt.setString(5, admin.getProfileImage());
            int rows = stmt.executeUpdate();
            return rows > 0;
        }
    }

    // Check if username exists
    public boolean existsByUsername(String username) throws SQLException {
        String sql = "SELECT 1 FROM admins WHERE username=?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();
            return rs.next();
        }
    }

    // Check if email exists
    public boolean existsByEmail(String email) throws SQLException {
        String sql = "SELECT 1 FROM admins WHERE email=?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            return rs.next();
        }
    }

    // Update admin
    public void update(admin admin) throws SQLException {
        String sql = "UPDATE admins SET username=?, email=?, password=?, role=?, profile_image=? WHERE admin_id=?";
        try (PreparedStatement stmt = this.con.prepareStatement(sql)) {
            stmt.setString(1, admin.getUsername());
            stmt.setString(2, admin.getEmail());
            stmt.setString(3, admin.getPassword());
            stmt.setString(4, admin.getRole());
            stmt.setString(5, admin.getProfileImage());
            stmt.setInt(6, admin.getId());
            stmt.executeUpdate();
        }
    }

    // Delete admin
    public void delete(int admin_id) throws SQLException {
        String sql = "DELETE FROM admins WHERE admin_id=?";
        try (PreparedStatement stmt = this.con.prepareStatement(sql)) {
            stmt.setInt(1, admin_id);
            stmt.executeUpdate();
        }
    }

    // Login admin
    public admin login(String adminUsername, String adminPassword) {
        admin foundAdmin = null;
        String sql = "SELECT * FROM admins WHERE username = ? AND password = ?";
        try (PreparedStatement stmt = this.con.prepareStatement(sql)) {
            stmt.setString(1, adminUsername);
            stmt.setString(2, adminPassword);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                foundAdmin = new admin();
                foundAdmin.setId(rs.getInt("admin_id"));
                foundAdmin.setUsername(rs.getString("username"));
                foundAdmin.setEmail(rs.getString("email"));
                foundAdmin.setRole(rs.getString("role"));
                foundAdmin.setProfileImage(rs.getString("profile_image"));
                foundAdmin.setCreatedAt(rs.getTimestamp("created_at"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return foundAdmin;
    }

    // Count total admins
    public int getAdminCount() {
        String sql = "SELECT COUNT(*) FROM admins";
        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Get list of all admins
    public List<admin> getAllAdmins() throws SQLException {
        List<admin> list = new ArrayList<>();
        String sql = "SELECT * FROM admins ORDER BY admin_id DESC";
        try (PreparedStatement stmt = con.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                admin a = new admin();
                a.setId(rs.getInt("admin_id"));
                a.setUsername(rs.getString("username"));
                a.setEmail(rs.getString("email"));
                a.setRole(rs.getString("role"));
                a.setProfileImage(rs.getString("profile_image"));
                a.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(a);
            }
        }
        return list;
    }
}
