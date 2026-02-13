# GEOSPATIAL DASHBOARD - Installation & Troubleshooting Checklist

## ✅ Pre-Installation Checklist

Before starting, verify:

- [ ] Windows 7 or later OS
- [ ] Administrator access to install software
- [ ] At least 2GB RAM available
- [ ] 500MB free disk space
- [ ] Internet connection available
- [ ] Modern web browser installed (Chrome, Firefox, Edge, Safari)

---

## 📥 Installation Checklist

### Step 1: Install R

- [ ] Visit https://cran.r-project.org/
- [ ] Click "Download R for Windows"
- [ ] Click "base"
- [ ] Download latest R version
- [ ] Run the installer
- [ ] Accept license
- [ ] Keep default installation path
- [ ] Complete installation
- [ ] **Restart your computer** (important!)

### Verify R Installation

- [ ] Open Command Prompt or PowerShell
- [ ] Type: `R --version`
- [ ] See version information (not an error)

### Step 2: Install RStudio (Optional but Recommended)

- [ ] Visit https://posit.co/download/rstudio-desktop/
- [ ] Click "Download RStudio Desktop (Free)"
- [ ] Download for Windows
- [ ] Run the installer
- [ ] Complete installation
- [ ] Launch RStudio
- [ ] Verify R is detected automatically

---

## 🚀 Running the Application

### Method 1: Batch Script (Easiest)

- [ ] Open Command Prompt
- [ ] Navigate to: `cd d:\PROJECT\Project R`
- [ ] Run: `run-app.bat`
- [ ] Wait for browser to open (30-60 seconds first time)
- [ ] See dashboard in browser
- [ ] Test: Enter "Jakarta", select "Cafe", click "Generate Map"

### Method 2: PowerShell Script

- [ ] Open PowerShell as Administrator
- [ ] Run once: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
- [ ] Type: `Y` (Yes)
- [ ] Navigate to: `cd d:\PROJECT\Project R`
- [ ] Run: `.\run-app.ps1`
- [ ] Wait for browser to open
- [ ] See dashboard in browser

### Method 3: RStudio

- [ ] Open RStudio
- [ ] File → Open File → `app.R`
- [ ] Click "Run App" button
- [ ] See dashboard in browser tab

---

## 🔍 Troubleshooting: Installation Phase

### Issue: "R is not recognized"

**Checklist:**
- [ ] R is installed in: `C:\Program Files\R\R-*.*.*\`
- [ ] Computer has been restarted since R installation
- [ ] No typos in command
- [ ] Using correct path format

**Solution:**
1. Restart computer
2. Reinstall R if necessary
3. Check installation path exists

---

### Issue: "R command not found" or "Rscript not found"

**Checklist:**
- [ ] R installation completed successfully
- [ ] Computer restarted after installation
- [ ] System PATH includes R bin folder
- [ ] Using correct command name (case-sensitive on some systems)

**Solution:**
```powershell
# Manually verify:
Test-Path "C:\Program Files\R"

# Reinstall R if path doesn't exist
```

---

### Issue: Cannot execute PowerShell script

**Checklist:**
- [ ] PowerShell opened as Administrator
- [ ] ExecutionPolicy set correctly: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
- [ ] File is `.ps1` extension
- [ ] Script path is correct
- [ ] No spaces in path (or path is quoted)

**Solution:**
```powershell
# Check current execution policy:
Get-ExecutionPolicy

# Update if needed:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## 🔍 Troubleshooting: First Run

### Issue: Application takes 60+ seconds to start

**This is NORMAL for first run!**
- [ ] R is installing 5 packages (~50 seconds normal)
- [ ] Do NOT close the window
- [ ] Do NOT interrupt the process
- [ ] Wait for browser to open
- [ ] Subsequent runs are faster (10-30 seconds)

**If taking longer than 5 minutes:**
- [ ] Check internet connection
- [ ] Your internet may be slow
- [ ] Some antivirus software may slow installation
- [ ] Temporarily disable antivirus if blocked

---

### Issue: Browser doesn't open automatically

**Checklist:**
- [ ] Wait 60+ seconds for installation to complete
- [ ] Check console output for URL
- [ ] Look for message like: "Listening on http://127.0.0.1:XXXX"

**Solution:**
```
Manually open browser and go to the URL shown in console
Typically: http://127.0.0.1:3838 or similar
```

---

### Issue: "Port already in use" or "Cannot find available port"

**Checklist:**
- [ ] Only one Shiny app running
- [ ] No other app using port 3838
- [ ] No zombie R processes
- [ ] Check if port is blocked by firewall

**Solution:**
```powershell
# Close other Shiny apps
# Kill any hung R processes:
Get-Process | Where-Object Name -eq "Rscript" | Stop-Process -Force
Get-Process | Where-Object Name -eq "R" | Stop-Process -Force

# Try running again - will auto-assign different port
```

---

## 🔍 Troubleshooting: Using the Application

### Issue: "City not found" or "No results"

**Checklist:**
- [ ] City name spelled correctly
- [ ] Internet connection working
- [ ] Valid city name used
- [ ] Try a larger city first

**Solution:**
```
Try these known good test cities:
✓ Jakarta
✓ Yogyakarta 
✓ Bali
✓ Bandung
✓ Surabaya
```

---

### Issue: Map is blank or won't load

**Checklist:**
- [ ] Internet connection is working
- [ ] OpenStreetMap service is accessible
- [ ] Browser allows WebGL/JavaScript
- [ ] Browser is up-to-date
- [ ] No browser extensions blocking maps

**Solution:**
1. Check internet connection
2. Try different category
3. Try different city
4. Restart app
5. Try different browser

---

### Issue: Application is slow/laggy

**Checklist:**
- [ ] Using smaller city first (fewer results)
- [ ] Not zoomed too far out on map
- [ ] Other apps closed
- [ ] Sufficient RAM available
- [ ] Internet connection stable

**Solution:**
```
Try these to improve performance:
1. Use smaller city
2. Before Generate, zoom in on map
3. Close other applications
4. Use modern browser (Chrome, Firefox, Edge)
5. Disable browser extensions
6. Check internet speed
```

---

### Issue: Cannot click markers or map is unresponsive

**Checklist:**
- [ ] JavaScript enabled in browser
- [ ] WebGL support enabled
- [ ] No browser zoom applied (should be 100%)
- [ ] Browser fully loaded (wait for spinner to finish)

**Solution:**
```
Reset browser zoom: Ctrl+0
Refresh page: F5 or Ctrl+R
Close and reopen browser window
Try different browser
```

---

## 🔍 Troubleshooting: Advanced

### Issue: R crashes on startup

**Checklist:**
- [ ] R version 3.6 or newer: `R --version`
- [ ] Sufficient disk space available
- [ ] Sufficient RAM available
- [ ] No corrupted files

**Solution:**
```r
# Clean up R temporary files:
tempfile()  # Check temp directory
# Delete any .Rdata or temp files

# Reinstall R cleanly:
1. Uninstall R completely
2. Delete C:\Program Files\R\ folder
3. Delete C:\Users\YourName\Documents\.Rdata
4. Restart computer
5. Reinstall R
```

---

### Issue: Package installation fails

**Checklist:**
- [ ] Internet connection stable
- [ ] Administrator privileges
- [ ] Antivirus not blocking packages
- [ ] Sufficient disk space (>1GB)

**Solution:**
```r
# Try in R console:
install.packages("shiny", type = "binary")
install.packages("leaflet", type = "binary")
install.packages("osmdata", type = "binary")
install.packages("bslib", type = "binary")
install.packages("shinycssloaders", type = "binary")
```

---

## 📞 Getting Help

### For R/RStudio Issues
- **R Official Documentation**: https://www.r-project.org/
- **RStudio Community**: https://community.rstudio.com/
- **Stack Overflow**: Tag `r` or `rstudio`

### For Application Issues
- **Shiny Guide**: https://shiny.rstudio.com/
- **Leaflet Docs**: https://rstudio.github.io/leaflet/
- **OpenStreetMap Help**: https://www.openstreetmap.org/help

### Common Web Search Terms
```
"R package install fails" + package name
"Shiny application port already in use"
"leaflet map not displaying"
"OpenStreetMap API error"
```

---

## ✨ Success Indicators

When everything is working:

✅ **R Installation Success:**
- `R --version` shows version number
- No errors or command not found

✅ **First Run Success:**
- Batch script shows R loading messages
- Browser opens automatically
- Dashboard displays in 60-120 seconds
- No error messages in console

✅ **Application Success:**
- Can type in city name field
- Can select categories
- "Generate Map" button works
- Map appears with markers
- Can click markers and see info

---

## 🎯 Quick Test

Once running, test with:

1. **City**: Jakarta
2. **Category**: Cafe
3. **Click**: Generate Map
4. **Expected**: Map loads with blue markers showing cafes
5. **Click**: On any marker
6. **Expected**: Popup shows cafe name

If all these work, your installation is successful! ✓

---

## 📋 Summary

| Task | Command/Action | Status |
|------|---|---|
| Install R | Download & run from https://cran.r-project.org/ | [ ] |
| Restart Computer | Restart after R installation | [ ] |
| Verify R | `R --version` in command prompt | [ ] |
| Run App | `.\run-app.bat` in app directory | [ ] |
| Test Search | Jakarta + Cafe → Generate Map | [ ] |
| Success | See map with markers | [ ] |

---

**Print this document for reference during installation!**

**Need help?** Check the relevant section above, or see SETUP_GUIDE.md for complete documentation.

---

**Last Updated**: February 2026  
**Status**: Production Ready
