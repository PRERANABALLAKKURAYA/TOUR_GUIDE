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
 * Servlet to handle user registration
 * Supports both Guide and Tourist registration
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String userType = request.getParameter("userType"); // "guide" or "tourist"
        
        // Get MongoDB database
        MongoDatabase database = MongoDBConnection.getDatabase();
        
        // Get users collection
        MongoCollection<Document> usersCollection = database.getCollection("users");
        
        // Check if username already exists
        Document existingUser = usersCollection.find(Filters.eq("username", username)).first();
        
        if (existingUser != null) {
            // Username already exists, redirect to register page with error
            response.sendRedirect("register.jsp?error=Username already exists");
            return;
        }
        
        // Create new user document
        Document newUser = new Document()
            .append("username", username)
            .append("password", password) // In production, hash this password!
            .append("userType", userType);
        
        // Insert user into database
        usersCollection.insertOne(newUser);
        
        // Create session and store user info
        HttpSession session = request.getSession();
        session.setAttribute("username", username);
        session.setAttribute("userType", userType);
        
        // Redirect based on user type
        if ("guide".equals(userType)) {
            response.sendRedirect("guide.jsp");
        } else {
            response.sendRedirect("tourist.jsp");
        }
    }
}

