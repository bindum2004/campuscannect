<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.campusconnect.model.User, com.campusconnect.model.Event, com.campusconnect.dao.EventDAO, com.campusconnect.util.EventRecommender, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Connect - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3a86ff;
            --secondary-color: #ff006e;
            --accent-color: #8338ec;
            --light-bg: #f8f9fa;
        }
        
        .sidebar {
            background: linear-gradient(to bottom, var(--primary-color), var(--accent-color));
            color: white;
            height: 100vh;
            position: fixed;
            padding-top: 20px;
        }
        
        .sidebar .nav-link {
            color: rgba(255, 255, 255, 0.8);
            padding: 12px 20px;
            margin: 4px 0;
            border-radius: 5px;
        }
        
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            color: white;
            background-color: rgba(255, 255, 255, 0.1);
        }
        
        .sidebar .nav-link i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }
        
        .main-content {
            margin-left: 250px;
            padding: 20px;
            background-color: var(--light-bg);
            min-height: 100vh;
        }
        
        .welcome-card {
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            color: white;
            border-radius: 10px;
            padding: 25px;
        }
        
        .stat-card {
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-card i {
            font-size: 2rem;
            margin-bottom: 15px;
        }
        
        .card-1 { border-left: 4px solid var(--primary-color); }
        .card-2 { border-left: 4px solid var(--secondary-color); }
        .card-3 { border-left: 4px solid var(--accent-color); }
        
        .event-card {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        
        .event-date {
            background-color: var(--primary-color);
            color: white;
            padding: 10px;
            text-align: center;
        }
        
        .event-date .day {
            font-size: 1.5rem;
            font-weight: bold;
            display: block;
        }
        
        .event-content {
            padding: 15px;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 sidebar d-none d-md-block">
                <div class="text-center mb-4">
                    <h4>Campus Connect</h4>
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link active" href="dashboard.jsp">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="events.jsp">
                            <i class="fas fa-calendar-alt"></i> Events
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="clubs.jsp">
                            <i class="fas fa-users"></i> Clubs
                        </a>
                    </li>
                    <% if ("organizer".equals(user.getRole()) || "faculty".equals(user.getRole())) { %>
                    <li class="nav-item">
                        <a class="nav-link" href="create-event.jsp">
                            <i class="fas fa-plus-circle"></i> Create Event
                        </a>
                    </li>
                    <% } %>
                    <% if ("faculty".equals(user.getRole())) { %>
                    <li class="nav-item">
                        <a class="nav-link" href="create-club.jsp">
                            <i class="fas fa-plus-circle"></i> Create Club
                        </a>
                    </li>
                    <% } %>
                    <li class="nav-item">
                        <a class="nav-link" href="profile.jsp">
                            <i class="fas fa-user"></i> Profile
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AuthServlet?action=logout">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>

            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 main-content">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2>Dashboard</h2>
                    <span class="badge bg-primary"><%= user.getRole().toUpperCase() %></span>
                </div>

                <!-- Welcome Card -->
                <div class="welcome-card mb-4">
                    <h3>Welcome, <%= user.getFullName() %>!</h3>
                    <p>Stay updated with the latest campus events and activities.</p>
                </div>

                <!-- Stats Cards -->
                <div class="row mb-4">
                    <div class="col-md-4">
                        <div class="stat-card card-1">
                            <i class="fas fa-calendar-check text-primary"></i>
                            <h4>Upcoming Events</h4>
                            <h2>12</h2>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="stat-card card-2">
                            <i class="fas fa-users text-danger"></i>
                            <h4>Clubs Joined</h4>
                            <h2>3</h2>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="stat-card card-3">
                            <i class="fas fa-bell text-info"></i>
                            <h4>Notifications</h4>
                            <h2>5</h2>
                        </div>
                    </div>
                </div>

                <!-- Upcoming Events -->
                <div class="row">
                    <div class="col-12">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h4>Upcoming Events</h4>
                            <a href="events.jsp" class="btn btn-sm btn-outline-primary">View All</a>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="event-card">
                                    <div class="row g-0">
                                        <div class="col-3">
                                            <div class="event-date">
                                                <span class="day">15</span>
                                                <span>DEC</span>
                                            </div>
                                        </div>
                                        <div class="col-9">
                                            <div class="event-content">
                                                <h5>Web Development Workshop</h5>
                                                <p class="mb-1"><i class="fas fa-map-marker-alt"></i> Tech Building Room 101</p>
                                                <p class="mb-0"><i class="fas fa-clock"></i> 2:00 PM - 4:00 PM</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="event-card">
                                    <div class="row g-0">
                                        <div class="col-3">
                                            <div class="event-date">
                                                <span class="day">20</span>
                                                <span>DEC</span>
                                            </div>
                                        </div>
                                        <div class="col-9">
                                            <div class="event-content">
                                                <h5>Photo Exhibition</h5>
                                                <p class="mb-1"><i class="fas fa-map-marker-alt"></i> Arts Building Gallery</p>
                                                <p class="mb-0"><i class="fas fa-clock"></i> 4:00 PM - 6:00 PM</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Recommended Events -->
                <div class="row mt-5">
                    <div class="col-12">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h4>Recommended For You</h4>
                        </div>

                        <div class="row">
                            <%
                                // Get recommended events
                                EventDAO eventDAO = new EventDAO();
                                List<Event> allEvents = eventDAO.getAllEvents();
                                List<Event> recommendedEvents = EventRecommender.getRecommendedEvents(user, allEvents, 2);
                                
                                if (recommendedEvents.isEmpty()) {
                            %>
                            <div class="col-12">
                                <div class="alert alert-info">
                                    No recommendations yet. Update your interests in your profile!
                                </div>
                            </div>
                            <% } else { %>
                                <% for (Event event : recommendedEvents) { 
                                    java.util.Date eventDate = new java.util.Date(event.getEventDate().getTime());
                                    java.text.SimpleDateFormat dayFormat = new java.text.SimpleDateFormat("dd");
                                    java.text.SimpleDateFormat monthFormat = new java.text.SimpleDateFormat("MMM");
                                    java.text.SimpleDateFormat timeFormat = new java.text.SimpleDateFormat("h:mm a");
                                %>
                                <div class="col-md-6">
                                    <div class="event-card">
                                        <div class="row g-0">
                                            <div class="col-3">
                                                <div class="event-date">
                                                    <span class="day"><%= dayFormat.format(eventDate) %></span>
                                                    <span class="month"><%= monthFormat.format(eventDate) %></span>
                                                </div>
                                            </div>
                                            <div class="col-9">
                                                <div class="event-content">
                                                    <h5><%= event.getTitle() %></h5>
                                                    <p class="mb-1"><i class="fas fa-map-marker-alt"></i> <%= event.getLocation() %></p>
                                                    <p class="mb-0"><i class="fas fa-clock"></i> <%= timeFormat.format(eventDate) %></p>
                                                    <% if (event.getClubName() != null) { %>
                                                    <p class="mb-0"><i class="fas fa-users"></i> <%= event.getClubName() %></p>
                                                    <% } %>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <% } %>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>