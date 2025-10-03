package user;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.users;
import repository.userRepository;

@WebServlet("/userSignupServlet")
public class userSignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form parameters
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        try {
            userRepository repo = new userRepository();

            // Prevent duplicate email
            if (repo.emailExists(email)) {
                request.setAttribute("errorMessage", "Email already exists!");
                request.getRequestDispatcher("signup.jsp").forward(request, response);
                return;
            }

            // Create user object
            users user = new users(username, email, phone, password, null);

            // Save user
            boolean success = repo.addUser(user);

            if (success) {
                response.sendRedirect("login.jsp?success=1");
            } else {
                request.setAttribute("errorMessage", "Signup failed!");
                request.getRequestDispatcher("signup.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while signing up!");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}
