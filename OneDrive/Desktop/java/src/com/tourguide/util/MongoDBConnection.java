package com.tourguide.util;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;

/**
 * Utility class to manage MongoDB connection
 * Simple connection pooling for the application
 */
public class MongoDBConnection {
    
    // MongoDB connection string - change if your MongoDB is on different host/port
    private static final String CONNECTION_STRING = "mongodb://localhost:27017";
    
    // Database name
    private static final String DATABASE_NAME = "tourguide_db";
    
    // MongoDB client instance
    private static MongoClient mongoClient;
    
    /**
     * Get MongoDB database instance
     * Creates connection if not already created
     * @return MongoDatabase instance
     */
    public static MongoDatabase getDatabase() {
        if (mongoClient == null) {
            // Create new MongoDB client
            mongoClient = MongoClients.create(CONNECTION_STRING);
        }
        // Return database instance
        return mongoClient.getDatabase(DATABASE_NAME);
    }
    
    /**
     * Close MongoDB connection
     * Call this when application shuts down
     */
    public static void closeConnection() {
        if (mongoClient != null) {
            mongoClient.close();
            mongoClient = null;
        }
    }
}

