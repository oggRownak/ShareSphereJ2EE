package user;

import dao.Book;
import repository.BookRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/BookDetailServlet")
public class BookDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookRepository bookRepo = new BookRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        try {
            if (idParam != null) {
                int id = Integer.parseInt(idParam);
                Book book = bookRepo.getBookById(id);
                if (book != null) {
                    request.setAttribute("book", book);
                    request.getRequestDispatcher("/user/book-details.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/UserBookServlet");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/UserBookServlet");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/UserBookServlet");
        }
    }
}
