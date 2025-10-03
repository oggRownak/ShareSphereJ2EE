package admin;

import dao.Review;
import repository.ReviewRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/FeedbackServlet")
public class FeedbackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Fetch all reviews from DB
            List<Review> reviews = ReviewRepository.getAllReviews();
            request.setAttribute("reviews", reviews);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("reviews", null);
        }

        // Forward to JSP
        request.getRequestDispatcher("/admin/feedback.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String reviewIdParam = request.getParameter("id");

        if ("delete".equals(action) && reviewIdParam != null) {
            try {
                int reviewId = Integer.parseInt(reviewIdParam);
                ReviewRepository.deleteReview(reviewId);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Redirect back to the same page
        response.sendRedirect(request.getContextPath() + "/FeedbackServlet");
    }
}
