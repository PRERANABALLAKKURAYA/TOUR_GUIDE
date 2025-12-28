# Download MongoDB Java Driver JARs
Write-Host "Downloading MongoDB Java Driver..." -ForegroundColor Yellow

# Create libs directory
New-Item -ItemType Directory -Path "libs" -Force | Out-Null

# MongoDB Driver version
$version = "4.11.1"
$baseUrl = "https://repo1.maven.org/maven2/org/mongodb"

# JARs to download
$jars = @(
    @{Name="mongodb-driver-sync"; Path="mongodb-driver-sync/$version/mongodb-driver-sync-$version.jar"},
    @{Name="bson"; Path="bson/$version/bson-$version.jar"},
    @{Name="mongodb-driver-core"; Path="mongodb-driver-core/$version/mongodb-driver-core-$version.jar"}
)

foreach ($jar in $jars) {
    $url = "$baseUrl/$($jar.Path)"
    $outputPath = "libs\$($jar.Name)-$version.jar"
    
    Write-Host "Downloading $($jar.Name)..." -ForegroundColor Yellow
    try {
        Invoke-WebRequest -Uri $url -OutFile $outputPath -UseBasicParsing
        Write-Host "  Downloaded: $outputPath" -ForegroundColor Green
    } catch {
        Write-Host "  Failed to download $($jar.Name)" -ForegroundColor Red
        Write-Host "  Error: $_" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Download complete! JARs are in the 'libs' folder" -ForegroundColor Green

