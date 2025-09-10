package com.campusconnect.controller;

import com.campusconnect.dao.EventDAO;
import com.campusconnect.model.Event;
import com.campusconnect.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;

@WebServlet("/EventServlet")
public class EventServlet extends HttpServlet {
    private EventDAO eventDAO;
    
    @Override
    public void init() {
        eventDAO = new EventDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("view".equals(action)) {
            viewEvent(request, response);
        } else {
            listEvents(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("create".equals(action)) {
            createEvent(request, response);
        } else {
            response.sendRedirect("events.jsp");
        }
    }
    
    private void listEvents(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("events", eventDAO.getAllEvents());
        request.getRequestDispatcher("events.jsp").forward(request, response);
    }
    
    private void viewEvent(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int eventId = Integer.parseInt(request.getParameter("id"));
        Event event = eventDAO.getEventById(eventId);
        
        if (event != null) {
            request.setAttribute("event", event);
            request.getRequestDispatcher("event-detail.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Event not found");
            request.getRequestDispatcher("events.jsp").forward(request, response);
        }
    }
    
    private void createEvent(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || (!"organizer".equals(user.getRole()) && !"faculty".equals(user.getRole()))) {
            request.setAttribute("errorMessage", "You don't have permission to create events");
            request.getRequestDispatcher("events.jsp").forward(request, response);
            return;
        }
        
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        int clubId = Integer.parseInt(request.getParameter("clubId"));
        String eventDateStr = request.getParameter("eventDate");
        String location = request.getParameter("location");
        
        try {
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            java.util.Date parsedDate = dateFormat.parse(eventDateStr);
            Timestamp eventDate = new Timestamp(parsedDate.getTime());
            
            Event event = new Event();
            event.setTitle(title);
            event.setDescription(description);
            event.setClubId(clubId);
            event.setEventDate(eventDate);
            event.setLocation(location);
            event.setCreatedBy(user.getId());
            
            boolean success = eventDAO.addEvent(event);
            
            if (success) {
                request.setAttribute("successMessage", "Event created successfully");
            } else {
                request.setAttribute("errorMessage", "Failed to create event");
            }
        } catch (ParseException e) {
            request.setAttribute("errorMessage", "Invalid date format");
        }
        
        response.sendRedirect("events.jsp");
    }
}