package admin;

import dao.admin;
import repository.adminRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet("/UpdateAdminServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1MB
        maxFileSize = 10 * 1024 * 1024,  // 10MB
        maxRequestSize = 20 * 1024 * 1024
)
public class UpdateAdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        admin loggedAdmin = (admin) session.getAttribute("admin");

        if (loggedAdmin == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String username = request.getParameter("adminUsername");
        String password = request.getParameter("adminPassword");

        Part filePart = request.getPart("adminImage");
        String fileName = null;

        if (filePart != null && filePart.getSize() > 0) {
            String uploadDir = getServletContext().getRealPath("/uploads/admins");
            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();

            fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            filePart.write(uploadDir + File.separator + fileName);
            fileName = "uploads/admins/" + fileName; // save relative path to DB
        } else {
            fileName = loggedAdmin.getProfileImage(); // keep existing if no file
        }

        try {
            adminRepository repo = new adminRepository();
            loggedAdmin.setUsername(username != null ? username : loggedAdmin.getUsername());
            if (password != null && !password.isEmpty()) {
                loggedAdmin.setPassword(password);
            }
            loggedAdmin.setProfileImage(fileName);

            repo.update(loggedAdmin);

            session.setAttribute("admin", loggedAdmin);
            response.sendRedirect(request.getContextPath() + "/admin/setting.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error updating profile: " + e.getMessage());
            request.getRequestDispatcher("/admin/setting.jsp").forward(request, response);
        }
    }
}
