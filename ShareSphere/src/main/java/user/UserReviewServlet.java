package user;

import dao.Review;
import repository.ReviewRepository;
import dao.users;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UserReviewServlet")
public class UserReviewServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        users loggedUser = session != null ? (users) session.getAttribute("user") : null;

        try {
            List<Review> reviews = ReviewRepository.getAllReviews();
            request.setAttribute("reviews", reviews);
            request.setAttribute("loggedUser", loggedUser); // pass user if logged in
            request.getRequestDispatcher("/user/user-review.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Failed to load reviews", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
