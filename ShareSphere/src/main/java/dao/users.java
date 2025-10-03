package dao;

public class users {
    private int id;
    private String username;
    private String email;
    private String phone;
    private String password;
    private String profileImage;   // optional profile image
    private String createdAt;

    // Full constructor
    public users(int id, String username, String email, String phone, String password, String profileImage, String createdAt) {
        this.id = id;
        this.username = username;
        this.email = email;
        this.phone = phone;
        this.password = password;
        this.profileImage = profileImage;
        this.createdAt = createdAt;
    }

    // Constructor for signup (without id & createdAt)
    public users(String username, String email, String phone, String password, String profileImage) {
        this.username = username;
        this.email = email;
        this.phone = phone;
        this.password = password;
        this.profileImage = profileImage;
    }

    // Default constructor
    public users() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getProfileImage() { return profileImage; }
    public void setProfileImage(String profileImage) { this.profileImage = profileImage; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
}
