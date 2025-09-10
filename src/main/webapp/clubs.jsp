<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.campusconnect.model.User, com.campusconnect.model.Club, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    List<Club> clubs = (List<Club>) request.getAttribute("clubs");
    if (clubs == null) {
        response.sendRedirect("ClubServlet");
        return;
    }
    
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Connect - Clubs</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3a86ff;
            --secondary-color: #ff006e;
            --accent-color: #8338ec;
        }
        
        .club-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
            margin-bottom: 20px;
        }
        
        .club-card:hover {
            transform: translateY(-5px);
        }
        
        .club-header {
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            color: white;
            padding: 20px;
            border-radius: 10px 10px 0 0;
        }
        
        .club-body {
            padding: 20px;
        }
        
        .club-footer {
            padding: 15px 20px;
            border-top: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .search-bar {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container mt-4">
        <div class="search-bar">
            <div class="input-group">
                <input type="text" class="form-control" placeholder="Search clubs...">
                <button class="btn btn-primary" type="button">
                    <i class="fas fa-search"></i> Search
                </button>
            </div>
        </div>
        
        <% if (successMessage != null) { %>
        <div class="alert alert-success" role="alert">
            <%= successMessage %>
        </div>
        <% } %>
        
        <% if (errorMessage != null) { %>
        <div class="alert alert-danger" role="alert">
            <%= errorMessage %>
        </div>
        <% } %>
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Student Clubs & Organizations</h2>
            <% if ("faculty".equals(user.getRole())) { %>
            <a href="create-club.jsp" class="btn btn-success">
                <i class="fas fa-plus-circle"></i> Create New Club
            </a>
            <% } %>
        </div>
        
        <div class="row">
            <% if (clubs.isEmpty()) { %>
            <div class="col-12">
                <div class="alert alert-info">
                    No clubs found. <% if ("faculty".equals(user.getRole())) { %>Create the first club!<% } %>
                </div>
            </div>
            <% } else { %>
                <% for (Club club : clubs) { %>
                <div class="col-md-6">
                    <div class="club-card">
                        <div class="club-header">
                            <h4><%= club.getName() %></h4>
                        </div>
                        <div class="club-body">
                            <p><%= club.getDescription() %></p>
                            <div class="club-details">
                                <p class="mb-1"><i class="fas fa-user-tie"></i> Faculty Advisor: <%= club.getFacultyAdvisorName() %></p>
                                <p class="mb-0"><i class="fas fa-users"></i> Members: <%= club.getMemberCount() %></p>
                            </div>
                        </div>
                        <div class="club-footer">
                            <a href="ClubServlet?action=view&id=<%= club.getId() %>" class="btn btn-outline-primary btn-sm">View Details</a>
                            <% if (user != null) { 
                                if (club.getIsMember()) { %>
                                <span class="badge bg-success">Joined</span>
                            <% } else { %>
                                <a href="ClubServlet?action=join&id=<%= club.getId() %>" class="btn btn-primary btn-sm">Join Club</a>
                            <% } } %>
                        </div>
                    </div>
                </div>
                <% } %>
            <% } %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>