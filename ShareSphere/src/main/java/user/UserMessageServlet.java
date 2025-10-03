package user;

import dao.Message;
import repository.MessageRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UserMessageServlet")
public class UserMessageServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String messageText = request.getParameter("message");

        Message msg = new Message();
        msg.setName(name);
        msg.setEmail(email);
        msg.setSubject(subject);
        msg.setMessage(messageText);

        MessageRepository repo = new MessageRepository();
        int success = 0;
		try {
			success = MessageRepository.saveMessage(msg);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

        if (success > 0) {
            response.sendRedirect(request.getContextPath() + "/index.jsp?success=1");
        } else {
            response.sendRedirect(request.getContextPath() + "/index.jsp?error=1");
        }
    }
}
