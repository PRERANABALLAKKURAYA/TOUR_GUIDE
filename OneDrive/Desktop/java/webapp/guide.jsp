<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.bson.Document" %>
<%@ page import="com.mongodb.client.MongoCollection" %>
<%@ page import="com.mongodb.client.MongoDatabase" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page import="com.tourguide.util.MongoDBConnection" %>
<%
    // Check if user is logged in
    String username = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");
    
    if (username == null || !"guide".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get existing guide profile if any
    MongoDatabase database = MongoDBConnection.getDatabase();
    MongoCollection<Document> guidesCollection = database.getCollection("guides");
    Document guideProfile = guidesCollection.find(Filters.eq("username", username)).first();
    
    // Get form values or existing profile values
    String name = guideProfile != null ? guideProfile.getString("name") : "";
    String location = guideProfile != null ? guideProfile.getString("location") : "";
    String language = guideProfile != null ? guideProfile.getString("language") : "";
    String cost = guideProfile != null ? guideProfile.getString("cost") : "";
    String phone = guideProfile != null ? guideProfile.getString("phone") : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guide Profile - Intelligent Tour Guide Finder</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            background: linear-gradient(180deg, #a78bfa 0%, #7c3aed 100%);
            min-height: 100vh;
            padding: 2rem;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .guide-container {
            max-width: 600px;
            margin: 0 auto;
        }
        .guide-card {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            position: relative;
            overflow: hidden;
        }
        .guide-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
        }
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1.5rem;
            border-bottom: 2px solid #f0f4ff;
        }
        .card-header h2 {
            color: #1e293b;
            font-size: 1.75rem;
            font-weight: 700;
            margin: 0;
        }
        .logout-btn {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
            padding: 0.625rem 1.25rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(239, 68, 68, 0.3);
        }
        .logout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(239, 68, 68, 0.4);
        }
        .welcome-msg {
            color: #64748b;
            font-size: 1rem;
            margin-bottom: 1.5rem;
        }
        .welcome-msg strong {
            color: #667eea;
            font-weight: 700;
        }
        .success-msg {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            text-align: center;
            font-weight: 500;
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
            animation: slideIn 0.5s ease-out;
        }
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .profile-form {
            margin-top: 1.5rem;
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #334155;
            font-weight: 600;
            font-size: 0.9rem;
        }
        .form-group input {
            width: 100%;
            padding: 0.875rem 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8fafc;
            box-sizing: border-box;
        }
        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }
        .save-btn {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
            margin-top: 1rem;
        }
        .save-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 25px rgba(102, 126, 234, 0.4);
        }
        .save-btn:active {
            transform: translateY(0);
        }
    </style>
</head>
<body>
    <div class="guide-container">
        <div class="guide-card">
            <div class="card-header">
                <h2>Guide Profile</h2>
                <a href="LogoutServlet" class="logout-btn">Logout</a>
            </div>
            
            <div class="welcome-msg">
                Welcome, <strong><%= username %></strong>!
            </div>
            
            <% 
                String success = request.getParameter("success");
                if (success != null) {
            %>
                <div class="success-msg"><%= success %></div>
            <% } %>
            
            <form action="GuideServlet" method="post" class="profile-form">
                <div class="form-group">
                    <label for="name">Name</label>
                    <input type="text" id="name" name="name" value="<%= name %>" required placeholder="Enter your full name">
                </div>
                
                <div class="form-group">
                    <label for="location">Location</label>
                    <input type="text" id="location" name="location" value="<%= location %>" required placeholder="Enter your location">
                </div>
                
                <div class="form-group">
                    <label for="language">Language</label>
                    <input type="text" id="language" name="language" value="<%= language %>" required placeholder="e.g., English, Spanish, French">
                </div>
                
                <div class="form-group">
                    <label for="cost">Cost (per day)</label>
                    <input type="text" id="cost" name="cost" value="<%= cost %>" required placeholder="Enter your daily rate">
                </div>
                
                <div class="form-group">
                    <label for="phone">Phone</label>
                    <input type="text" id="phone" name="phone" value="<%= phone %>" required placeholder="Enter your phone number">
                </div>
                
                <button type="submit" class="save-btn">Save Profile</button>
            </form>
        </div>
    </div>
</body>
</html>

