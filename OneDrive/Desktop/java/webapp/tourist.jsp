<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="org.bson.Document" %>
<%@ page import="com.mongodb.client.FindIterable" %>
<%@ page import="com.mongodb.client.MongoCollection" %>
<%@ page import="com.mongodb.client.MongoDatabase" %>
<%@ page import="com.tourguide.util.MongoDBConnection" %>
<%
    // Check if user is logged in
    String username = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");
    
    if (username == null || !"tourist".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get all guides from database
    MongoDatabase database = MongoDBConnection.getDatabase();
    MongoCollection<Document> guidesCollection = database.getCollection("guides");
    FindIterable<Document> guides = guidesCollection.find();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Guides - Intelligent Tour Guide Finder</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            background: linear-gradient(180deg, #a78bfa 0%, #7c3aed 100%);
            min-height: 100vh;
            padding: 2rem;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .tourist-container {
            max-width: 1000px;
            margin: 0 auto;
        }
        .main-card {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
        }
        .main-card::before {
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
            margin-bottom: 1.5rem;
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
        .refresh-btn {
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 0.875rem 1.75rem;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 2rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }
        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 25px rgba(102, 126, 234, 0.4);
        }
        .guides-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }
        .guide-card {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border: 2px solid #e2e8f0;
            border-radius: 16px;
            padding: 1.75rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
        }
        .guide-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }
        .guide-card:hover::before {
            transform: scaleX(1);
        }
        .guide-card:hover {
            transform: translateY(-5px);
            border-color: #667eea;
            box-shadow: 0 8px 30px rgba(102, 126, 234, 0.2);
        }
        .guide-card h3 {
            color: #10b981;
            font-size: 1.5rem;
            font-weight: 700;
            margin: 0 0 1.25rem 0;
            padding-bottom: 0.75rem;
            border-bottom: 2px solid #f0f4ff;
        }
        .guide-info {
            margin: 0.875rem 0;
            color: #475569;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .guide-info strong {
            color: #1e293b;
            font-weight: 600;
            min-width: 80px;
        }
        .guide-info-value {
            color: #64748b;
        }
        .no-guides {
            text-align: center;
            padding: 4rem 2rem;
            color: #94a3b8;
        }
        .no-guides-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }
        .no-guides h3 {
            color: #64748b;
            margin-bottom: 0.5rem;
        }
    </style>
</head>
<body>
    <div class="tourist-container">
        <div class="main-card">
            <div class="card-header">
                <h2>Available Tour Guides</h2>
                <a href="LogoutServlet" class="logout-btn">Logout</a>
            </div>
            
            <div class="welcome-msg">
                Welcome, <strong><%= username %></strong>!
            </div>
            
            <a href="ViewGuideServlet" class="refresh-btn">Refresh Guides List</a>
            
            <div class="guides-grid">
                <%
                    // Display all guides
                    boolean hasGuides = false;
                    for (Document guide : guides) {
                        hasGuides = true;
                %>
                    <div class="guide-card">
                        <h3><%= guide.getString("name") != null ? guide.getString("name") : "N/A" %></h3>
                        <div class="guide-info">
                            <strong>📍 Location:</strong>
                            <span class="guide-info-value"><%= guide.getString("location") != null ? guide.getString("location") : "N/A" %></span>
                        </div>
                        <div class="guide-info">
                            <strong>🗣️ Language:</strong>
                            <span class="guide-info-value"><%= guide.getString("language") != null ? guide.getString("language") : "N/A" %></span>
                        </div>
                        <div class="guide-info">
                            <strong>💰 Cost:</strong>
                            <span class="guide-info-value"><%= guide.getString("cost") != null ? guide.getString("cost") : "N/A" %></span>
                        </div>
                        <div class="guide-info">
                            <strong>📞 Phone:</strong>
                            <span class="guide-info-value"><%= guide.getString("phone") != null ? guide.getString("phone") : "N/A" %></span>
                        </div>
                    </div>
                <%
                    }
                    
                    if (!hasGuides) {
                %>
                    <div class="no-guides" style="grid-column: 1 / -1;">
                        <div class="no-guides-icon">🔍</div>
                        <h3>No guides available</h3>
                        <p>No guides available at the moment. Please check back later.</p>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>

