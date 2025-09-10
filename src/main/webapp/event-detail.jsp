<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.campusconnect.model.User, com.campusconnect.model.Event" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Event event = (Event) request.getAttribute("event");
    if (event == null) {
        response.sendRedirect("events.jsp");
        return;
    }
    
    java.util.Date eventDate = new java.util.Date(event.getEventDate().getTime());
    java.text.SimpleDateFormat dateFormat = new java.text.SimpleDateFormat("EEEE, MMMM dd, yyyy");
    java.text.SimpleDateFormat timeFormat = new java.text.SimpleDateFormat("h:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Connect - <%= event.getTitle() %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3a86ff;
            --secondary-color: #ff006e;
            --accent-color: #8338ec;
        }
        
        .event-header {
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
        }
        
        .event-details-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        
        .rsvp-section {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
        }
        
        .detail-item {
            margin-bottom: 15px;
            display: flex;
            align-items: flex-start;
        }
        
        .detail-item i {
            font-size: 1.2rem;
            margin-right: 10px;
            color: var(--primary-color);
            min-width: 24px;
        }
    </style>
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="event-header">
        <div class="container">
            <div class="row">
                <div class="col-md-8">
                    <h1><%= event.getTitle() %></h1>
                    <p class="lead"><%= event.getDescription() %></p>
                </div>
                <div class="col-md-4 text-md-end">
                    <div class="bg-white text-dark p-3 rounded" style="display: inline-block;">
                        <div class="fw-bold" style="font-size: 1.5rem;"><%= dateFormat.format(eventDate) %></div>
                        <div><%= timeFormat.format(eventDate) %></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="container">
        <div class="row">
            <div class="col-md-8">
                <div class="event-details-card">
                    <div class="card-body">
                        <h4 class="card-title">Event Details</h4>
                        <div class="detail-item">
                            <i class="fas fa-calendar-alt"></i>
                            <div>
                                <strong>Date & Time</strong><br>
                                <%= dateFormat.format(eventDate) %> at <%= timeFormat.format(eventDate) %>
                            </div>
                        </div>
                        
                        <div class="detail-item">
                            <i class="fas fa-map-marker-alt"></i>
                            <div>
                                <strong>Location</strong><br>
                                <%= event.getLocation() %>
                            </div>
                        </div>
                        
                        <% if (event.getClubName() != null) { %>
                        <div class="detail-item">
                            <i class="fas fa-users"></i>
                            <div>
                                <strong>Hosted By</strong><br>
                                <%= event.getClubName() %>
                            </div>
                        </div>
                        <% } %>
                        
                        <div class="detail-item">
                            <i class="fas fa-user"></i>
                            <div>
                                <strong>Organizer</strong><br>
                                <%= event.getCreatorName() %>
                            </div>
                        </div>
                        
                        <div class="detail-item">
                            <i class="fas fa-info-circle"></i>
                            <div>
                                <strong>Description</strong><br>
                                <%= event.getDescription() %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="rsvp-section">
                    <h4>RSVP to this Event</h4>
                    <p>Let us know if you'll be attending!</p>
                    
                    <div class="d-grid gap-2 mb-3">
                        <button class="btn btn-success btn-lg">
                            <i class="fas fa-check-circle"></i> I'm Going
                        </button>
                        <button class="btn btn-warning btn-lg">
                            <i class="fas fa-question-circle"></i> Maybe
                        </button>
                        <button class="btn btn-danger btn-lg">
                            <i class="fas fa-times-circle"></i> Can't Go
                        </button>
                    </div>
                    
                    <div class="text-center">
                        <div class="fw-bold"><%= event.getRsvpCount() %> people are going</div>
                        <small class="text-muted">Be the first to RSVP!</small>
                    </div>
                </div>
                
                <div class="event-details-card mt-4">
                    <div class="card-body">
                        <h5>Share this Event</h5>
                        <div class="d-flex justify-content-around">
                            <button class="btn btn-outline-primary btn-sm">
                                <i class="fab fa-facebook"></i>
                            </button>
                            <button class="btn btn-outline-info btn-sm">
                                <i class="fab fa-twitter"></i>
                            </button>
                            <button class="btn btn-outline-danger btn-sm">
                                <i class="fab fa-google"></i>
                            </button>
                            <button class="btn btn-outline-secondary btn-sm">
                                <i class="fas fa-envelope"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>