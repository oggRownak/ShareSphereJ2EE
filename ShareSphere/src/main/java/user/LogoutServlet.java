package user;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false); // don't create if not exists
        if (session != null) {
            session.invalidate(); // clear session
        }

        // Redirect to settings page or login page after logout
        String redirectPage = request.getParameter("redirect");
        if (redirectPage != null && !redirectPage.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/" + redirectPage);
        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        }
    }
}
