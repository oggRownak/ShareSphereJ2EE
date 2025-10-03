package dao;

public class Book {
    private int id;
    private String name;
    private String author;
    private String description;
    private String imagePath;
    private String pdfPath;

    // Constructors
    public Book() {}

    public Book(int id, String name, String author, String description, String imagePath, String pdfPath) {
        this.id = id;
        this.name = name;
        this.author = author;
        this.description = description;
        this.imagePath = imagePath;
        this.pdfPath = pdfPath;
    }

    public Book(String name, String author, String description, String imagePath, String pdfPath) {
        this.name = name;
        this.author = author;
        this.description = description;
        this.imagePath = imagePath;
        this.pdfPath = pdfPath;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    public String getPdfPath() { return pdfPath; }
    public void setPdfPath(String pdfPath) { this.pdfPath = pdfPath; }

    @Override
    public String toString() {
        return "Book{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", author='" + author + '\'' +
                ", description='" + description + '\'' +
                ", imagePath='" + imagePath + '\'' +
                ", pdfPath='" + pdfPath + '\'' +
                '}';
    }
}
