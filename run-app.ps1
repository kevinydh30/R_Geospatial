# ============================================================================
# GEOSPATIAL DASHBOARD - PowerShell Launcher
# This script safely launches the R Shiny application
# ============================================================================

Write-Host ""
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host "     GEOSPATIAL DASHBOARD - R Shiny Application Launcher" -ForegroundColor Cyan
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host ""

# Check if R is installed
$RPath = Get-Command R -ErrorAction SilentlyContinue
if (-not $RPath) {
    Write-Host "[ERROR] R is not installed or not in PATH" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install R first:" -ForegroundColor Yellow
    Write-Host "  1. Visit: https://cran.r-project.org/" -ForegroundColor White
    Write-Host "  2. Download 'R for Windows'" -ForegroundColor White
    Write-Host "  3. Run installer and follow setup wizard" -ForegroundColor White
    Write-Host ""
    Write-Host "After R is installed, run this script again." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[OK] R is installed and accessible" -ForegroundColor Green
Write-Host ""

# Navigate to the application directory
$AppPath = "d:\PROJECT\Project R"
if (-not (Test-Path $AppPath)) {
    Write-Host "[ERROR] Could not find application directory" -ForegroundColor Red
    Write-Host "Path not found: $AppPath" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Set-Location $AppPath
Write-Host "[OK] Working directory: $(Get-Location)" -ForegroundColor Green
Write-Host ""

# Check if app.R exists
if (-not (Test-Path "app.R")) {
    Write-Host "[ERROR] app.R not found in the current directory" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[OK] app.R found" -ForegroundColor Green
Write-Host ""
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host "Starting the application..." -ForegroundColor Cyan
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "NOTE:" -ForegroundColor Yellow
Write-Host "  - First run may take 30-60 seconds (installing packages)" -ForegroundColor White
Write-Host "  - The browser will open automatically" -ForegroundColor White
Write-Host "  - Press Ctrl+C to stop the app" -ForegroundColor White
Write-Host ""
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host ""

# Run the Shiny app
& R -e "shiny::runApp('app.R')" --vanilla --slave

Write-Host ""
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host "Application stopped." -ForegroundColor Cyan
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to exit"
