package admin;

import repository.BookRepository;
import repository.CookingRepository;
import repository.ProductRepository;
import repository.GardenRepository;
import repository.userRepository;
import repository.adminRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            BookRepository bookRepo = new BookRepository();
            ProductRepository productRepo = new ProductRepository();
            GardenRepository gardenRepo = new GardenRepository();
            CookingRepository cookingRepo = new CookingRepository();
            userRepository userRepo = new userRepository();
            adminRepository adminRepo = new adminRepository();

            request.setAttribute("bookCount", bookRepo.getBookCount());
            request.setAttribute("productCount", productRepo.getProductCount());
            request.setAttribute("gardenCount", gardenRepo.getGardenCount());
            request.setAttribute("cookingCount", cookingRepo.getCookingCount());
            request.setAttribute("usersCount", userRepo.getUserCount());
            request.setAttribute("adminsCount", adminRepo.getAdminCount());

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error fetching dashboard data: " + e.getMessage());
        }

        request.getRequestDispatcher("/admin/admin-dashboard.jsp").forward(request, response);
    }
}
