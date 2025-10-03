package user;

import dao.Review;
import dao.users;
import repository.ReviewRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.Instant;

@WebServlet("/AddReviewServlet")
public class AddReviewServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8"); // Ensure Unicode input
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        users currentUser = (users) session.getAttribute("user");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String reviewText = request.getParameter("reviewText");
        if (reviewText == null || reviewText.trim().isEmpty()) {
            session.setAttribute("errorMessage", "Review cannot be empty!");
            response.sendRedirect(request.getContextPath() + "/user/user-review.jsp#share");
            return;
        }

        try {
            Review review = new Review();
            review.setUsername(currentUser.getUsername()); // Save username
            review.setReviewText(reviewText.trim());
            review.setCreatedAt(Timestamp.from(Instant.now()));

            boolean saved = ReviewRepository.saveReview(review);

            if (saved) {
                session.setAttribute("successMessage", "Review submitted successfully!");
            } else {
                session.setAttribute("errorMessage", "Failed to submit review!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "An error occurred while submitting review!");
        }

        response.sendRedirect(request.getContextPath() + "/user/user-review.jsp#share");
    }
}
