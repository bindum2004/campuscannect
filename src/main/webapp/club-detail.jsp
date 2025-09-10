<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.campusconnect.model.User, com.campusconnect.model.Club, com.campusconnect.model.Event, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Club club = (Club) request.getAttribute("club");
    List<Event> events = (List<Event>) request.getAttribute("events");
    
    if (club == null) {
        response.sendRedirect("clubs.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Connect - <%= club.getName() %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3a86ff;
            --secondary-color: #ff006e;
            --accent-color: #8338ec;
        }
        
        .club-header {
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
        }
        
        .club-stats {
            display: flex;
            justify-content: space-around;
            text-align: center;
            margin: 20px 0;
        }
        
        .stat-item {
            padding: 15px;
        }
        
        .stat-number {
            font-size: 2rem;
            font-weight: bold;
            display: block;
        }
        
        .stat-label {
            font-size: 0.9rem;
            opacity: 0.8;
        }
        
        .event-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            transition: transform 0.3s;
        }
        
        .event-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="club-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1><%= club.getName() %></h1>
                    <p class="lead"><%= club.getDescription() %></p>
                </div>
                <div class="col-md-4 text-md-end">
                    <% if (club.getIsMember()) { %>
                    <span class="badge bg-success fs-6 p-2">Already a Member</span>
                    <% } else { %>
                    <a href="ClubServlet?action=join&id=<%= club.getId() %>" class="btn btn-light btn-lg">
                        <i class="fas fa-user-plus"></i> Join Club
                    </a>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    
    <div class="container">
        <div class="row">
            <div class="col-md-8">
                <div class="card mb-4">
                    <div class="card-body">
                        <h4 class="card-title">About</h4>
                        <p><%= club.getDescription() %></p>
                        
                        <div class="club-stats">
                            <div class="stat-item">
                                <span class="stat-number"><%= club.getMemberCount() %></span>
                                <span class="stat-label">Members</span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-number"><%= events != null ? events.size() : 0 %></span>
                                <span class="stat-label">Events</span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-number">24</span>
                                <span class="stat-label">Photos</span>
                            </div>
                        </div>
                    </div>
                </div>
                
                <h4>Upcoming Events</h4>
                
                <% if (events == null || events.isEmpty()) { %>
                <div class="alert alert-info">
                    No upcoming events for this club. Check back later!
                </div>
                <% } else { %>
                    <% for (Event event : events) { 
                        java.util.Date eventDate = new java.util.Date(event.getEventDate().getTime());
                        java.text.SimpleDateFormat dayFormat = new java.text.SimpleDateFormat("dd");
                        java.text.SimpleDateFormat monthFormat = new java.text.SimpleDateFormat("MMM");
                        java.text.SimpleDateFormat timeFormat = new java.text.SimpleDateFormat("h:mm a");
                    %>
                    <div class="event-card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-2 text-center">
                                    <div class="text-primary">
                                        <span class="d-block" style="font-size: 2rem; font-weight: bold;"><%= dayFormat.format(eventDate) %></span>
                                        <span class="d-block"><%= monthFormat.format(eventDate) %></span>
                                    </div>
                                </div>
                                <div class="col-md-8">
                                    <h5><%= event.getTitle() %></h5>
                                    <p class="text-muted mb-1"><i class="fas fa-map-marker-alt"></i> <%= event.getLocation() %></p>
                                    <p class="text-muted mb-0"><i class="fas fa-clock"></i> <%= timeFormat.format(eventDate) %></p>
                                </div>
                                <div class="col-md-2 text-end">
                                    <a href="EventServlet?action=view&id=<%= event.getId() %>" class="btn btn-outline-primary btn-sm">View</a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <% } %>
                <% } %>
            </div>
            
            <div class="col-md-4">
                <div class="card mb-4">
                    <div class="card-body">
                        <h5 class="card-title">Club Admins</h5>
                        <div class="d-flex align-items-center mb-3">
                            <div class="flex-shrink-0">
                                <img src="https://via.placeholder.com/40" class="rounded-circle" alt="Admin">
                            </div>
                            <div class="flex-grow-1 ms-3">
                                <h6 class="mb-0"><%= club.getFacultyAdvisorName() %></h6>
                                <small class="text-muted">Faculty Advisor</small>
                            </div>
                        </div>
                        <div class="d-flex align-items-center mb-3">
                            <div class="flex-shrink-0">
                                <img src="https://via.placeholder.com/40" class="rounded-circle" alt="Admin">
                            </div>
                            <div class="flex-grow-1 ms-3">
                                <h6 class="mb-0">Sarah Johnson</h6>
                                <small class="text-muted">President</small>
                            </div>
                        </div>
                        <div class="d-flex align-items-center">
                            <div class="flex-shrink-0">
                                <img src="https://via.placeholder.com/40" class="rounded-circle" alt="Admin">
                            </div>
                            <div class="flex-grow-1 ms-3">
                                <h6 class="mb-0">Michael Chen</h6>
                                <small class="text-muted">Vice President</small>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Club Members</h5>
                        <p class="card-text"><%= club.getMemberCount() %> students are members of this club</p>
                        <div class="d-flex flex-wrap">
                            <% for (int i = 0; i < Math.min(8, club.getMemberCount()); i++) { %>
                            <img src="https://via.placeholder.com/40" class="rounded-circle m-1" alt="Member" title="Member <%= i+1 %>">
                            <% } %>
                            <% if (club.getMemberCount() > 8) { %>
                            <div class="rounded-circle bg-light d-flex align-items-center justify-content-center m-1" style="width: 40px; height: 40px;">
                                +<%= club.getMemberCount() - 8 %>
                            </div>
                            <% } %>
                        </div>
                        <% if (!club.getIsMember()) { %>
                        <div class="d-grid mt-3">
                            <a href="ClubServlet?action=join&id=<%= club.getId() %>" class="btn btn-primary">Join Club</a>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>