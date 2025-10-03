package adminlogin;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import repository.adminRepository;
import dao.admin;

@WebServlet("/adminLoginServlet")
public class adminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("adminUsername");
        String password = request.getParameter("adminPassword");

        adminRepository repo = null;
		try {
			repo = new adminRepository();
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
        admin loggedAdmin = repo.login(username, password);

        if (loggedAdmin != null) {
            // ✅ Save admin object in session
            HttpSession session = request.getSession();
            session.setAttribute("admin", loggedAdmin);

            // Redirect to admin dashboard
            response.sendRedirect(request.getContextPath() + "/AdminDashboardServlet");
        } else {
            // ❌ Invalid login
            request.setAttribute("errorMessage", "Invalid username or password!");
            request.getRequestDispatcher("adminlogin.jsp").forward(request, response);
        }
    }
}
