package dao;

public class Product {
    private int id;
    private String name;
    private String cost;
    private String description;
    private String imagePath;

    // Constructors
    public Product() {}

    public Product(int id, String name, String cost, String description, String imagePath) {
        this.id = id;
        this.name = name;
        this.cost = cost;
        this.description = description;
        this.imagePath = imagePath;
    }

    public Product(String name, String cost, String description, String imagePath) {
        this.name = name;
        this.cost = cost;
        this.description = description;
        this.imagePath = imagePath;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCost() { return cost; }
    public void setCost(String cost) { this.cost = cost; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    @Override
    public String toString() {
        return "Product{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", cost='" + cost + '\'' +
                ", description='" + description + '\'' +
                ", imagePath='" + imagePath + '\'' +
                '}';
    }
}
