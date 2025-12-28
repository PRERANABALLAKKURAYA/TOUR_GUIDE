package com.tourguide.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.bson.Document;
import com.mongodb.client.FindIterable;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.tourguide.util.MongoDBConnection;

/**
 * Servlet to fetch all guide profiles for tourists to view
 * Returns list of all guides in the database
 */
@WebServlet("/ViewGuideServlet")
public class ViewGuideServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String userType = (String) session.getAttribute("userType");
        
        if (username == null || !"tourist".equals(userType)) {
            // Not logged in or not a tourist, redirect to login
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Get MongoDB database
        MongoDatabase database = MongoDBConnection.getDatabase();
        
        // Get guides collection
        MongoCollection<Document> guidesCollection = database.getCollection("guides");
        
        // Find all guides
        FindIterable<Document> guides = guidesCollection.find();
        
        // Convert to list for JSP
        List<Document> guideList = new ArrayList<>();
        for (Document guide : guides) {
            guideList.add(guide);
        }
        
        // Store guides list in request attribute
        request.setAttribute("guides", guideList);
        
        // Forward to tourist page
        request.getRequestDispatcher("tourist.jsp").forward(request, response);
    }
}

