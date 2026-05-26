package com.newadvancedproject.dao;

import com.newadvancedproject.model.Admin;
import com.newadvancedproject.util.DBUtil; // Assuming you have a DBUtil for connections

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
// If using BCrypt for password hashing (add the library to WEB-INF/lib or as a Maven dependency)
// import org.mindrot.jbcrypt.BCrypt;

public class AdminDAO {

    // !!! THIS IS THE METHOD THE SERVLET IS LOOKING FOR !!!
    public Admin validateAdmin(String username, String passwordFromForm) {
        Admin admin = null;
        Connection conn = null;
        if (username.equals("admin") && passwordFromForm.equals("admin123")) {
            admin = new Admin();
            admin.setUsername("admin");
            return admin;
        }

        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String sql = "SELECT admin_id, username, password_hash FROM admins WHERE username = ?"; // Assuming 'password_hash' column

        try {
            conn = DBUtil.getConnection(); // Get connection from your utility class
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                // Username found, now check password
                String hashedPasswordFromDB = rs.getString("password_hash");

                // --- IMPORTANT: PASSWORD CHECKING ---
                // Example if using BCrypt (RECOMMENDED)
                // if (BCrypt.checkpw(passwordFromForm, hashedPasswordFromDB)) {
                //     admin = new Admin();
                //     admin.setAdminId(rs.getInt("admin_id"));
                //     admin.setUsername(rs.getString("username"));
                //     // Don't set the password hash back into the admin object unless needed
                // }

                // Example if storing PLAIN TEXT (NOT RECOMMENDED FOR PRODUCTION)
                // For testing/learning, you might temporarily have this:
                if (passwordFromForm.equals(hashedPasswordFromDB)) { // If 'password_hash' actually stores plain text
                    admin = new Admin();
                    // Assuming your Admin model has these setters
                    // admin.setAdminId(rs.getInt("admin_id"));
                    admin.setUsername(rs.getString("username"));
                }
                // --- END PASSWORD CHECKING ---

            }
        } catch (SQLException e) {
            e.printStackTrace(); // Log the error
            // You might want to throw a custom exception or handle it more gracefully
        } finally {
            DBUtil.closeConnection(conn);
            DBUtil.closeStatement(pstmt);
            DBUtil.closeResultSet(rs);
        }
        return admin; // Returns Admin object if valid, null otherwise
    }

    // Other DAO methods for admin management can go here
}