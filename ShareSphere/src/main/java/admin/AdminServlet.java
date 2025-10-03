package admin;

import dao.admin;
import repository.adminRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            adminRepository repo = new adminRepository();

            // Total admins
            int totalAdmins = repo.getAdminCount();
            request.setAttribute("adminsCount", totalAdmins);

            // List of all admins
            List<admin> allAdmins = repo.getAllAdmins();
            request.setAttribute("adminList", allAdmins);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("adminsCount", 0);
            request.setAttribute("adminList", null);
        }

        request.getRequestDispatcher("/admin/admins.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
