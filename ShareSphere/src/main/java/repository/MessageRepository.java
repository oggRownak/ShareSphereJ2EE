package repository;

import dao.Message;
import dao.dbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MessageRepository {

    // Save a new message
    public static int  saveMessage(Message msg) throws Exception {
    	int row = 0;
        String sql = "INSERT INTO messages (name, email, subject, message) VALUES (?, ?, ?, ?)";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, msg.getName());
            ps.setString(2, msg.getEmail());
            ps.setString(3, msg.getSubject());
            ps.setString(4, msg.getMessage());

            row = ps.executeUpdate();
            ps.close();

        } catch (SQLException e) {
        	System.out.println("Error saving messages");
            e.printStackTrace();
        }
        return row;
    }

    // Get all messages
    public static List<Message> getAllMessages() throws Exception {
        List<Message> messages = new ArrayList<>();
        String sql = "SELECT * FROM messages";

        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Message msg = new Message();
                msg.setId(rs.getInt("id"));
                msg.setName(rs.getString("name"));
                msg.setEmail(rs.getString("email"));
                msg.setSubject(rs.getString("subject"));
                msg.setMessage(rs.getString("message"));
                msg.setCreatedAt(rs.getTimestamp("created_at"));

                messages.add(msg);
            }

        } catch (SQLException e) {
        	System.out.println("Error fetching messages");
            e.printStackTrace();
        }
        return messages;
    }

    // Delete message by ID
    public static int deleteMessage(int id) throws Exception {
    	int status = 0;
        String sql = "DELETE FROM messages WHERE id = ?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            status = ps.executeUpdate();
        } catch (SQLException e) {
        	System.out.println("Error deleting messages");
            e.printStackTrace();
        }
        return status;
    }
}
