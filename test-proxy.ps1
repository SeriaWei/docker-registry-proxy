# test-proxy.ps1 - PowerShell script to test the Docker registry proxy

Write-Host "Testing Docker registry proxy..." -ForegroundColor Green
Write-Host "Make sure the registry proxy is running with: docker-compose up -d"

# Pull an image through the proxy
Write-Host "Pulling nginx:latest through the proxy..." -ForegroundColor Yellow
docker pull localhost:5000/library/nginx:latest

if ($LASTEXITCODE -eq 0) {
    Write-Host "Successfully pulled nginx:latest through the proxy!" -ForegroundColor Green
    Write-Host "Image is now cached locally and subsequent pulls will be faster." -ForegroundColor Green
} else {
    Write-Host "Failed to pull image through the proxy." -ForegroundColor Red
    Write-Host "Make sure the proxy is running and accessible." -ForegroundColor Red
}

# Optionally, try to tag and push an image to verify write operations
Write-Host "Tagging and pushing to verify write operations..." -ForegroundColor Yellow
docker tag localhost:5000/library/nginx:latest localhost:5000/test-image:latest
docker push localhost:5000/test-image:latest

if ($LASTEXITCODE -eq 0) {
    Write-Host "Successfully pushed test image to the proxy!" -ForegroundColor Green
} else {
    Write-Host "Failed to push test image to the proxy." -ForegroundColor Red
}