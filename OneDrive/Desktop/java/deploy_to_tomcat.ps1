# Script to deploy the application to Tomcat
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Deploying to Tomcat" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Tomcat is found
$tomcatPaths = @(
    "C:\apache-tomcat-9.0*",
    "C:\Program Files\Apache Software Foundation\Tomcat 9.0",
    "$env:USERPROFILE\apache-tomcat-9.0*"
)

$tomcatFound = $false
$tomcatPath = $null

foreach ($path in $tomcatPaths) {
    $tomcatDir = Get-ChildItem -Path $path -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($tomcatDir -and (Test-Path "$($tomcatDir.FullName)\lib\servlet-api.jar")) {
        $tomcatPath = $tomcatDir.FullName
        $tomcatFound = $true
        break
    }
}

if (-not $tomcatFound) {
    Write-Host "Tomcat not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please:" -ForegroundColor Yellow
    Write-Host "1. Download Tomcat 9.x from: https://tomcat.apache.org/download-90.cgi" -ForegroundColor White
    Write-Host "2. Extract to: C:\apache-tomcat-9.0" -ForegroundColor White
    Write-Host "3. Run this script again" -ForegroundColor White
    Write-Host ""
    Write-Host "OR manually:" -ForegroundColor Yellow
    Write-Host "1. Copy MongoDB JARs from libs\ to: YOUR_TOMCAT\lib\" -ForegroundColor White
    Write-Host "2. Copy entire project to: YOUR_TOMCAT\webapps\IntelligentTourGuideFinder\" -ForegroundColor White
    Write-Host "3. Start Tomcat: YOUR_TOMCAT\bin\startup.bat" -ForegroundColor White
    exit 1
}

Write-Host "Tomcat found at: $tomcatPath" -ForegroundColor Green
Write-Host ""

# Copy MongoDB JARs to Tomcat lib
Write-Host "Copying MongoDB JARs to Tomcat..." -ForegroundColor Yellow
$mongoJars = Get-ChildItem -Path "libs" -Filter "mongodb*.jar"
$mongoJars += Get-ChildItem -Path "libs" -Filter "bson*.jar"

foreach ($jar in $mongoJars) {
    $dest = "$tomcatPath\lib\$($jar.Name)"
    Copy-Item -Path $jar.FullName -Destination $dest -Force
    Write-Host "  Copied: $($jar.Name)" -ForegroundColor Gray
}

# Copy project to webapps
Write-Host ""
Write-Host "Copying project to Tomcat webapps..." -ForegroundColor Yellow
$webappDest = "$tomcatPath\webapps\IntelligentTourGuideFinder"

if (Test-Path $webappDest) {
    Remove-Item -Path $webappDest -Recurse -Force
}

New-Item -ItemType Directory -Path $webappDest -Force | Out-Null

# Copy webapp folder
Copy-Item -Path "webapp\*" -Destination $webappDest -Recurse -Force
Write-Host "  Copied webapp files" -ForegroundColor Gray

Write-Host ""
Write-Host "Deployment complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Start Tomcat: $tomcatPath\bin\startup.bat" -ForegroundColor White
Write-Host "2. Wait for Tomcat to start" -ForegroundColor White
Write-Host "3. Open browser: http://localhost:8080/IntelligentTourGuideFinder/" -ForegroundColor White
Write-Host ""
Write-Host "To stop Tomcat: $tomcatPath\bin\shutdown.bat" -ForegroundColor Gray

