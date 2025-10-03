package user;

import dao.Cooking;
import repository.CookingRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/CookingDetailServlet")
public class CookingDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CookingRepository cookingRepo = new CookingRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        try {
            if (idParam != null) {
                int id = Integer.parseInt(idParam);
                Cooking cooking = cookingRepo.getCookingById(id);

                if (cooking != null) {
                    request.setAttribute("cooking", cooking);
                    request.getRequestDispatcher("/user/cooking-details.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/UserCookingServlet");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/UserCookingServlet");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/UserCookingServlet");
        }
    }
}
