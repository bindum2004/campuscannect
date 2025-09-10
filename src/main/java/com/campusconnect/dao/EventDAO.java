package com.campusconnect.dao;

import com.campusconnect.model.Event;
import com.campusconnect.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {
    public List<Event> getAllEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, c.name as club_name, u.full_name as creator_name " +
                     "FROM events e LEFT JOIN clubs c ON e.club_id = c.id " +
                     "LEFT JOIN users u ON e.created_by = u.id " +
                     "ORDER BY e.event_date ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setClubId(rs.getInt("club_id"));
                event.setClubName(rs.getString("club_name"));
                event.setEventDate(rs.getTimestamp("event_date"));
                event.setLocation(rs.getString("location"));
                event.setImageUrl(rs.getString("image_url")); // NEW FIELD
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatorName(rs.getString("creator_name"));
                event.setCreatedAt(rs.getTimestamp("created_at"));
                
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    public Event getEventById(int eventId) {
        Event event = null;
        String sql = "SELECT e.*, c.name as club_name, u.full_name as creator_name, " +
                     "(SELECT COUNT(*) FROM rsvps WHERE event_id = e.id AND status = 'going') as rsvp_count " +
                     "FROM events e LEFT JOIN clubs c ON e.club_id = c.id " +
                     "LEFT JOIN users u ON e.created_by = u.id WHERE e.id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setClubId(rs.getInt("club_id"));
                event.setClubName(rs.getString("club_name"));
                event.setEventDate(rs.getTimestamp("event_date"));
                event.setLocation(rs.getString("location"));
                event.setImageUrl(rs.getString("image_url")); // NEW FIELD
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatorName(rs.getString("creator_name"));
                event.setCreatedAt(rs.getTimestamp("created_at"));
                event.setRsvpCount(rs.getInt("rsvp_count"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return event;
    }
    
    public boolean addEvent(Event event) {
        String sql = "INSERT INTO events (title, description, club_id, event_date, location, image_url, created_by) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, event.getTitle());
            stmt.setString(2, event.getDescription());
            stmt.setInt(3, event.getClubId());
            stmt.setTimestamp(4, event.getEventDate());
            stmt.setString(5, event.getLocation());
            stmt.setString(6, event.getImageUrl()); // NEW FIELD
            stmt.setInt(7, event.getCreatedBy());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Event> getEventsByClub(int clubId) {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, c.name as club_name, u.full_name as creator_name " +
                     "FROM events e LEFT JOIN clubs c ON e.club_id = c.id " +
                     "LEFT JOIN users u ON e.created_by = u.id " +
                     "WHERE e.club_id = ? ORDER BY e.event_date ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, clubId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setClubId(rs.getInt("club_id"));
                event.setClubName(rs.getString("club_name"));
                event.setEventDate(rs.getTimestamp("event_date"));
                event.setLocation(rs.getString("location"));
                event.setImageUrl(rs.getString("image_url")); // NEW FIELD
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatorName(rs.getString("creator_name"));
                event.setCreatedAt(rs.getTimestamp("created_at"));
                
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    public List<Event> getUpcomingEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, c.name as club_name, u.full_name as creator_name " +
                     "FROM events e LEFT JOIN clubs c ON e.club_id = c.id " +
                     "LEFT JOIN users u ON e.created_by = u.id " +
                     "WHERE e.event_date >= NOW() ORDER BY e.event_date ASC LIMIT 10";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setClubId(rs.getInt("club_id"));
                event.setClubName(rs.getString("club_name"));
                event.setEventDate(rs.getTimestamp("event_date"));
                event.setLocation(rs.getString("location"));
                event.setImageUrl(rs.getString("image_url")); // NEW FIELD
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatorName(rs.getString("creator_name"));
                event.setCreatedAt(rs.getTimestamp("created_at"));
                
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    public List<Event> getEventsBetween(Timestamp start, Timestamp end) {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, c.name as club_name, u.full_name as creator_name " +
                     "FROM events e LEFT JOIN clubs c ON e.club_id = c.id " +
                     "LEFT JOIN users u ON e.created_by = u.id " +
                     "WHERE e.event_date BETWEEN ? AND ? ORDER BY e.event_date ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setTimestamp(1, start);
            stmt.setTimestamp(2, end);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setClubId(rs.getInt("club_id"));
                event.setClubName(rs.getString("club_name"));
                event.setEventDate(rs.getTimestamp("event_date"));
                event.setLocation(rs.getString("location"));
                event.setImageUrl(rs.getString("image_url")); // NEW FIELD
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatorName(rs.getString("creator_name"));
                event.setCreatedAt(rs.getTimestamp("created_at"));
                
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    public List<Event> getEventsByUserInterest(int userId) {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, c.name as club_name, u.full_name as creator_name, " +
                     "usr.interests as user_interests " +
                     "FROM events e " +
                     "LEFT JOIN clubs c ON e.club_id = c.id " +
                     "LEFT JOIN users u ON e.created_by = u.id " +
                     "CROSS JOIN users usr WHERE usr.id = ? " +
                     "AND (e.title LIKE CONCAT('%', SUBSTRING_INDEX(usr.interests, ',', 1), '%') " +
                     "OR e.description LIKE CONCAT('%', SUBSTRING_INDEX(usr.interests, ',', 1), '%') " +
                     "OR e.title LIKE CONCAT('%', SUBSTRING_INDEX(SUBSTRING_INDEX(usr.interests, ',', 2), ',', -1), '%') " +
                     "OR e.description LIKE CONCAT('%', SUBSTRING_INDEX(SUBSTRING_INDEX(usr.interests, ',', 2), ',', -1), '%')) " +
                     "ORDER BY e.event_date ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setClubId(rs.getInt("club_id"));
                event.setClubName(rs.getString("club_name"));
                event.setEventDate(rs.getTimestamp("event_date"));
                event.setLocation(rs.getString("location"));
                event.setImageUrl(rs.getString("image_url")); // NEW FIELD
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatorName(rs.getString("creator_name"));
                event.setCreatedAt(rs.getTimestamp("created_at"));
                
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
}