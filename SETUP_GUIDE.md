# GEOSPATIAL DASHBOARD - Complete Setup Guide

## 📌 Table of Contents
1. [System Requirements](#system-requirements)
2. [Installation Steps](#installation-steps)
3. [Running the Application](#running-the-application)
4. [Troubleshooting](#troubleshooting)

---

## 🖥️ System Requirements

- **Operating System**: Windows 7 or later (also works on Mac/Linux)
- **RAM**: Minimum 2GB (4GB+ recommended)
- **Disk Space**: ~500MB for R + packages
- **Internet**: Required for OpenStreetMap data access
- **Browser**: Modern browser (Chrome, Firefox, Edge, Safari)

---

## 📥 Installation Steps

### Step 1: Install R

1. Go to **https://cran.r-project.org/**
2. Click **"Download R for Windows"**
3. Click **"base"** to download the latest R version
4. Run the installer:
   - Accept the license agreement
   - Choose installation directory (default is fine)
   - Click "Next" through all setup screens
   - Click "Finish"
5. **Verify installation** - Open PowerShell and type:
   ```powershell
   R --version
   ```
   If you see version information, R is installed correctly!

### Step 2: Install RStudio (Recommended but Optional)

1. Go to **https://posit.co/download/rstudio-desktop/**
2. Click **"Download RStudio Desktop (Free)"**
3. Run the installer:
   - It will automatically detect your R installation
   - Click "Next" through all screens
   - Click "Install"
4. Launch RStudio from Start Menu

---

## 🚀 Running the Application

You have **3 options** to run the app. Choose your preferred method:

### ✅ Option 1: Using the Provided Batch Script (Easiest for Windows)

**Windows users with Command Prompt:**

1. Navigate to the application folder:
   ```powershell
   cd "d:\PROJECT\Project R"
   ```

2. Run the batch script:
   ```powershell
   .\run-app.bat
   ```

3. The application will:
   - Check if R is installed
   - Automatically install packages (first run only)
   - Open in your browser automatically
   - Display status messages

**To stop the app**: Press `Ctrl+C` in the command window

---

### ✅ Option 2: Using PowerShell Script

**For PowerShell users:**

1. First, allow script execution (one-time setup):
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

2. Navigate to the application folder:
   ```powershell
   cd "d:\PROJECT\Project R"
   ```

3. Run the PowerShell script:
   ```powershell
   .\run-app.ps1
   ```

4. The application will launch automatically

**To stop the app**: Press `Ctrl+C` in the PowerShell window

---

### ✅ Option 3: Using R Console / RStudio

**If you have RStudio installed:**

1. **Open RStudio**
2. **File → Open File**
3. **Select `app.R`**
4. **Click "Run App"** button in the top-right corner
5. The app will open in a browser window

**To stop the app**: Close the browser window or click "Stop" in RStudio

---

### ✅ Option 4: Direct R Command

**From PowerShell or Command Prompt:**

```powershell
R -e "shiny::runApp('d:\\PROJECT\\Project R\\app.R')"
```

---

## 🎯 First Run Instructions

When you run the app for the first time:

1. **Wait 30-60 seconds**
   - R is installing required packages
   - You'll see package installation messages
   - This only happens on the first run!

2. **A browser window will open automatically**
   - If it doesn't, go to: **http://127.0.0.1:XXXX/**
   - Port number (XXXX) will be shown in console

3. **You're ready to use!**
   - Enter a city name
   - Select a category
   - Click "Generate Map"

---

## 🔧 Troubleshooting

### Issue: "R is not recognized" or "R command not found"

**Solution**: 
1. Restart your computer (allows new PATH to be loaded)
2. Verify R is in Program Files:
   ```powershell
   Test-Path "C:\Program Files\R\R-*.*.* \bin\R.exe"
   ```
3. If not found, reinstall R

---

### Issue: "app.R not found"

**Solution**:
1. Ensure you're in the correct directory:
   ```powershell
   cd "d:\PROJECT\Project R"
   dir  # Should show app.R
   ```
2. If directory doesn't exist, check the correct path

---

### Issue: "Port already in use" or "Cannot open URL"

**Solution**:
1. Stop any other Shiny apps
2. Try running again - a different port will be assigned
3. Check the console for the correct URL

---

### Issue: Application loads but is very slow / takes forever

**Solution**:
1. This is normal for first run (package installation)
2. Subsequent runs should be faster
3. If still slow:
   - Try a smaller city first
   - Some internet connections may be slower
   - Close other resource-intensive apps

---

### Issue: "No internet" or cannot fetch data from OpenStreetMap

**Solution**:
1. Check your internet connection
2. Try a different city name
3. OpenStreetMap might be temporarily down - try again later
4. The error message in the app will explain what went wrong

---

### Issue: Cannot execute PowerShell script

**Solution**:
1. Open PowerShell as Administrator
2. Run:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```
3. Answer "Y" (Yes) to confirm
4. Try running the script again

---

## 📋 File Structure

```
d:\PROJECT\Project R\
├── app.R                    ← Main application (run this!)
├── run-app.bat             ← Batch script launcher
├── run-app.ps1             ← PowerShell script launcher
├── README.md               ← Full documentation
├── QUICK_START.md          ← Quick reference
└── SETUP_GUIDE.md          ← This file
```

---

## 🖥️ System Paths Reference

If you need to add R to your PATH manually:

1. **R Installation Paths** (typical):
   - `C:\Program Files\R\R-4.*.* \bin`
   - Or: `C:\Program Files\R\R-latest\bin`

2. **To add to PATH manually**:
   1. Press `Win + X` → Choose "System"
   2. Click "Advanced system settings"
   3. Click "Environment Variables"
   4. Click "New" under System variables
   5. Variable name: `R_HOME`
   6. Variable value: `C:\Program Files\R\R-4.*.* `
   7. Click OK

---

## 📞 Getting Help

### If R installation fails:
- **Official R Support**: https://cran.r-project.org/
- **R Installation Guide**: https://cran.r-project.org/doc/manuals/r-release/R-admin.html

### If RStudio has issues:
- **RStudio Support**: https://posit.co/support/
- **Community**: https://community.rstudio.com/

### For application questions:
- **Shiny Documentation**: https://shiny.rstudio.com/
- **Leaflet Guide**: https://rstudio.github.io/leaflet/
- **OpenStreetMap**: https://www.openstreetmap.org/

---

## ✅ Verification Checklist

Before running the app, verify:

- [ ] R is installed (check with `R --version`)
- [ ] Internet connection is working
- [ ] You're in the correct directory containing `app.R`
- [ ] You have read/write permissions in the directory
- [ ] At least 500MB free disk space available

---

## 🎓 Quick Learning Path

1. **First use**: Follow "Option 1" (Batch Script) - easiest
2. **Explore**: Try different cities and categories
3. **Learn**: Read the "About" tab in the app
4. **Advanced**: Read the comments in `app.R` to understand the code
5. **Customize**: Modify category options or styling in `app.R`

---

## ⚡ Performance Tips

1. **First run** may take 60 seconds (normal!)
2. **Subsequent runs** are typically 10-30 seconds
3. **Large cities** with popular categories may be slower
4. **Close other apps** if experiencing lag
5. **Zoom in** on the map first for better performance

---

## 🔐 Security Notes

- All data comes from OpenStreetMap (public data)
- No personal data is collected or stored
- No authentication required
- Application runs locally on your computer
- Safe to use - no malware or tracking

---

**Created**: February 2026  
**Status**: Production Ready  
**Version**: 1.0

For the quickest start, just run: **`.\run-app.bat`** 🚀
