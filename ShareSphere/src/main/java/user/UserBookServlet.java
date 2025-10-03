package user;

import dao.Book;
import repository.BookRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UserBookServlet")
public class UserBookServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookRepository bookRepo = new BookRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Fetch all books from DB
            List<Book> books = bookRepo.getAllBooks();

            // Debug check
            System.out.println("DEBUG: Fetched " + (books != null ? books.size() : 0) + " books from DB");

            // Send books to JSP
            request.setAttribute("books", books);
            request.getRequestDispatcher("/user/user-book.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error fetching books: " + e.getMessage());
            request.getRequestDispatcher("/user/user-book.jsp").forward(request, response);
        }
    }
}
