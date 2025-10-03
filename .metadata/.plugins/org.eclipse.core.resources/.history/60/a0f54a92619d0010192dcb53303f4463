package user;

import dao.Garden;
import repository.GardenRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UserGardenServlet")
public class UserGardenServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private GardenRepository gardenRepo = new GardenRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Fetch all garden posts from DB
            List<Garden> gardens = gardenRepo.getAllGardens();

            // Debug log
            System.out.println("DEBUG: Fetched " + (gardens != null ? gardens.size() : 0) + " gardens from DB");

            // Send gardens to JSP
            request.setAttribute("gardens", gardens);
            request.getRequestDispatcher("/user/user-garden.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error fetching garden posts: " + e.getMessage());
            request.getRequestDispatcher("/user/user-garden.jsp").forward(request, response);
        }
    }
}
