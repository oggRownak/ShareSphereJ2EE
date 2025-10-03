package user;

import dao.Product;
import repository.ProductRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UserProductServlet")
public class UserProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductRepository productRepo = new ProductRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Fetch all products from DB
            List<Product> products = productRepo.getAllProducts();

            // Debug check
            System.out.println("DEBUG: Fetched " + (products != null ? products.size() : 0) + " products from DB");

            // Send products to JSP
            request.setAttribute("products", products);
            request.getRequestDispatcher("/user/user-product.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error fetching products: " + e.getMessage());
            request.getRequestDispatcher("/user/user-product.jsp").forward(request, response);
        }
    }
}
