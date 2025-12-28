# Download, install, and run Tomcat with the application
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installing and Running Tomcat" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$tomcatVersion = "9.0.87"
$tomcatUrl = "https://archive.apache.org/dist/tomcat/tomcat-9/v$tomcatVersion/bin/apache-tomcat-$tomcatVersion-windows-x64.zip"
$tomcatDir = "C:\apache-tomcat-9.0"
$zipFile = "$env:TEMP\tomcat.zip"

# Check if Tomcat already exists
if (Test-Path $tomcatDir) {
    Write-Host "Tomcat already exists at: $tomcatDir" -ForegroundColor Green
} else {
    Write-Host "Downloading Tomcat $tomcatVersion..." -ForegroundColor Yellow
    Write-Host "This may take a few minutes..." -ForegroundColor Gray
    
    try {
        Invoke-WebRequest -Uri $tomcatUrl -OutFile $zipFile -UseBasicParsing
        Write-Host "Download complete!" -ForegroundColor Green
        
        Write-Host "Extracting Tomcat..." -ForegroundColor Yellow
        Expand-Archive -Path $zipFile -DestinationPath "C:\" -Force
        Rename-Item -Path "C:\apache-tomcat-$tomcatVersion" -NewName "apache-tomcat-9.0" -Force
        Write-Host "Extraction complete!" -ForegroundColor Green
        
        Remove-Item -Path $zipFile -Force
    } catch {
        Write-Host "Failed to download Tomcat automatically" -ForegroundColor Red
        Write-Host "Error: $_" -ForegroundColor Red
        Write-Host ""
        Write-Host "Please download manually from: https://tomcat.apache.org/download-90.cgi" -ForegroundColor Yellow
        Write-Host "Extract to: C:\apache-tomcat-9.0" -ForegroundColor Yellow
        exit 1
    }
}

# Verify Tomcat installation
if (-not (Test-Path "$tomcatDir\bin\startup.bat")) {
    Write-Host "Tomcat installation incomplete!" -ForegroundColor Red
    exit 1
}

Write-Host "Tomcat installed at: $tomcatDir" -ForegroundColor Green
Write-Host ""

# Deploy application
Write-Host "Deploying application..." -ForegroundColor Yellow

# Copy MongoDB JARs
$mongoJars = Get-ChildItem -Path "libs" -Filter "mongodb*.jar"
$mongoJars += Get-ChildItem -Path "libs" -Filter "bson*.jar"

foreach ($jar in $mongoJars) {
    $dest = "$tomcatDir\lib\$($jar.Name)"
    Copy-Item -Path $jar.FullName -Destination $dest -Force -ErrorAction SilentlyContinue
}

# Copy project to webapps
$webappDest = "$tomcatDir\webapps\IntelligentTourGuideFinder"
if (Test-Path $webappDest) {
    Remove-Item -Path $webappDest -Recurse -Force
}
New-Item -ItemType Directory -Path $webappDest -Force | Out-Null
Copy-Item -Path "webapp\*" -Destination $webappDest -Recurse -Force

Write-Host "Deployment complete!" -ForegroundColor Green
Write-Host ""

# Check if Tomcat is already running
$tomcatProcess = Get-Process -Name "java" -ErrorAction SilentlyContinue | Where-Object { $_.Path -like "*tomcat*" }
if ($tomcatProcess) {
    Write-Host "Tomcat appears to be running. Stopping it first..." -ForegroundColor Yellow
    & "$tomcatDir\bin\shutdown.bat"
    Start-Sleep -Seconds 3
}

# Start Tomcat
Write-Host "Starting Tomcat server..." -ForegroundColor Yellow
Write-Host "Please wait for Tomcat to start..." -ForegroundColor Gray
Write-Host ""

$startupScript = "$tomcatDir\bin\startup.bat"
Start-Process -FilePath $startupScript -WindowStyle Normal

# Wait a bit for Tomcat to start
Start-Sleep -Seconds 8

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Application is starting!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Tomcat is starting. Please wait 10-15 seconds..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Then open your browser and go to:" -ForegroundColor Cyan
Write-Host "http://localhost:8080/IntelligentTourGuideFinder/" -ForegroundColor White
Write-Host ""
Write-Host "To stop Tomcat later, run:" -ForegroundColor Gray
Write-Host "$tomcatDir\bin\shutdown.bat" -ForegroundColor Gray
Write-Host ""

