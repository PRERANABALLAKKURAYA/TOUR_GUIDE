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
 * Servlet to handle user login
 * Validates credentials and creates session
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Get MongoDB database
        MongoDatabase database = MongoDBConnection.getDatabase();
        
        // Get users collection
        MongoCollection<Document> usersCollection = database.getCollection("users");
        
        // Find user by username and password
        Document user = usersCollection.find(
            Filters.and(
                Filters.eq("username", username),
                Filters.eq("password", password)
            )
        ).first();
        
        if (user != null) {
            // User found, create session
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("userType", user.getString("userType"));
            
            // Redirect based on user type
            String userType = user.getString("userType");
            if ("guide".equals(userType)) {
                response.sendRedirect("guide.jsp");
            } else {
                response.sendRedirect("tourist.jsp");
            }
        } else {
            // Invalid credentials, redirect to login page with error
            response.sendRedirect("login.jsp?error=Invalid username or password");
        }
    }
}

