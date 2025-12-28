package com.tourguide.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.bson.Document;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.Filters;
import com.tourguide.util.MongoDBConnection;

/**
 * Servlet to handle guide profile creation and updates
 * Guides can fill their profile information here
 */
@WebServlet("/GuideServlet")
public class GuideServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        
        if (username == null) {
            // Not logged in, redirect to login
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Get form parameters
        String name = request.getParameter("name");
        String location = request.getParameter("location");
        String language = request.getParameter("language");
        String cost = request.getParameter("cost");
        String phone = request.getParameter("phone");
        
        // Get MongoDB database
        MongoDatabase database = MongoDBConnection.getDatabase();
        
        // Get guides collection
        MongoCollection<Document> guidesCollection = database.getCollection("guides");
        
        // Check if guide profile already exists for this user
        Document existingGuide = guidesCollection.find(Filters.eq("username", username)).first();
        
        // Create guide document
        Document guideDoc = new Document()
            .append("username", username)
            .append("name", name)
            .append("location", location)
            .append("language", language)
            .append("cost", cost)
            .append("phone", phone);
        
        if (existingGuide != null) {
            // Update existing guide profile
            guidesCollection.replaceOne(Filters.eq("username", username), guideDoc);
        } else {
            // Insert new guide profile
            guidesCollection.insertOne(guideDoc);
        }
        
        // Redirect back to guide page with success message
        response.sendRedirect("guide.jsp?success=Profile saved successfully");
    }
}

