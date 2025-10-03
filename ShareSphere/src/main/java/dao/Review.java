package dao;

import java.sql.Timestamp;

public class Review {
    private int id;
    private String username;      // from users table
    private String profileImage;  // ✅ new field
    private String reviewText;
    private Timestamp createdAt;

    // ✅ Constructors
    public Review() {}

    public Review(int id, String username, String profileImage, String reviewText, Timestamp createdAt) {
        this.id = id;
        this.username = username;
        this.profileImage = profileImage;
        this.reviewText = reviewText;
        this.createdAt = createdAt;
    }

    // ✅ Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getProfileImage() {
        return profileImage;
    }

    public void setProfileImage(String profileImage) {
        this.profileImage = profileImage;
    }

    public String getReviewText() {
        return reviewText;
    }

    public void setReviewText(String reviewText) {
        this.reviewText = reviewText;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
