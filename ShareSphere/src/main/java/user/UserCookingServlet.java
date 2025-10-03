package user;

import dao.Cooking;
import repository.CookingRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UserCookingServlet")
public class UserCookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CookingRepository cookingRepo = new CookingRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Fetch all cooking posts from DB
            List<Cooking> cookings = cookingRepo.getAllCooking();

            // Debug
            System.out.println("DEBUG: Loaded " + (cookings != null ? cookings.size() : 0) + " cooking posts");

            // Send list to JSP
            request.setAttribute("cookings", cookings);
            request.getRequestDispatcher("/user/user-cooking.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error fetching cooking posts: " + e.getMessage());
            request.getRequestDispatcher("/user/user-cooking.jsp").forward(request, response);
        }
    }
}
