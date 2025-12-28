# Setup Checklist for Intelligent Tour Guide Finder

## ✅ Pre-Deployment Checklist

### 1. Software Installation

- [ ] **Java JDK 8+** installed
  - Verify: `java -version`
  - Download: https://www.oracle.com/java/technologies/downloads/

- [ ] **Apache Tomcat 9.x or 10.x** installed
  - Location: `C:\apache-tomcat-9.0.xx` (or your path)
  - Download: https://tomcat.apache.org/download-90.cgi
  - Verify: Check `$CATALINA_HOME/bin/startup.bat` exists

- [ ] **MongoDB** installed and running
  - Verify: `mongosh` or `mongo` command works
  - Download: https://www.mongodb.com/try/download/community
  - Service running: Check Windows Services or run `mongod`

### 2. Required JAR Files

Download these MongoDB Java Driver JARs:

- [ ] **mongodb-driver-sync-4.x.x.jar**
  - Download: https://search.maven.org/artifact/org.mongodb/mongodb-driver-sync
  - Save location: `C:\libs\mongodb-driver-sync-4.11.1.jar` (or your path)

- [ ] **bson-4.x.x.jar**
  - Download: https://search.maven.org/artifact/org.mongodb/bson
  - Save location: `C:\libs\bson-4.11.1.jar`

- [ ] **mongodb-driver-core-4.x.x.jar** (dependency)
  - Download: https://search.maven.org/artifact/org.mongodb/mongodb-driver-core
  - Save location: `C:\libs\mongodb-driver-core-4.11.1.jar`

**Note**: All three JARs must be the same version (e.g., all 4.11.1)

### 3. Project Structure Verification

Verify your project has this structure:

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
│   ├── index.jsp
│   ├── login.jsp
│   ├── register.jsp
│   ├── guide.jsp
│   ├── tourist.jsp
│   └── WEB-INF/
│       ├── classes/ (will be created during build)
│       └── web.xml
├── build.bat
├── README.md
├── DEPLOYMENT.md
└── SETUP_CHECKLIST.md
```

### 4. Build Process

- [ ] **Update build.bat** with correct paths:
  ```bat
  set TOMCAT_HOME=C:\apache-tomcat-9.0.xx
  set MONGODB_DRIVER=C:\libs\mongodb-driver-sync-4.11.1.jar
  ```

- [ ] **Run build.bat** to compile Java files
  - Verify: `webapp\WEB-INF\classes\com\tourguide\` contains `.class` files

### 5. Deployment Steps

- [ ] **Copy MongoDB JARs to Tomcat lib:**
  ```bash
  copy C:\libs\mongodb-driver-sync-4.11.1.jar C:\apache-tomcat-9.0.xx\lib\
  copy C:\libs\bson-4.11.1.jar C:\apache-tomcat-9.0.xx\lib\
  copy C:\libs\mongodb-driver-core-4.11.1.jar C:\apache-tomcat-9.0.xx\lib\
  ```

- [ ] **Deploy application to Tomcat:**
  - Copy project to: `C:\apache-tomcat-9.0.xx\webapps\IntelligentTourGuideFinder\`
  - OR create WAR file and copy to `webapps\`

- [ ] **Start Tomcat:**
  ```bash
  cd C:\apache-tomcat-9.0.xx\bin
  startup.bat
  ```

- [ ] **Verify Tomcat started:**
  - Check console for: "Server startup in [XXXX] milliseconds"
  - Or check: http://localhost:8080 (should show Tomcat welcome page)

### 6. Testing

- [ ] **Access application:**
  - URL: http://localhost:8080/IntelligentTourGuideFinder/
  - Should see home page with Login/Register buttons

- [ ] **Test Registration:**
  - Register as Guide
  - Register as Tourist
  - Verify no errors

- [ ] **Test Login:**
  - Login with registered credentials
  - Verify redirect to correct page (guide.jsp or tourist.jsp)

- [ ] **Test Guide Profile:**
  - Login as Guide
  - Fill profile form
  - Save profile
  - Verify success message

- [ ] **Test Tourist View:**
  - Login as Tourist
  - View guides list
  - Verify guide profiles are displayed

### 7. Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| Port 8080 in use | Change port in `server.xml` or stop conflicting service |
| MongoDB connection error | Verify MongoDB is running: `mongosh` |
| ClassNotFoundException | Copy MongoDB JARs to `$CATALINA_HOME/lib/` and restart |
| 404 Not Found | Check folder name matches URL path |
| Compilation errors | Verify all JAR paths in build.bat are correct |

---

## Quick Start Commands

### Start MongoDB (if not running as service):
```bash
mongod
```

### Compile Project:
```bash
build.bat
```

### Start Tomcat:
```bash
cd C:\apache-tomcat-9.0.xx\bin
startup.bat
```

### Stop Tomcat:
```bash
cd C:\apache-tomcat-9.0.xx\bin
shutdown.bat
```

### Access Application:
```
http://localhost:8080/IntelligentTourGuideFinder/
```

---

## Success Indicators

✅ **Everything is working if:**
- Tomcat starts without errors
- Application URL loads the home page
- You can register new users
- You can login successfully
- Guides can save profiles
- Tourists can view guide profiles

---

**Once all items are checked, your application is ready! 🚀**

