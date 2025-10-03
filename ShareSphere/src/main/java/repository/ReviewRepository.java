package repository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import dao.Review;
import dao.dbConnection;

public class ReviewRepository {

    // ✅ Save a review
    public static boolean saveReview(Review review) throws Exception {
        String sql = "INSERT INTO reviews(username, review_text, created_at) VALUES (?, ?, ?)";
        try (Connection con = dbConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, review.getUsername());   // username stored
            ps.setString(2, review.getReviewText());
            ps.setTimestamp(3, review.getCreatedAt());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ Get all reviews with profile image (JOIN users)
    public static List<Review> getAllReviews() throws Exception {
        List<Review> list = new ArrayList<>();

        String sql = "SELECT r.id, r.username, r.review_text, r.created_at, u.profile_image " +
                     "FROM reviews r " +
                     "LEFT JOIN users u ON r.username = u.username " +
                     "ORDER BY r.created_at DESC";

        try (Connection con = dbConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Review r = new Review();
                r.setId(rs.getInt("id"));
                r.setUsername(rs.getString("username"));
                r.setProfileImage(rs.getString("profile_image")); // ✅ now safe
                r.setReviewText(rs.getString("review_text"));
                r.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // ✅ Delete review by ID
    public static boolean deleteReview(int reviewId) throws Exception {
        String sql = "DELETE FROM reviews WHERE id=?";
        try (Connection con = dbConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reviewId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ Get single review by ID (with profile image)
    public static Review getReviewById(int reviewId) throws Exception {
        String sql = "SELECT r.id, r.username, r.review_text, r.created_at, u.profile_image " +
                     "FROM reviews r " +
                     "LEFT JOIN users u ON r.username = u.username " +
                     "WHERE r.id=?";

        try (Connection con = dbConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reviewId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Review r = new Review();
                    r.setId(rs.getInt("id"));
                    r.setUsername(rs.getString("username"));
                    r.setProfileImage(rs.getString("profile_image"));
                    r.setReviewText(rs.getString("review_text"));
                    r.setCreatedAt(rs.getTimestamp("created_at"));
                    return r;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
