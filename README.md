# Geospatial Dashboard - R Shiny Application

A professional, interactive web application for exploring Point of Interest (POI) data from OpenStreetMap (OSM) in real-time.

## Features

✨ **Real-Time Data Fetching**: Automatically retrieve location data from OpenStreetMap based on user input

🗺️ **Interactive Map Visualization**: 
- Zoomable and scrollable map using Leaflet
- CartoDB.Positron basemap for clean visualization
- Clickable markers displaying place names
- Marker clustering for better performance

📊 **Modern User Interface**:
- Clean, responsive design using bslib
- Sidebar controls for easy navigation
- Tabbed interface (Map, Data Table, About)
- Real-time statistics

🔍 **Category Selection**: 10+ place categories including:
- Cafe
- Hospital
- Hotel
- Gas Station
- Restaurant
- Pharmacy
- Museum
- School
- Park
- Library

⚠️ **Error Handling**: 
- Validates city names
- Handles network errors gracefully
- Provides user feedback via notifications
- Displays meaningful error messages

## Quick Start

### Prerequisites
- R (version 3.6 or higher)
- RStudio (recommended)

### Installation

1. **Download the app.R file** to your desired directory

2. **Open in RStudio**:
   - Launch RStudio
   - Click `File → Open File`
   - Select the `app.R` file

3. **Run the Application**:
   - Click the `Run App` button in RStudio, or
   - In the R console, run: `shiny::runApp('path/to/app.R')`

4. **Required Packages** are automatically installed on first run:
   - `shiny` - Web application framework
   - `leaflet` - Interactive maps
   - `osmdata` - OpenStreetMap data access
   - `bslib` - Modern Bootstrap styling
   - `shinycssloaders` - Loading spinners

## How to Use

1. **Enter City Name**: Type a city name (e.g., "Jakarta", "Yogyakarta", "Bali")
2. **Select Category**: Choose a place type from the dropdown menu
3. **Generate Map**: Click the "Generate Map" button
4. **Explore**: 
   - Use the map tab to interact with the map
   - Switch to the Data Table tab to view all locations in a table format
   - Read the About tab for more information

## Application Sections

### Map Tab
- Interactive Leaflet map centered on the searched city
- Click on markers to see place names
- Use mouse scroll to zoom in/out
- Drag to pan around the map

### Data Table Tab
- View all retrieved locations in a sortable table
- Displays: Name, Latitude, and Longitude for each place
- Automatically sorted alphabetically

### About Tab
- Application information and usage guide
- Data source attribution to OpenStreetMap
- Feature overview

### Sidebar Statistics
- **Places Found**: Real-time count of retrieved locations
- **Last Updated**: Timestamp of the most recent data fetch

## Examples

### Example 1: Find Cafes in Jakarta
- City Name: `Jakarta`
- Category: `Cafe`
- Click `Generate Map`

### Example 2: Find Hospitals in Yogyakarta
- City Name: `Yogyakarta`
- Category: `Hospital`
- Click `Generate Map`

### Example 3: Find Hotels in Bali
- City Name: `Bali`
- Category: `Hotel`
- Click `Generate Map`

## Troubleshooting

### "City not found" Error
- Check the spelling of the city name
- Try using the full official name
- Some small cities may not be recognized; try a nearby larger city

### "No locations found" Warning
- The category might not have any entries in OpenStreetMap for that city
- Try selecting a different category
- Some categories have less data coverage in certain regions

### Network Error
- Check your internet connection
- OpenStreetMap servers might be temporarily unavailable
- Try again after a few moments

### Application Runs Slowly
- Zooming in before clicking "Generate Map" can help
- Some categories in large cities may return many results

## Code Structure

The application is organized into three main sections:

1. **Package Installation** - Automatically installs required packages
2. **UI Section** - Defines the user interface layout and controls
3. **Server Section** - Contains all reactive logic and data processing
4. **App Run** - Launches the Shiny application

## Data Source

All location data is sourced from **OpenStreetMap (OSM)**, a free and open-source collaborative mapping project maintained by the OpenStreetMap Foundation. No API key is required.

## Performance Notes

- First query may take 10-30 seconds as R packages are being loaded
- Subsequent queries are typically faster
- Large cities with popular categories may return hundreds of results
- The map automatically uses marker clustering for better performance

## Browser Compatibility

Works best with:
- Google Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## License

This application is provided as-is for educational and personal use with OpenStreetMap data.

## Support

For issues or questions about OpenStreetMap data:
- Visit: https://www.openstreetmap.org/
- Documentation: https://wiki.openstreetmap.org/

For R Shiny documentation:
- Visit: https://shiny.rstudio.com/

---

**Created**: February 2026
**Version**: 1.0
**Status**: Production Ready
