package admin;

import repository.ProductRepository;
import dao.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.util.List;

@WebServlet("/ProductServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 15     // 15MB
)
public class ProductServlet extends HttpServlet {

    private ProductRepository productRepo;

    @Override
    public void init() {
        productRepo = new ProductRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ===== Add UTF-8 handling =====
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("delete".equals(action)) {
                deleteProduct(request, response);
            } else if ("edit".equals(action)) {
                showEditForm(request, response);
            } else {
                listProducts(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ===== Add UTF-8 handling =====
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("update".equals(action)) {
                updateProduct(request, response);
            } else {
                saveProduct(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    // ---------------- CRUD ----------------

    private void listProducts(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<Product> products = productRepo.getAllProducts();
        request.setAttribute("products", products);
        request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
    }

    private void saveProduct(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        String name = request.getParameter("name");
        String cost = request.getParameter("cost");
        String description = request.getParameter("description");

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);

        Product product = new Product(name, cost, description, imagePath);
        productRepo.saveProduct(product);

        response.sendRedirect("ProductServlet");
    }

    private void updateProduct(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Product product = productRepo.getProductById(id);
        if (product == null) {
            response.sendRedirect("ProductServlet");
            return;
        }

        product.setName(request.getParameter("name"));
        product.setCost(request.getParameter("cost"));
        product.setDescription(request.getParameter("description"));

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);
        if (imagePath != null && !imagePath.isEmpty()) product.setImagePath(imagePath);

        productRepo.updateProduct(product);
        response.sendRedirect("ProductServlet");
    }

    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        productRepo.deleteProduct(id);
        response.sendRedirect("ProductServlet");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Product product = productRepo.getProductById(id);
        request.setAttribute("editProduct", product);
        listProducts(request, response);
    }

    // ---------------- File Upload ----------------

    private String uploadFile(Part part, String uploadPath) throws IOException {
        if (part != null && part.getSize() > 0) {
            String fileName = new File(part.getSubmittedFileName()).getName();
            String filePath = uploadPath + File.separator + fileName;
            part.write(filePath);
            return "uploads/" + fileName;
        }
        return null;
    }
}
