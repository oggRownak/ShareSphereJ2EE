package admin;

import dao.Message;
import repository.MessageRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminMessageListServlet")
public class AdminMessageListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("AdminMessageListServlet called");

        MessageRepository repo = new MessageRepository();
        try {
            List<Message> messages = repo.getAllMessages();
            System.out.println("Messages fetched: " + messages.size());

            // Set messages as request attribute
            request.setAttribute("messages", messages);

            // Forward to JSP
            request.getRequestDispatcher("/admin/admin-dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to fetch messages");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
