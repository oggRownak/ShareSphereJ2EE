package admin;

import dao.Garden;
import repository.GardenRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.util.List;

@WebServlet("/GardenServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
        maxFileSize = 1024 * 1024 * 10,       // 10 MB
        maxRequestSize = 1024 * 1024 * 15     // 15 MB
)
public class GardenServlet extends HttpServlet {

    private GardenRepository gardenRepo;

    @Override
    public void init() {
        gardenRepo = new GardenRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("delete".equals(action)) {
                deleteGarden(request, response);
            } else if ("edit".equals(action)) {
                showEditForm(request, response);
            } else {
                listGardens(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("update".equals(action)) {
                updateGarden(request, response);
            } else {
                saveGarden(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    // ------------------- CRUD methods -------------------

    private void listGardens(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<Garden> gardens = gardenRepo.getAllGardens();
        request.setAttribute("gardens", gardens);
        request.getRequestDispatcher("/admin/garden.jsp").forward(request, response);
    }

    private void saveGarden(HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        // Get form fields
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String costStr = request.getParameter("cost");

        double cost = 0.0;
        if (costStr != null && !costStr.trim().isEmpty()) {
            cost = Double.parseDouble(costStr);
        }

        // Handle file upload
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);

        // Create Garden object
        Garden garden = new Garden();
        garden.setName(name);
        garden.setDescription(description);
        garden.setCost(cost);
        garden.setImagePath(imagePath);

        // Save to DB
        gardenRepo.saveGarden(garden);

        response.sendRedirect("GardenServlet");
    }

    private void updateGarden(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Garden garden = gardenRepo.getGardenById(id);
        if (garden == null) {
            response.sendRedirect("GardenServlet");
            return;
        }

        garden.setName(request.getParameter("name"));
        garden.setDescription(request.getParameter("description"));
        garden.setCost(Double.parseDouble(request.getParameter("cost")));

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);
        if (imagePath != null && !imagePath.isEmpty()) {
            garden.setImagePath(imagePath);
        }

        gardenRepo.updateGarden(garden);
        response.sendRedirect("GardenServlet");
    }

    private void deleteGarden(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        gardenRepo.deleteGarden(id);
        response.sendRedirect("GardenServlet");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Garden garden = gardenRepo.getGardenById(id);
        request.setAttribute("editGarden", garden);
        listGardens(request, response);
    }

    // ------------------- File upload helper -------------------

    private String uploadFile(Part part, String uploadPath) throws IOException {
        if (part != null && part.getSize() > 0) {
            String fileName = System.currentTimeMillis() + "_" + new File(part.getSubmittedFileName()).getName();
            String filePath = uploadPath + File.separator + fileName;
            part.write(filePath);
            return "uploads/" + fileName; // relative path for DB
        }
        return null;
    }
}
