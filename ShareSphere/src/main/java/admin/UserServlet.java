package admin;

import dao.users;
import repository.userRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            userRepository repo = new userRepository();

            // Get total users count
            int totalUsers = repo.getUserCount();
            request.setAttribute("usersCount", totalUsers);

            // Get list of all users
            List<users> allUsers = repo.getAllUsers();
            request.setAttribute("userList", allUsers);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("usersCount", 0);
            request.setAttribute("userList", null);
        }

        // Forward to dashboard JSP
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
