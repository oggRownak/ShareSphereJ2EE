package admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/SettingServlet")
public class SettingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get logged-in admin from session
        HttpSession session = request.getSession();
        Object admin = session.getAttribute("admin");

        if (admin == null) {
            // Redirect to login if no admin is logged in
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // Forward to JSP
        request.getRequestDispatcher("/admin/setting.jsp").forward(request, response);
    }
}
