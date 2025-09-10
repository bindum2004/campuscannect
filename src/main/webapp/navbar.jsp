<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.campusconnect.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">
            <i class="fas fa-school"></i> Campus Connect
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="events.jsp"><i class="fas fa-calendar-alt"></i> Events</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="clubs.jsp"><i class="fas fa-users"></i> Clubs</a>
                </li>
                <% if ("organizer".equals(user.getRole()) || "faculty".equals(user.getRole())) { %>
                <li class="nav-item">
                    <a class="nav-link" href="create-event.jsp"><i class="fas fa-plus-circle"></i> Create Event</a>
                </li>
                <% } %>
                <% if ("faculty".equals(user.getRole())) { %>
                <li class="nav-item">
                    <a class="nav-link" href="create-club.jsp"><i class="fas fa-plus-circle"></i> Create Club</a>
                </li>
                <% } %>
            </ul>
            <ul class="navbar-nav">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user-circle"></i> <%= user.getFullName() %>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="profile.jsp"><i class="fas fa-user"></i> Profile</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="AuthServlet?action=logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>