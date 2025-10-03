package admin;

import repository.BookRepository;
import dao.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.util.List;

@WebServlet("/BookServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
        maxFileSize = 1024 * 1024 * 10,       // 10 MB
        maxRequestSize = 1024 * 1024 * 15     // 15 MB
)
public class BookServlet extends HttpServlet {

    private BookRepository bookRepo;

    @Override
    public void init() {
        bookRepo = new BookRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("delete".equals(action)) {
                deleteBook(request, response);
            } else if ("edit".equals(action)) {
                showEditForm(request, response);
            } else {
                listBooks(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Ensure UTF-8 is used for all text
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        try {
            if ("update".equals(action)) {
                updateBook(request, response);
            } else {
                saveBook(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    // ------------------- CRUD methods -------------------

    private void listBooks(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<Book> books = bookRepo.getAllBooks();
        request.setAttribute("books", books);
        request.getRequestDispatcher("/admin/books.jsp").forward(request, response);
    }

    private void saveBook(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        String name = request.getParameter("name");
        String author = request.getParameter("author");
        String description = request.getParameter("description");

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);
        String pdfPath = uploadFile(request.getPart("pdf"), uploadPath);

        Book book = new Book(name, author, description, imagePath, pdfPath);
        bookRepo.saveBook(book);

        response.sendRedirect("BookServlet");
    }

    private void updateBook(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Book book = bookRepo.getBookById(id);
        if (book == null) {
            response.sendRedirect("BookServlet");
            return;
        }

        book.setName(request.getParameter("name"));
        book.setAuthor(request.getParameter("author"));
        book.setDescription(request.getParameter("description"));

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imagePath = uploadFile(request.getPart("image"), uploadPath);
        String pdfPath = uploadFile(request.getPart("pdf"), uploadPath);
        if (imagePath != null && !imagePath.isEmpty()) book.setImagePath(imagePath);
        if (pdfPath != null && !pdfPath.isEmpty()) book.setPdfPath(pdfPath);

        bookRepo.updateBook(book);
        response.sendRedirect("BookServlet");
    }

    private void deleteBook(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        bookRepo.deleteBook(id);
        response.sendRedirect("BookServlet");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Book book = bookRepo.getBookById(id);
        request.setAttribute("editBook", book);
        listBooks(request, response);
    }

    // ------------------- File upload helper -------------------

    private String uploadFile(Part part, String uploadPath) throws IOException {
        if (part != null && part.getSize() > 0) {
            String fileName = new File(part.getSubmittedFileName()).getName();
            String filePath = uploadPath + File.separator + fileName;
            part.write(filePath);
            return "uploads/" + fileName; // relative path for DB
        }
        return null;
    }
}
