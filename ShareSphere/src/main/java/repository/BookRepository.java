package repository;

import dao.Book; 
import dao.dbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookRepository {

    // Insert Book
    public void saveBook(Book book) throws Exception {
        String sql = "INSERT INTO books (name, author, description, image_path, pdf_path) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, book.getName());
            ps.setString(2, book.getAuthor());
            ps.setString(3, book.getDescription());
            ps.setString(4, book.getImagePath());
            ps.setString(5, book.getPdfPath());
            ps.executeUpdate();
        }
    }

    // Update Book
    public void updateBook(Book book) throws Exception {
        String sql = "UPDATE books SET name=?, author=?, description=?, image_path=?, pdf_path=? WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, book.getName());
            ps.setString(2, book.getAuthor());
            ps.setString(3, book.getDescription());
            ps.setString(4, book.getImagePath());
            ps.setString(5, book.getPdfPath());
            ps.setInt(6, book.getId());
            ps.executeUpdate();
        }
    }

    // Delete Book
    public void deleteBook(int id) throws Exception {
        String sql = "DELETE FROM books WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    // Get Book by ID
    public Book getBookById(int id) throws Exception {
        String sql = "SELECT * FROM books WHERE id=?";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractBook(rs);
                }
            }
        }
        return null;
    }

    // Get All Books
    public List<Book> getAllBooks() throws Exception {
        List<Book> list = new ArrayList<>();
        String sql = "SELECT * FROM books ORDER BY id DESC";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(extractBook(rs));
            }
        }
        return list;
    }

    // Helper method
    private Book extractBook(ResultSet rs) throws SQLException {
        Book book = new Book();
        book.setId(rs.getInt("id"));
        book.setName(rs.getString("name"));
        book.setAuthor(rs.getString("author"));
        book.setDescription(rs.getString("description"));
        book.setImagePath(rs.getString("image_path"));
        book.setPdfPath(rs.getString("pdf_path"));
        return book;
    }
    
    
    //count
    public int getBookCount() throws Exception {
        String sql = "SELECT COUNT(*) FROM books";
        try (Connection conn = dbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            System.out.println("DEBUG: Executing query: " + sql);

            if (rs.next()) {
                int count = rs.getInt(1);
                System.out.println("DEBUG: Count returned: " + count);
                return count;
            } else {
                System.out.println("DEBUG: ResultSet is empty");
            }
        }
        return 0;
    }



}
