package admin;

import repository.CookingRepository;
import dao.Cooking;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.util.List;

@WebServlet("/CookingServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 15     // 15MB
)
public class CookingServlet extends HttpServlet {

    private CookingRepository cookingRepo;

    @Override
    public void init() {
        cookingRepo = new CookingRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ===== UTF-8 handling =====
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("delete".equals(action)) {
                deleteCooking(request, response);
            } else if ("edit".equals(action)) {
                showEditForm(request, response);
            } else {
                listCooking(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ===== UTF-8 handling =====
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("update".equals(action)) {
                updateCooking(request, response);
            } else {
                saveCooking(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    // ---------------- CRUD ----------------

    private void listCooking(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<Cooking> cookingList = cookingRepo.getAllCooking();
        request.setAttribute("cookingList", cookingList);
        request.getRequestDispatcher("/admin/cook.jsp").forward(request, response);
    }

    private void saveCooking(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        String name = request.getParameter("name");
        String cost = request.getParameter("cost");
        String description = request.getParameter("description");

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);

        Cooking cooking = new Cooking(name, cost, description, imagePath);
        cookingRepo.saveCooking(cooking);

        response.sendRedirect("CookingServlet");
    }

    private void updateCooking(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Cooking cooking = cookingRepo.getCookingById(id);
        if (cooking == null) {
            response.sendRedirect("CookingServlet");
            return;
        }

        cooking.setName(request.getParameter("name"));
        cooking.setCost(request.getParameter("cost"));
        cooking.setDescription(request.getParameter("description"));

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);
        if (imagePath != null && !imagePath.isEmpty()) cooking.setImagePath(imagePath);

        cookingRepo.updateCooking(cooking);
        response.sendRedirect("CookingServlet");
    }

    private void deleteCooking(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        cookingRepo.deleteCooking(id);
        response.sendRedirect("CookingServlet");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Cooking cooking = cookingRepo.getCookingById(id);
        request.setAttribute("editCooking", cooking);
        listCooking(request, response);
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
