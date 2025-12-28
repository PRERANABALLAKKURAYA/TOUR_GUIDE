# Quick Start Guide - 5 Minutes to Running

## Fastest Way to Get Started

### Step 1: Install Prerequisites (One-time setup)

1. **Java JDK**: https://www.oracle.com/java/technologies/downloads/
2. **Tomcat**: https://tomcat.apache.org/download-90.cgi (extract to `C:\apache-tomcat-9`)
3. **MongoDB**: https://www.mongodb.com/try/download/community (install and start service)

### Step 2: Download MongoDB Driver (One-time)

Download these 3 JAR files (same version, e.g., 4.11.1):
- `mongodb-driver-sync-4.11.1.jar`
- `bson-4.11.1.jar`  
- `mongodb-driver-core-4.11.1.jar`

From: https://search.maven.org/artifact/org.mongodb/mongodb-driver-sync

Save to: `C:\libs\` (create folder if needed)

### Step 3: Build the Project

1. Edit `build.bat` - update these lines:
   ```bat
   set TOMCAT_HOME=C:\apache-tomcat-9
   set MONGODB_DRIVER=C:\libs\mongodb-driver-sync-4.11.1.jar
   ```

2. Run: `build.bat`

### Step 4: Deploy

1. Copy MongoDB JARs to Tomcat:
   ```bash
   copy C:\libs\*.jar C:\apache-tomcat-9\lib\
   ```

2. Copy project to Tomcat:
   ```bash
   xcopy /E /I . C:\apache-tomcat-9\webapps\IntelligentTourGuideFinder
   ```

### Step 5: Run

1. Start MongoDB (if not running):
   - Check Windows Services for "MongoDB"
   - Or run: `mongod`

2. Start Tomcat:
   ```bash
   cd C:\apache-tomcat-9\bin
   startup.bat
   ```

3. Open browser:
   ```
   http://localhost:8080/IntelligentTourGuideFinder/
   ```

## That's It! 🎉

Your application is now running. Try:
1. Register as a Guide
2. Fill your profile
3. Register as a Tourist  
4. View the guides!

---

**Need help?** Check `DEPLOYMENT.md` for detailed instructions.

