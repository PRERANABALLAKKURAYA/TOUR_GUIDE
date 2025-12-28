@echo off
REM Build script for Intelligent Tour Guide Finder
REM This script compiles all Java files

echo Building Intelligent Tour Guide Finder...
echo.

REM Create classes directory if it doesn't exist
if not exist "webapp\WEB-INF\classes" mkdir "webapp\WEB-INF\classes"

REM Set paths (UPDATE THESE PATHS ACCORDING TO YOUR INSTALLATION)
set TOMCAT_HOME=C:\apache-tomcat-9.0.xx
set MONGODB_DRIVER=C:\path\to\mongodb-driver-sync-4.x.x.jar

REM Check if paths are set correctly
if "%TOMCAT_HOME%"=="" (
    echo ERROR: Please set TOMCAT_HOME in this script
    pause
    exit /b 1
)

if not exist "%TOMCAT_HOME%\lib\servlet-api.jar" (
    echo ERROR: servlet-api.jar not found at %TOMCAT_HOME%\lib\
    echo Please update TOMCAT_HOME in this script
    pause
    exit /b 1
)

REM Compile Java files
echo Compiling Java files...
javac -d webapp\WEB-INF\classes -cp "%TOMCAT_HOME%\lib\servlet-api.jar;%MONGODB_DRIVER%" src\com\tourguide\util\*.java src\com\tourguide\servlet\*.java

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Build successful!
    echo Compiled classes are in: webapp\WEB-INF\classes\
    echo.
    echo Next steps:
    echo 1. Copy mongodb-driver-sync-4.x.x.jar to %TOMCAT_HOME%\lib\
    echo 2. Copy the entire project to %TOMCAT_HOME%\webapps\IntelligentTourGuideFinder\
    echo 3. Start Tomcat server
) else (
    echo.
    echo Build failed! Please check the errors above.
    echo.
    echo Make sure:
    echo - Java JDK is installed and in PATH
    echo - TOMCAT_HOME is set correctly in this script
    echo - MongoDB driver JAR path is correct
)

pause

