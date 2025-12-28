# Intelligent Tour Guide Finder

A simple Java web application that connects tourists with tour guides using Java Servlets, JSP, and MongoDB.

## Features

### Backend Features
- **User Registration**: Register as either a Guide or Tourist
- **User Login/Logout**: Secure session-based authentication
- **Guide Profile Management**: Guides can create and update their profiles (name, location, language, cost, phone)
- **View Guides**: Tourists can view all available tour guides

### Frontend Features
- **Modern UI**: Beautiful, responsive design with gradient themes
- **Landing Page**: Attractive homepage with features and statistics
- **Dashboard**: Separate dashboards for tourists and guides
- **Guide Search**: Advanced search and filtering for finding guides
- **Booking System**: Complete booking flow with payment options
- **Profile Management**: Edit and view user profiles
- **Contact Page**: Contact form for support

## Tech Stack

### Backend
- **Java** - Core programming language
- **Java Servlets** - Server-side logic
- **JSP (JavaServer Pages)** - Dynamic web pages (legacy)
- **MongoDB** - Database (using MongoDB Java Driver)
- **Apache Tomcat** - Web server and servlet container

### Frontend
- **HTML5** - Modern markup
- **CSS3** - Styling with gradients and responsive design
- **JavaScript (ES6+)** - Client-side interactivity
- **Fetch API** - AJAX requests to servlets

## Project Structure

```
IntelligentTourGuideFinder/
├── src/
│   └── com/
│       └── tourguide/
│           ├── servlet/
│           │   ├── RegisterServlet.java
│           │   ├── LoginServlet.java
│           │   ├── GuideServlet.java
│           │   ├── ViewGuideServlet.java
│           │   └── LogoutServlet.java
│           └── util/
│               └── MongoDBConnection.java
├── webapp/
│   ├── css/
│   │   ├── style.css          (Global styles)
│   │   ├── landing.css         (Landing page styles)
│   │   ├── auth.css            (Login/Register styles)
│   │   ├── dashboard.css       (Dashboard styles)
│   │   ├── guides.css          (Guide listing styles)
│   │   ├── profile.css         (Profile page styles)
│   │   └── booking.css         (Booking page styles)
│   ├── js/
│   │   ├── main.js             (Common utilities)
│   │   ├── auth.js             (Login/Register logic)
│   │   ├── search.js           (Search functionality)
│   │   ├── booking.js          (Booking logic)
│   │   └── profile.js          (Profile management)
│   ├── images/
│   │   ├── hero-bg.jpg         (Landing hero image)
│   │   ├── logo.png            (Application logo)
│   │   └── default-avatar.png  (Default profile pic)
│   ├── pages/
│   │   ├── tourist-dashboard.html
│   │   ├── guide-dashboard.html
│   │   ├── guide-listing.html
│   │   ├── booking-confirmation.html
│   │   ├── profile.html
│   │   └── contact.html
│   ├── index.html              (Landing page)
│   ├── login.html              (Login page)
│   ├── register.html           (Registration page)
│   ├── index.jsp               (Original JSP - can be used as fallback)
│   ├── login.jsp
│   ├── register.jsp
│   ├── guide.jsp
│   ├── tourist.jsp
│   └── WEB-INF/
│       ├── classes/            (Compiled Java classes)
│       └── web.xml
└── README.md
```

## Prerequisites

Before running this application, make sure you have:

1. **Java JDK 8 or higher** installed
2. **Apache Tomcat 9.x or 10.x** installed
3. **MongoDB** installed and running
4. **MongoDB Java Driver** (mongodb-driver-sync) - version 4.x or higher

## Setup Instructions

### Step 1: Install MongoDB

1. Download MongoDB from: https://www.mongodb.com/try/download/community
2. Install MongoDB on your system
3. Start MongoDB service:
   - **Windows**: MongoDB should start automatically as a service, or run `mongod` from command prompt
   - **Linux/Mac**: Run `sudo systemctl start mongod` or `mongod`

### Step 2: Install Apache Tomcat

1. Download Apache Tomcat from: https://tomcat.apache.org/download-90.cgi
2. Extract the Tomcat archive to a folder (e.g., `C:\apache-tomcat-9.0.xx` or `/opt/tomcat`)
3. Set environment variable `CATALINA_HOME` to your Tomcat installation directory

### Step 3: Download MongoDB Java Driver

1. Download MongoDB Java Driver from: https://mongodb.github.io/mongo-java-driver/
2. Download the JAR file: `mongodb-driver-sync-4.x.x.jar`
3. You'll need to add this to your project's classpath (see Step 5)

### Step 4: Compile Java Files

1. Create a `classes` folder in `webapp/WEB-INF/`:
   ```
   webapp/WEB-INF/classes/
   ```

2. Compile all Java files. From the project root, run:
   ```bash
   javac -d webapp/WEB-INF/classes -cp "path/to/mongodb-driver-sync-4.x.x.jar;path/to/servlet-api.jar" src/com/tourguide/util/*.java src/com/tourguide/servlet/*.java
   ```
   
   **Note**: 
   - Replace `path/to/mongodb-driver-sync-4.x.x.jar` with actual path to MongoDB driver
   - Replace `path/to/servlet-api.jar` with path to servlet-api.jar (usually in `$CATALINA_HOME/lib/servlet-api.jar`)

### Step 5: Add MongoDB Driver to Tomcat

1. Copy the MongoDB driver JAR file (`mongodb-driver-sync-4.x.x.jar`) to:
   ```
   $CATALINA_HOME/lib/
   ```
   
   This makes the driver available to all web applications.

### Step 6: Deploy Application to Tomcat

**Option A: Using Tomcat Manager (Recommended for beginners)**

1. Copy the entire project folder to:
   ```
   $CATALINA_HOME/webapps/IntelligentTourGuideFinder/
   ```

2. Make sure your folder structure looks like:
   ```
   $CATALINA_HOME/webapps/IntelligentTourGuideFinder/
   ├── index.jsp
   ├── login.jsp
   ├── register.jsp
   ├── guide.jsp
   ├── tourist.jsp
   └── WEB-INF/
       ├── classes/
       │   └── com/
       │       └── tourguide/
       │           ├── servlet/
       │           └── util/
       └── web.xml
   ```

**Option B: Create WAR File**

1. Create a WAR file from the webapp folder:
   ```bash
   jar cvf IntelligentTourGuideFinder.war -C webapp .
   ```

2. Copy the WAR file to:
   ```
   $CATALINA_HOME/webapps/
   ```

3. Tomcat will automatically extract and deploy it.

### Step 7: Start Tomcat Server

1. Navigate to Tomcat's `bin` directory:
   ```bash
   cd $CATALINA_HOME/bin
   ```

2. Start Tomcat:
   - **Windows**: Run `startup.bat` or `catalina.bat start`
   - **Linux/Mac**: Run `./startup.sh` or `./catalina.sh start`

3. Wait for Tomcat to start (you'll see "Server startup" message)

### Step 8: Access the Application

Open your web browser and navigate to:
```
http://localhost:8080/IntelligentTourGuideFinder/
```

Or if deployed as ROOT:
```
http://localhost:8080/
```

## Usage Guide

### For Tourists:

1. Click "Register" on the home page
2. Fill in username, password, and select "Tourist" as user type
3. After registration, you'll be redirected to the tourist page
4. Click "Refresh Guides List" to see all available guides
5. View guide profiles with their details

### For Guides:

1. Click "Register" on the home page
2. Fill in username, password, and select "Guide" as user type
3. After registration, you'll be redirected to the guide profile page
4. Fill in your profile details:
   - Name
   - Location
   - Language
   - Cost (per day)
   - Phone
5. Click "Save Profile" to save your information
6. Your profile will now be visible to tourists

## Database Collections

The application uses two MongoDB collections:

1. **users** - Stores user accounts
   - username (String)
   - password (String)
   - userType (String) - "guide" or "tourist"

2. **guides** - Stores guide profiles
   - username (String)
   - name (String)
   - location (String)
   - language (String)
   - cost (String)
   - phone (String)

## Troubleshooting

### MongoDB Connection Error

- Make sure MongoDB is running: `mongod` or check MongoDB service
- Verify MongoDB is running on default port 27017
- Check connection string in `MongoDBConnection.java`

### Tomcat Not Starting

- Check if port 8080 is already in use
- Verify `JAVA_HOME` environment variable is set
- Check Tomcat logs in `$CATALINA_HOME/logs/`

### ClassNotFoundException

- Make sure MongoDB driver JAR is in `$CATALINA_HOME/lib/`
- Verify compiled classes are in `WEB-INF/classes/`
- Restart Tomcat after adding JAR files

### 404 Error

- Verify application is deployed in correct folder
- Check URL path matches your deployment folder name
- Ensure `index.jsp` exists in webapp root

## Frontend Integration

### Connecting Frontend to Backend

The frontend HTML/JS files are designed to work with the existing Java servlets:

1. **Form Actions**: HTML forms point to servlet URLs:
   - `LoginServlet` - for login
   - `RegisterServlet` - for registration
   - `GuideServlet` - for guide profile updates
   - `ViewGuideServlet` - for fetching guides

2. **JavaScript Integration**: 
   - `js/auth.js` handles login/register forms
   - `js/profile.js` handles profile updates via `GuideServlet`
   - `js/search.js` fetches guides from `ViewGuideServlet`

3. **Session Management**: 
   - JavaScript uses `sessionStorage` for client-side session
   - Backend servlets handle server-side session via `HttpSession`

4. **Response Handling**:
   - Servlets redirect on success (handled automatically)
   - Error messages can be passed via URL parameters or JSON

### Using the Frontend

1. **Access the new frontend**: Navigate to `http://localhost:8081/IntelligentTourGuideFinder/index.html`
2. **Or use existing JSP**: Original JSP files still work at their original paths
3. **Both work**: You can use either the new HTML frontend or the original JSP pages

### Image Placeholders

The `images/` folder contains placeholder files. Replace them with actual images:
- `hero-bg.jpg` - Hero background image for landing page
- `logo.png` - Application logo
- `default-avatar.png` - Default user avatar

## Security Notes

⚠️ **Important**: This is a beginner-friendly application. For production use:

- Hash passwords (use BCrypt or similar)
- Add input validation and sanitization
- Use HTTPS
- Implement proper error handling
- Add CSRF protection
- Use prepared statements (if using SQL)

## Stopping the Application

1. Stop Tomcat:
   - **Windows**: Run `shutdown.bat` from `$CATALINA_HOME/bin`
   - **Linux/Mac**: Run `./shutdown.sh` from `$CATALINA_HOME/bin`

2. Stop MongoDB (if needed):
   - **Windows**: Stop MongoDB service from Services
   - **Linux/Mac**: `sudo systemctl stop mongod` or kill the process

## Support

For issues or questions, check:
- Tomcat logs: `$CATALINA_HOME/logs/catalina.out`
- MongoDB logs: Check MongoDB log file location

---

**Happy Coding! 🚀**

