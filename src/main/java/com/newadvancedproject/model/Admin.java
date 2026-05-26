package com.newadvancedproject.model;

public class Admin {
    private int adminId;
    private String username;
    private String password; // This will hold the password (hashed eventually) from DB

    // Default constructor (often needed by frameworks/libraries)
    public Admin() {
    }

    // Constructor to easily create an Admin object with username and password
    public Admin(String username, String password) {
        this.username = username;
        this.password = password;
    }

    // Getter for adminId
    public int getAdminId() {
        return adminId;
    }
    // Setter for adminId
    public void setAdminId(int adminId) {
        this.adminId = adminId;
    }

    // Getter for username
    public String getUsername() {
        return username;
    }
    // Setter for username
    public void setUsername(String username) {
        this.username = username;
    }

    // Getter for password
    public String getPassword() {
        return password;
    }
    // Setter for password
    public void setPassword(String password) {
        this.password = password;
    }
}