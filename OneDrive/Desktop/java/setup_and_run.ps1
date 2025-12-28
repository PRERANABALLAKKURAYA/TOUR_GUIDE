# PowerShell script to setup and run Intelligent Tour Guide Finder
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Intelligent Tour Guide Finder - Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check Java
Write-Host "Checking Java installation..." -ForegroundColor Yellow
$javaCheck = java -version 2>&1
if ($LASTEXITCODE -eq 0) {
    $javaVersion = $javaCheck | Select-Object -First 1
    Write-Host "Java found: $javaVersion" -ForegroundColor Green
} else {
    Write-Host "Java not found! Please install Java JDK 8+" -ForegroundColor Red
    exit 1
}

# Check MongoDB
Write-Host ""
Write-Host "Checking MongoDB..." -ForegroundColor Yellow
$mongoService = Get-Service -Name "*mongo*" -ErrorAction SilentlyContinue
if ($mongoService) {
    if ($mongoService.Status -eq "Running") {
        Write-Host "MongoDB service is running" -ForegroundColor Green
    } else {
        Write-Host "MongoDB service found but not running" -ForegroundColor Yellow
        Write-Host "Starting MongoDB service..." -ForegroundColor Yellow
        Start-Service -Name $mongoService.Name -ErrorAction SilentlyContinue
    }
} else {
    Write-Host "MongoDB service not found" -ForegroundColor Yellow
    Write-Host "Please make sure MongoDB is installed and running" -ForegroundColor Yellow
}

# Check for MongoDB Driver
Write-Host ""
Write-Host "Checking MongoDB Java Driver..." -ForegroundColor Yellow
$mongoDriver = Get-ChildItem -Path "." -Filter "mongodb-driver-sync*.jar" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $mongoDriver) {
    Write-Host "MongoDB Driver not found in project" -ForegroundColor Yellow
    Write-Host "Please download from: https://search.maven.org/artifact/org.mongodb/mongodb-driver-sync" -ForegroundColor Yellow
} else {
    Write-Host "MongoDB Driver found: $($mongoDriver.Name)" -ForegroundColor Green
}

# Check for Tomcat
Write-Host ""
Write-Host "Checking Apache Tomcat..." -ForegroundColor Yellow
$tomcatPaths = @(
    "C:\apache-tomcat-9.0*",
    "C:\Program Files\Apache Software Foundation\Tomcat 9.0",
    "$env:USERPROFILE\apache-tomcat-9.0*"
)

$tomcatFound = $false
foreach ($path in $tomcatPaths) {
    $tomcatDir = Get-ChildItem -Path $path -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($tomcatDir -and (Test-Path "$($tomcatDir.FullName)\lib\servlet-api.jar")) {
        Write-Host "Tomcat found at: $($tomcatDir.FullName)" -ForegroundColor Green
        $env:CATALINA_HOME = $tomcatDir.FullName
        $tomcatFound = $true
        break
    }
}

if (-not $tomcatFound) {
    Write-Host "Tomcat not found in common locations" -ForegroundColor Red
    Write-Host "Please install Tomcat or update build.bat with your Tomcat path" -ForegroundColor Yellow
    Write-Host "Download from: https://tomcat.apache.org/download-90.cgi" -ForegroundColor Yellow
}

# Try to compile
Write-Host ""
Write-Host "Attempting to compile Java files..." -ForegroundColor Yellow

# Check for servlet-api in libs folder
$servletApiLocal = "libs\servlet-api.jar"
$servletApi = $null

if (Test-Path $servletApiLocal) {
    $servletApi = (Resolve-Path $servletApiLocal).Path
    Write-Host "Using local servlet-api: $servletApi" -ForegroundColor Gray
} elseif ($tomcatFound) {
    $servletApi = "$env:CATALINA_HOME\lib\servlet-api.jar"
    Write-Host "Using Tomcat servlet-api: $servletApi" -ForegroundColor Gray
}

if ($mongoDriver -and $servletApi) {
    # Find all MongoDB driver JARs in libs folder
    $allMongoJars = Get-ChildItem -Path "libs" -Filter "mongodb*.jar" | ForEach-Object { $_.FullName }
    $allMongoJars += Get-ChildItem -Path "libs" -Filter "bson*.jar" | ForEach-Object { $_.FullName }
    $classpath = "$servletApi;" + ($allMongoJars -join ";")
    
    Write-Host "Classpath: $classpath" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Compiling..." -ForegroundColor Yellow
    
    $compileCmd = "javac -d webapp\WEB-INF\classes -cp `"$classpath`" src\com\tourguide\util\*.java src\com\tourguide\servlet\*.java"
    Invoke-Expression $compileCmd
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Compilation successful!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Next steps:" -ForegroundColor Cyan
        if ($tomcatFound) {
            Write-Host "1. Copy MongoDB JARs from libs\ to: $env:CATALINA_HOME\lib\" -ForegroundColor White
            Write-Host "2. Copy project to: $env:CATALINA_HOME\webapps\IntelligentTourGuideFinder\" -ForegroundColor White
            Write-Host "3. Start Tomcat: $env:CATALINA_HOME\bin\startup.bat" -ForegroundColor White
            Write-Host "4. Access: http://localhost:8080/IntelligentTourGuideFinder/" -ForegroundColor White
        } else {
            Write-Host "1. Install Apache Tomcat 9.x from: https://tomcat.apache.org/download-90.cgi" -ForegroundColor White
            Write-Host "2. Copy MongoDB JARs from libs\ to: $CATALINA_HOME\lib\" -ForegroundColor White
            Write-Host "3. Copy project to: $CATALINA_HOME\webapps\IntelligentTourGuideFinder\" -ForegroundColor White
            Write-Host "4. Start Tomcat and access: http://localhost:8080/IntelligentTourGuideFinder/" -ForegroundColor White
        }
    } else {
        Write-Host "Compilation failed. Check errors above." -ForegroundColor Red
    }
} else {
    Write-Host "Cannot compile - missing servlet-api or MongoDB driver" -ForegroundColor Yellow
    if (-not $servletApi) {
        Write-Host "  Run: powershell -ExecutionPolicy Bypass -File download_servlet_api.ps1" -ForegroundColor Yellow
    }
    if (-not $mongoDriver) {
        Write-Host "  Run: powershell -ExecutionPolicy Bypass -File download_mongodb_driver.ps1" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup check complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
