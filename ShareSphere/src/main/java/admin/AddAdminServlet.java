package admin;

import dao.admin;
import repository.adminRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/AddAdminServlet")
public class AddAdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String username = request.getParameter("newAdminUsername");
        String email = request.getParameter("newAdminEmail");
        String password = request.getParameter("newAdminPassword");

        if (username == null || username.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {

            session.setAttribute("errorMessage", "All fields are required!");
            response.sendRedirect(request.getContextPath() + "/admin/setting.jsp");
            return;
        }

        admin newAdmin = new admin();
        newAdmin.setUsername(username.trim());
        newAdmin.setEmail(email.trim());
        newAdmin.setPassword(password.trim());
        newAdmin.setRole("MODERATOR"); // default role
        newAdmin.setProfileImage("images/profile.webp"); // default profile image

        try {
            adminRepository repo = new adminRepository();
            boolean created = repo.create(newAdmin);
            if (created) {
                session.setAttribute("successMessage", "Admin added successfully!");
            } else {
                session.setAttribute("errorMessage", "Failed to add admin. Username or Email already exists!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/admin/setting.jsp");
    }
}
