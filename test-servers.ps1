# Test script to check if servers are running
Write-Host "🔍 Checking server status..." -ForegroundColor Green

# Check if ports are listening
Write-Host "`n📡 Checking port 5000 (Backend)..." -ForegroundColor Yellow
$backend = netstat -an | Select-String ":5000"
if ($backend) {
    Write-Host "✅ Backend server is running on port 5000" -ForegroundColor Green
} else {
    Write-Host "❌ Backend server is NOT running on port 5000" -ForegroundColor Red
}

Write-Host "`n📡 Checking port 3000 (Frontend)..." -ForegroundColor Yellow
$frontend = netstat -an | Select-String ":3000"
if ($frontend) {
    Write-Host "✅ Frontend server is running on port 3000" -ForegroundColor Green
} else {
    Write-Host "❌ Frontend server is NOT running on port 3000" -ForegroundColor Red
}

Write-Host "`n🌐 Testing API endpoints..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:5000/api/health" -TimeoutSec 5
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ Backend API is responding" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ Backend API is not responding: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n📋 Summary:" -ForegroundColor Cyan
Write-Host "• Backend: http://localhost:5000" -ForegroundColor White
Write-Host "• Frontend: http://localhost:3000" -ForegroundColor White
Write-Host "• API Health: http://localhost:5000/api/health" -ForegroundColor White

Write-Host "`n🚀 Next steps:" -ForegroundColor Green
Write-Host "1. Open your browser and go to http://localhost:3000" -ForegroundColor White
Write-Host "2. You should see the Appointment Booking System landing page" -ForegroundColor White
Write-Host "3. If you see a blank page, wait 30-60 seconds for React to compile" -ForegroundColor White
