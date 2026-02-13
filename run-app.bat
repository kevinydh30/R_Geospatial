@echo off
REM ============================================================================
REM GEOSPATIAL DASHBOARD - Batch Launcher
REM This script safely launches the R Shiny application
REM ============================================================================

echo.
echo ============================================================================
echo     GEOSPATIAL DASHBOARD - R Shiny Application Launcher
echo ============================================================================
echo.

REM Check if R is installed
where /q R.exe
if errorlevel 1 (
    echo [ERROR] R is not installed or not in PATH
    echo.
    echo Please install R first:
    echo   1. Visit: https://cran.r-project.org/
    echo   2. Download "R for Windows"
    echo   3. Run installer and follow setup wizard
    echo.
    echo After R is installed, run this script again.
    echo.
    pause
    exit /b 1
)

echo [OK] R is installed and accessible
echo.

REM Navigate to the application directory
cd /d "d:\PROJECT\Project R" || (
    echo [ERROR] Could not navigate to application directory
    echo Please ensure the path exists: d:\PROJECT\Project R
    pause
    exit /b 1
)

echo [OK] Working directory: %cd%
echo.

REM Check if app.R exists
if not exist "app.R" (
    echo [ERROR] app.R not found in the current directory
    pause
    exit /b 1
)

echo [OK] app.R found
echo.
echo ============================================================================
echo Starting the application...
echo ============================================================================
echo.
echo NOTE: 
echo   - First run may take 30-60 seconds (installing packages)
echo   - The browser will open automatically
echo   - Press Ctrl+C in this window to stop the app
echo.
echo ============================================================================
echo.

REM Run the Shiny app
R -e "shiny::runApp('app.R')" --vanilla --slave

REM If we get here, the app has been stopped
echo.
echo ============================================================================
echo Application stopped.
echo ============================================================================
echo.
pause
