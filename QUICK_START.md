# QUICK START GUIDE - Geospatial Dashboard

## 🚀 Get Started in 3 Steps

### Step 1: Open the Application
1. Launch **RStudio**
2. Click **File → Open File**
3. Select **app.R**

### Step 2: Run the App
- Click the **Run App** button (top-right corner of the editor)
- OR type in console: `shiny::runApp()`

### Step 3: Use the Dashboard
1. Enter a city name (e.g., "Jakarta", "Yogyakarta")
2. Select a place category (e.g., "Cafe", "Hospital")
3. Click **Generate Map**
4. Explore the interactive map!

---

## 📋 What You'll Find

| Section | Description |
|---------|-------------|
| **Map Tab** | Interactive map with location markers |
| **Data Table Tab** | View all locations in table format |
| **About Tab** | Help and feature information |

---

## 🗺️ Recommended City & Category Combinations

✅ **Jakarta + Cafe**: Great for beginners (lots of results)
✅ **Yogyakarta + Hotel**: Good quantity and visual spread
✅ **Bali + Restaurant**: Popular tourist area
✅ **Bandung + Hospital**: Medical facilities
✅ **Surabaya + Museum**: Cultural locations

---

## ⚙️ First Run

**First run may take 30-60 seconds** because:
- R packages are being installed
- OpenStreetMap is being accessed for the first time

**Subsequent runs are much faster!**

---

## 🎯 Key Features Explained

### Dashboard Controls
- **City Input**: Enter any city name worldwide
- **Category Dropdown**: Choose from 10+ place types
- **Generate Button**: Fetch and display data
- **Statistics Panel**: Live counts and timestamps

### Map Features
- **Zoom**: Use mouse scroll or map buttons
- **Pan**: Click and drag to move around
- **Markers**: Click on markers to see place names
- **Clustering**: Automatic grouping of nearby markers

### Error Messages (and Solutions)

| Error | Solution |
|-------|----------|
| "City not found" | Check spelling or try a larger city |
| "No locations found" | Try a different category |
| "Network error" | Check internet connection |

---

## 💡 Pro Tips

1. **Large cities may load more slowly** - Start with medium-sized cities
2. **Popular categories return more results** - "Cafe" and "Hotel" have the most data
3. **Use the Data Table** to see exact coordinates
4. **Zoom on the map first** for a better initial view
5. **Try "Park" category** to see green spaces clearly on the map

---

## 📱 What Each Tab Does

### 🗺️ Map
- Interactive map centered on your city
- Color-coded blue markers for locations
- Click markers to see names
- Zoom/pan for exploration

### 📊 Data Table
- List all found locations
- Shows: Name, Latitude, Longitude
- Automatically sorted by name
- Copy coordinates if needed

### ℹ️ About
- Application features explanation
- How-to guide
- Data source information
- Tips and tricks

---

## 🔗 Categories Available

- ☕ Cafe
- 🏥 Hospital
- 🏨 Hotel
- ⛽ Gas Station
- 🍽️ Restaurant
- 💊 Pharmacy
- 🎨 Museum
- 📚 School
- 🌳 Park
- 📖 Library

---

## ⚠️ Troubleshooting Quick Fix

**Having issues?**

1. Close the app (click Stop in RStudio)
2. Clear R environment: `Ctrl + Shift + F10`
3. Restart RStudio
4. Run the app again

---

## 🎓 Learning Resources

- **R Shiny Documentation**: https://shiny.rstudio.com/
- **Leaflet Guide**: https://rstudio.github.io/leaflet/
- **OpenStreetMap Data**: https://www.openstreetmap.org/
- **osmdata Package**: https://docs.ropensci.org/osmdata/

---

## 💬 Common Questions

**Q: Do I need an API key?**
A: No! OpenStreetMap is completely free and doesn't require registration.

**Q: Can I use this offline?**
A: No, you need internet to fetch data from OpenStreetMap.

**Q: Why is my first search slow?**
A: Packages are loading. Subsequent searches are faster!

**Q: Can I search multiple cities?**
A: Search one city at a time. Click "Generate Map" for a new search.

**Q: Are the coordinates accurate?**
A: Yes! OpenStreetMap data is crowdsourced and regularly updated.

---

**Happy Exploring! 🌍**
