# Start Tomcat on port 8082
Write-Host "Starting Tomcat on port 8082..." -ForegroundColor Yellow

$tomcatDir = "C:\apache-tomcat-9.0"
$startupScript = "$tomcatDir\bin\startup.bat"

# Set JAVA_HOME if not set
if (-not $env:JAVA_HOME) {
    $javaPath = (Get-Command java).Source
    $javaBin = Split-Path $javaPath
    $javaHome = Split-Path $javaBin
    $env:JAVA_HOME = $javaHome
    Write-Host "Set JAVA_HOME to: $env:JAVA_HOME" -ForegroundColor Gray
}

# Set CATALINA_HOME
$env:CATALINA_HOME = $tomcatDir

# Start Tomcat
Write-Host "Launching Tomcat..." -ForegroundColor Yellow
Start-Process -FilePath $startupScript -WindowStyle Normal

Write-Host ""
Write-Host "Tomcat is starting. Please wait 15-20 seconds..." -ForegroundColor Yellow
Write-Host "Then access: http://localhost:8082/IntelligentTourGuideFinder/" -ForegroundColor Cyan
Write-Host ""

