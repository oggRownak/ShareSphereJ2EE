package user;

import dao.users;
import repository.userRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;

@WebServlet("/UserProfileUpdateServlet")
@MultipartConfig
public class UserProfileUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get userId from form
        String userIdStr = request.getParameter("userId");
        if (userIdStr == null || userIdStr.trim().isEmpty()) {
            session.setAttribute("errorMessage", "User ID is missing.");
            response.sendRedirect(request.getContextPath() + "/user/setting.jsp");
            return;
        }

        int userId;
        try {
            userId = Integer.parseInt(userIdStr);
        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Invalid user ID.");
            response.sendRedirect(request.getContextPath() + "/user/setting.jsp");
            return;
        }

        userRepository repo = new userRepository();
        users userToUpdate = repo.getUserById(userId);
        if (userToUpdate == null) {
            session.setAttribute("errorMessage", "User not found.");
            response.sendRedirect(request.getContextPath() + "/user/setting.jsp");
            return;
        }

        // Verify current password
        String currentPassword = request.getParameter("currentPassword");
        if (currentPassword == null || !userToUpdate.getPassword().equals(currentPassword)) {
            session.setAttribute("errorMessage", "Current password is incorrect!");
            response.sendRedirect(request.getContextPath() + "/user/setting.jsp");
            return;
        }

        // Update username if provided
        String username = request.getParameter("username");
        if (username != null && !username.trim().isEmpty()) {
            userToUpdate.setUsername(username.trim());
        }

        // Update password if provided
        String newPassword = request.getParameter("newPassword");
        if (newPassword != null && !newPassword.trim().isEmpty()) {
            userToUpdate.setPassword(newPassword.trim());
        }

        // Handle profile image upload
        Part filePart = request.getPart("profileImage");
        if (filePart != null && filePart.getSize() > 0) {
            String originalFileName = new File(filePart.getSubmittedFileName()).getName();
            String extension = "";
            int i = originalFileName.lastIndexOf('.');
            if (i > 0) {
                extension = originalFileName.substring(i);
            }
            String fileName = "user_" + userId + "_" + System.currentTimeMillis() + extension;

            // Save inside webapp/uploads
            String uploadPath = getServletContext().getRealPath("/uploads");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }

            File file = new File(uploadDir, fileName);
            try (InputStream input = filePart.getInputStream()) {
                Files.copy(input, file.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
            } catch (IOException e) {
                e.printStackTrace();
                session.setAttribute("errorMessage", "Failed to upload profile image.");
                response.sendRedirect(request.getContextPath() + "/user/setting.jsp");
                return;
            }

            // Save only file name in DB/session
            userToUpdate.setProfileImage(fileName);
        }

        // Update user in DB
        boolean updated = repo.updateUser(userToUpdate);

        if (updated) {
            // Update session user object
            users sessionUser = (users) session.getAttribute("user");
            if (sessionUser != null && sessionUser.getId() == userId) {
                session.setAttribute("user", userToUpdate);
            }
            session.setAttribute("successMessage", "Profile updated successfully!");
        } else {
            session.setAttribute("errorMessage", "Failed to update profile!");
        }

        response.sendRedirect(request.getContextPath() + "/user/setting.jsp");
    }
}
