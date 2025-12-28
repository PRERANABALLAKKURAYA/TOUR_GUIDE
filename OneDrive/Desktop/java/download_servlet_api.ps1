# Download servlet-api.jar for compilation (javax.servlet version)
Write-Host "Downloading servlet-api.jar (javax.servlet)..." -ForegroundColor Yellow

# Create libs directory if it doesn't exist
New-Item -ItemType Directory -Path "libs" -Force | Out-Null

# Download servlet-api.jar 4.0 (last version with javax.servlet)
$url = "https://repo1.maven.org/maven2/javax/servlet/javax.servlet-api/4.0.1/javax.servlet-api-4.0.1.jar"
$outputPath = "libs\servlet-api.jar"

try {
    Write-Host "Downloading javax.servlet-api-4.0.1.jar..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri $url -OutFile $outputPath -UseBasicParsing
    Write-Host "Downloaded: $outputPath" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can now compile the project!" -ForegroundColor Green
} catch {
    Write-Host "Failed to download servlet-api.jar" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
}
