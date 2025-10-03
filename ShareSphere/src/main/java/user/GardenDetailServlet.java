package user;

import dao.Garden;
import repository.GardenRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/GardenDetailServlet")
public class GardenDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private GardenRepository gardenRepo = new GardenRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        try {
            if (idParam != null) {
                int id = Integer.parseInt(idParam);
                Garden garden = gardenRepo.getGardenById(id);

                if (garden != null) {
                    request.setAttribute("garden", garden);
                    request.getRequestDispatcher("/user/garden-details.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/UserGardenServlet");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/UserGardenServlet");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/UserGardenServlet");
        }
    }
}
