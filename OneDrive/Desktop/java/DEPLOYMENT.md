# Quick Deployment Guide

## Step-by-Step Localhost Deployment

### Prerequisites Checklist

- [ ] Java JDK 8+ installed
- [ ] Apache Tomcat 9.x or 10.x installed
- [ ] MongoDB installed and running
- [ ] MongoDB Java Driver downloaded

---

## Step 1: Verify MongoDB is Running

Open a new terminal/command prompt and check if MongoDB is running:

```bash
# Windows - Check if MongoDB service is running
sc query MongoDB

# Or try to connect
mongosh
```

If MongoDB is not running:
- **Windows**: Start MongoDB service from Services (services.msc) or run `mongod`
- **Linux/Mac**: `sudo systemctl start mongod`

---

## Step 2: Download MongoDB Java Driver

1. Go to: https://search.maven.org/artifact/org.mongodb/mongodb-driver-sync
2. Download the latest version (e.g., `mongodb-driver-sync-4.11.1.jar`)
3. Save it to a known location (e.g., `C:\libs\mongodb-driver-sync-4.11.1.jar`)

**Note**: You'll also need the BSON driver. Download from:
- https://search.maven.org/artifact/org.mongodb/bson

---

## Step 3: Compile the Project

### Option A: Using the Build Script (Windows)

1. Edit `build.bat` and update these lines:
   ```bat
   set TOMCAT_HOME=C:\apache-tomcat-9.0.xx
   set MONGODB_DRIVER=C:\path\to\mongodb-driver-sync-4.x.x.jar
   ```

2. Run the build script:
   ```bash
   build.bat
   ```

### Option B: Manual Compilation

1. Create the classes directory:
   ```bash
   mkdir webapp\WEB-INF\classes
   ```

2. Compile (update paths as needed):
   ```bash
   javac -d webapp\WEB-INF\classes -cp "C:\apache-tomcat-9.0.xx\lib\servlet-api.jar;C:\libs\mongodb-driver-sync-4.11.1.jar;C:\libs\bson-4.11.1.jar" src\com\tourguide\util\*.java src\com\tourguide\servlet\*.java
   ```

---

## Step 4: Copy MongoDB Driver to Tomcat

Copy the MongoDB driver JAR files to Tomcat's lib directory:

```bash
copy C:\libs\mongodb-driver-sync-4.11.1.jar C:\apache-tomcat-9.0.xx\lib\
copy C:\libs\bson-4.11.1.jar C:\apache-tomcat-9.0.xx\lib\
```

**Required JAR files:**
- `mongodb-driver-sync-4.x.x.jar`
- `bson-4.x.x.jar`
- `mongodb-driver-core-4.x.x.jar` (usually included as dependency)

---

## Step 5: Deploy to Tomcat

### Method 1: Direct Copy (Easiest)

1. Copy the entire project folder to Tomcat's webapps directory:
   ```bash
   xcopy /E /I . C:\apache-tomcat-9.0.xx\webapps\IntelligentTourGuideFinder
   ```

2. Make sure the structure looks like:
   ```
   C:\apache-tomcat-9.0.xx\webapps\IntelligentTourGuideFinder\
   ├── index.jsp
   ├── login.jsp
   ├── register.jsp
   ├── guide.jsp
   ├── tourist.jsp
   └── WEB-INF\
       ├── classes\
       │   └── com\
       │       └── tourguide\
       │           ├── servlet\
       │           └── util\
       └── web.xml
   ```

### Method 2: Create WAR File

1. Navigate to the project root
2. Create WAR file:
   ```bash
   jar cvf IntelligentTourGuideFinder.war -C webapp .
   ```

3. Copy WAR to Tomcat:
   ```bash
   copy IntelligentTourGuideFinder.war C:\apache-tomcat-9.0.xx\webapps\
   ```

4. Tomcat will automatically extract it

---

## Step 6: Start Tomcat

1. Navigate to Tomcat's bin directory:
   ```bash
   cd C:\apache-tomcat-9.0.xx\bin
   ```

2. Start Tomcat:
   ```bash
   startup.bat
   ```

3. Wait for the message: `Server startup in [XXXX] milliseconds`

---

## Step 7: Access the Application

Open your web browser and go to:

```
http://localhost:8080/IntelligentTourGuideFinder/
```

You should see the home page with "Login" and "Register" buttons.

---

## Step 8: Test the Application

### Test Registration:

1. Click "Register"
2. Create a Guide account:
   - Username: `guide1`
   - Password: `pass123`
   - User Type: Guide
3. Fill in guide profile details
4. Click "Save Profile"

### Test Tourist View:

1. Logout (or open incognito window)
2. Register as Tourist:
   - Username: `tourist1`
   - Password: `pass123`
   - User Type: Tourist
3. You should see the guide you created!

---

## Troubleshooting

### Port 8080 Already in Use

If Tomcat can't start because port 8080 is busy:

1. Edit `server.xml` in `$CATALINA_HOME/conf/`
2. Find the line: `<Connector port="8080"...`
3. Change to: `<Connector port="8081"...`
4. Access at: `http://localhost:8081/IntelligentTourGuideFinder/`

### MongoDB Connection Error

If you see connection errors:

1. Verify MongoDB is running:
   ```bash
   mongosh
   ```

2. Check MongoDB connection string in `MongoDBConnection.java`:
   ```java
   private static final String CONNECTION_STRING = "mongodb://localhost:27017";
   ```

3. Test connection:
   ```bash
   mongosh "mongodb://localhost:27017"
   ```

### ClassNotFoundException

If you see `ClassNotFoundException`:

1. Verify MongoDB driver JARs are in `$CATALINA_HOME/lib/`
2. Restart Tomcat after adding JARs
3. Check Tomcat logs: `$CATALINA_HOME/logs/catalina.out`

### 404 Not Found

1. Check application folder name matches URL
2. Verify `index.jsp` exists in webapp root
3. Check Tomcat logs for deployment errors

---

## Stopping the Application

1. Stop Tomcat:
   ```bash
   cd C:\apache-tomcat-9.0.xx\bin
   shutdown.bat
   ```

2. Stop MongoDB (if needed):
   - Windows: Stop MongoDB service from Services
   - Or: `taskkill /F /IM mongod.exe`

---

## Quick Reference

| Component | Location/URL |
|-----------|--------------|
| Application URL | http://localhost:8080/IntelligentTourGuideFinder/ |
| Tomcat Home | C:\apache-tomcat-9.0.xx |
| MongoDB | localhost:27017 |
| Database Name | tourguide_db |
| Collections | users, guides |

---

**That's it! Your application should now be running on localhost! 🎉**

