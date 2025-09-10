package com.campusconnect.dao;

import com.campusconnect.model.User;
import com.campusconnect.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    public User getUserByUsername(String username) {
        User user = null;
        String sql = "SELECT * FROM users WHERE username = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setFullName(rs.getString("full_name"));
                user.setDepartment(rs.getString("department"));
                user.setInterests(rs.getString("interests"));
                user.setProfilePicture(rs.getString("profile_picture")); // NEW FIELD
                user.setCreatedAt(rs.getTimestamp("created_at"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
    
    public boolean addUser(User user) {
        String sql = "INSERT INTO users (username, password, email, role, full_name, department, interests, profile_picture) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getPassword());
            stmt.setString(3, user.getEmail());
            stmt.setString(4, user.getRole());
            stmt.setString(5, user.getFullName());
            stmt.setString(6, user.getDepartment());
            stmt.setString(7, user.getInterests());
            stmt.setString(8, user.getProfilePicture()); // NEW FIELD
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setFullName(rs.getString("full_name"));
                user.setDepartment(rs.getString("department"));
                user.setInterests(rs.getString("interests"));
                user.setProfilePicture(rs.getString("profile_picture")); // NEW FIELD
                user.setCreatedAt(rs.getTimestamp("created_at"));
                
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }
    
    public List<User> getUsersByRSVP(int eventId, String rsvpStatus) {
        List<User> users = new ArrayList<>();
        String sql = "SELECT u.* FROM users u " +
                     "JOIN rsvps r ON u.id = r.user_id " +
                     "WHERE r.event_id = ? AND r.status = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            stmt.setString(2, rsvpStatus);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setFullName(rs.getString("full_name"));
                user.setDepartment(rs.getString("department"));
                user.setInterests(rs.getString("interests"));
                user.setProfilePicture(rs.getString("profile_picture")); // NEW FIELD
                user.setCreatedAt(rs.getTimestamp("created_at"));
                
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }
    
    public boolean updateUserProfile(User user) {
        String sql = "UPDATE users SET full_name = ?, department = ?, interests = ?, profile_picture = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, user.getFullName());
            stmt.setString(2, user.getDepartment());
            stmt.setString(3, user.getInterests());
            stmt.setString(4, user.getProfilePicture()); // NEW FIELD
            stmt.setInt(5, user.getId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}