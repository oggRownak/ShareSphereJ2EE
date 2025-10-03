package user;

import dao.Product;
import repository.ProductRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ProductDetailServlet")
public class ProductDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductRepository productRepo = new ProductRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        try {
            if (idParam != null) {
                int id = Integer.parseInt(idParam);
                Product product = productRepo.getProductById(id);

                if (product != null) {
                    request.setAttribute("product", product);
                    request.getRequestDispatcher("/user/product-details.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/UserProductServlet");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/UserProductServlet");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/UserProductServlet");
        }
    }
}
