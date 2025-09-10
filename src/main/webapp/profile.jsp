<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.campusconnect.model.User" %>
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
    <title>Campus Connect - Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3a86ff;
            --accent-color: #8338ec;
        }
        
        .profile-header {
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
        }
        
        .profile-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        
        .profile-img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid white;
        }
        
        .nav-pills .nav-link.active {
            background-color: var(--primary-color);
        }
        
        .stat-item {
            text-align: center;
            padding: 15px;
        }
        
        .stat-number {
            font-size: 1.8rem;
            font-weight: bold;
            color: var(--primary-color);
            display: block;
        }
        
        .stat-label {
            font-size: 0.9rem;
            color: #6c757d;
        }
    </style>
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="profile-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-2 text-center">
                    <img src="https://via.placeholder.com/120" class="profile-img" alt="Profile">
                </div>
                <div class="col-md-7">
                    <h1><%= user.getFullName() %></h1>
                    <p class="lead mb-0"><%= user.getDepartment() != null ? user.getDepartment() : "No department specified" %></p>
                    <p class="mb-0"><%= user.getEmail() %></p>
                </div>
                <div class="col-md-3 text-md-end">
                    <span class="badge bg-light text-dark fs-6 p-2"><%= user.getRole().toUpperCase() %></span>
                </div>
            </div>
        </div>
    </div>
    
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <div class="profile-card">
                    <div class="card-body">
                        <h5 class="card-title">Profile Stats</h5>
                        <div class="row text-center">
                            <div class="col-6 stat-item">
                                <span class="stat-number">12</span>
                                <span class="stat-label">Events</span>
                            </div>
                            <div class="col-6 stat-item">
                                <span class="stat-number">3</span>
                                <span class="stat-label">Clubs</span>
                            </div>
                            <div class="col-6 stat-item">
                                <span class="stat-number">24</span>
                                <span class="stat-label">Connections</span>
                            </div>
                            <div class="col-6 stat-item">
                                <span class="stat-number">5</span>
                                <span class="stat-label">Reviews</span>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="profile-card">
                    <div class="card-body">
                        <h5 class="card-title">Contact Information</h5>
                        <div class="mb-2">
                            <i class="fas fa-envelope me-2"></i>
                            <span><%= user.getEmail() %></span>
                        </div>
                        <div class="mb-2">
                            <i class="fas fa-user-tag me-2"></i>
                            <span><%= user.getRole() %></span>
                        </div>
                        <% if (user.getDepartment() != null) { %>
                        <div class="mb-2">
                            <i class="fas fa-building me-2"></i>
                            <span><%= user.getDepartment() %></span>
                        </div>
                        <% } %>
                        <div class="mb-2">
                            <i class="fas fa-calendar me-2"></i>
                            <span>Member since <%= user.getCreatedAt().toString().substring(0, 10) %></span>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-8">
                <div class="profile-card">
                    <div class="card-body">
                        <ul class="nav nav-pills mb-3" id="profileTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="about-tab" data-bs-toggle="pill" data-bs-target="#about" type="button" role="tab">About</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="events-tab" data-bs-toggle="pill" data-bs-target="#events" type="button" role="tab">Events</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="clubs-tab" data-bs-toggle="pill" data-bs-target="#clubs" type="button" role="tab">Clubs</button>
                            </li>
                        </ul>
                        
                        <div class="tab-content" id="profileTabContent">
                            <div class="tab-pane fade show active" id="about" role="tabpanel">
                                <h5>Bio</h5>
                                <p class="text-muted"><%= user.getInterests() != null ? "Interests: " + user.getInterests() : "No information provided yet." %></p>
                                
                                <h5 class="mt-4">Account Details</h5>
                                <form>
                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <label class="form-label">Username</label>
                                            <input type="text" class="form-control" value="<%= user.getUsername() %>" disabled>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Email</label>
                                            <input type="email" class="form-control" value="<%= user.getEmail() %>">
                                        </div>
                                    </div>
                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <label class="form-label">Full Name</label>
                                            <input type="text" class="form-control" value="<%= user.getFullName() %>">
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Department</label>
                                            <input type="text" class="form-control" value="<%= user.getDepartment() != null ? user.getDepartment() : "" %>">
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Interests</label>
                                        <textarea class="form-control" rows="3" placeholder="Enter your interests separated by commas"><%= user.getInterests() != null ? user.getInterests() : "" %></textarea>
                                    </div>
                                    <button type="submit" class="btn btn-primary">Update Profile</button>
                                </form>
                            </div>
                            
                            <div class="tab-pane fade" id="events" role="tabpanel">
                                <h5>Your Events</h5>
                                <div class="alert alert-info">
                                    You have registered for 12 events.
                                </div>
                                <div class="list-group">
                                    <a href="#" class="list-group-item list-group-item-action">
                                        <div class="d-flex w-100 justify-content-between">
                                            <h6 class="mb-1">Web Development Workshop</h6>
                                            <small>3 days ago</small>
                                        </div>
                                        <p class="mb-1">Computer Science Club</p>
                                        <small class="text-muted">December 15, 2023</small>
                                    </a>
                                    <a href="#" class="list-group-item list-group-item-action">
                                        <div class="d-flex w-100 justify-content-between">
                                            <h6 class="mb-1">Photo Exhibition</h6>
                                            <small>1 week ago</small>
                                        </div>
                                        <p class="mb-1">Photography Club</p>
                                        <small class="text-muted">December 20, 2023</small>
                                    </a>
                                </div>
                            </div>
                            
                            <div class="tab-pane fade" id="clubs" role="tabpanel">
                                <h5>Your Clubs</h5>
                                <div class="alert alert-info">
                                    You are a member of 3 clubs.
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <div class="card">
                                            <div class="card-body">
                                                <h6 class="card-title">Computer Science Club</h6>
                                                <p class="card-text">A club for CS enthusiasts</p>
                                                <span class="badge bg-success">Member</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <div class="card">
                                            <div class="card-body">
                                                <h6 class="card-title">Photography Club</h6>
                                                <p class="card-text">For photography lovers</p>
                                                <span class="badge bg-success">Member</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Activate tab functionality
        const triggerTabList = document.querySelectorAll('#profileTabs button')
        triggerTabList.forEach(triggerEl => {
            new bootstrap.Tab(triggerEl)
        })
    </script>
</body>
</html>