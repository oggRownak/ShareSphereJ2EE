package user;

import dao.dbConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/GetReviewServlet")
public class GetReviewServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try (Connection conn = dbConnection.getConnection();
             PrintWriter out = response.getWriter()) {

            String sql = "SELECT r.review_text, r.created_at, u.username, u.profile_image " +
                         "FROM reviews r " +
                         "JOIN users u ON r.user_id = u.id " +
                         "ORDER BY r.created_at DESC";

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String username = rs.getString("username");
                String profileImage = rs.getString("profile_image");
                String text = rs.getString("review_text");
                String createdAt = rs.getString("created_at");

                out.println("<div class='review-card'>");
                out.println("<img src='" + (profileImage != null ? profileImage : "../images/profile.webp") + "' alt='User Profile' />");
                out.println("<h4>" + username + "</h4>");
                out.println("<p>" + text + "</p>");
                out.println("<small>" + createdAt + "</small>");
                out.println("</div>");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
