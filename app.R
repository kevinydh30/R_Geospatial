# ============================================================================
# GEOSPATIAL DASHBOARD - R Shiny Application
# Interactive map visualization of OpenStreetMap (OSM) Point of Interest data
# ============================================================================

# Package Installation and Loading
# ============================================================================

# Install required packages if not already installed
packages <- c("shiny", "leaflet", "osmdata", "sf", "bslib", "shinycssloaders")

for (pkg in packages) {
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}

# ============================================================================
# UI SECTION
# ============================================================================

ui <- page_navbar(
  title = "🗺️ Geospatial Dashboard",
  theme = bs_theme(
    version = 5,
    preset = "bootstrap",
    primary = "#FF6B6B",
    secondary = "#4ECDC4",
    success = "#45B7D1",
    info = "#95E1D3",
    warning = "#FFA502",
    danger = "#FF6B6B",
    light = "#F8F9FA",
    dark = "#2C3E50"
  ),
  tags$head(
    tags$style(HTML("
      * {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      }
      
      body {
        background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        min-height: 100vh;
      }
      
      .sidebar {
        background: white !important;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
      }
      
      .input-group .form-control, 
      .form-control {
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        padding: 10px 12px;
        transition: all 0.3s ease;
        font-size: 14px;
      }
      
      .form-control:focus {
        border-color: #FF6B6B;
        box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
      }
      
      .form-select {
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        padding: 10px 12px;
        transition: all 0.3s ease;
        font-size: 14px;
      }
      
      .form-select:focus {
        border-color: #FF6B6B;
        box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
      }
      
      .btn {
        border-radius: 8px;
        font-weight: 600;
        letter-spacing: 0.5px;
        transition: all 0.3s ease;
        border: none;
      }
      
      .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
      }
      
      .btn:active {
        transform: translateY(0);
      }
      
      .btn-danger {
        background: linear-gradient(135deg, #FF6B6B 0%, #FF8787 100%);
      }
      
      .btn-danger:hover {
        background: linear-gradient(135deg, #FF5252 0%, #FF6B6B 100%);
        color: white;
      }
      
      .nav-tabs {
        border-bottom: 3px solid #e0e0e0;
      }
      
      .nav-tabs .nav-link {
        color: #666;
        border: none;
        border-bottom: 3px solid transparent;
        font-weight: 600;
        transition: all 0.3s ease;
      }
      
      .nav-tabs .nav-link:hover {
        color: #FF6B6B;
        border-bottom-color: #FF6B6B;
      }
      
      .nav-tabs .nav-link.active {
        color: white;
        background: linear-gradient(135deg, #FF6B6B 0%, #4ECDC4 100%);
        border: none;
        border-radius: 8px 8px 0 0;
      }
      
      .card {
        border: none;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        transition: all 0.3s ease;
      }
      
      .card:hover {
        transform: translateY(-4px);
        box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
      }
      
      .leaflet-container {
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
      }
      
      table {
        font-size: 14px;
      }
      
      table thead {
        background: linear-gradient(135deg, #FF6B6B 0%, #4ECDC4 100%);
        color: white;
      }
      
      table th {
        border: none;
        font-weight: 600;
        padding: 15px;
      }
      
      table td {
        padding: 12px 15px;
        border-color: #e0e0e0;
      }
      
      table tbody tr:hover {
        background: #f5f5f5;
        transition: all 0.2s ease;
      }
      
      .shiny-notification {
        position: fixed;
        top: 20px;
        right: 20px;
        border-radius: 12px;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
        border: none;
        padding: 16px 20px;
        font-weight: 600;
      }
      
      .shiny-notification.notification-warning {
        background: #FFF3CD;
        color: #856404;
      }
      
      .shiny-notification.notification-error {
        background: #f8d7da;
        color: #721c24;
      }
      
      .shiny-notification.notification-message {
        background: #d1ecf1;
        color: #0c5460;
      }
      
      .spinner-border {
        border-width: 4px;
        width: 50px;
        height: 50px;
      }
    "))
  ),
  nav_panel(
    title = "🧭 Dashboard",
    layout_sidebar(
      sidebar = sidebar(
        # Header
        div(
          style = "background: linear-gradient(135deg, #FF6B6B 0%, #FF8787 50%, #4ECDC4 100%); color: white; padding: 25px; border-radius: 15px; margin-bottom: 25px; text-align: center; box-shadow: 0 8px 20px rgba(255, 107, 107, 0.3);",
          h2("🔍 POI Finder", style = "margin: 0; font-weight: 900; font-size: 28px; letter-spacing: 1px;"),
          p("Discover Points of Interest", style = "margin: 8px 0 0 0; opacity: 0.95; font-size: 14px; font-weight: 500;")
        ),
        
        # City Name Input
        div(
          style = "margin-bottom: 20px;",
          tags$label(HTML("<b style='font-size: 15px; color: #2C3E50;'>📍 City Name</b>"), style = "margin-bottom: 10px; display: block;"),
          textInput(
            inputId = "city_name",
            label = NULL,
            placeholder = "Jakarta, Bandung, Yogyakarta...",
            value = "Jakarta"
          )
        ),
        
        # Category Selection
        div(
          style = "margin-bottom: 20px;",
          tags$label(HTML("<b style='font-size: 15px; color: #2C3E50;'>🏷️ Place Category</b>"), style = "margin-bottom: 10px; display: block;"),
          selectInput(
            inputId = "place_category",
            label = NULL,
            choices = c(
              "☕ Cafe" = "amenity=cafe",
              "🍽️ Restaurant" = "amenity=restaurant",
              "🏥 Hospital" = "amenity=hospital",
              "🏨 Hotel" = "tourism=hotel",
              "⛽ Gas Station" = "amenity=fuel",
              "💊 Pharmacy" = "amenity=pharmacy",
              "🏛️ Museum" = "tourism=museum",
              "🎓 School" = "amenity=school",
              "🌳 Park" = "leisure=park",
              "📚 Library" = "amenity=library"
            ),
            selected = "amenity=cafe"
          )
        ),
        
        # Generate Button
        div(
          style = "margin-bottom: 25px;",
          actionButton(
            inputId = "generate_btn",
            label = "🔄 Generate Map",
            class = "btn btn-danger w-100",
            style = "font-weight: bold; font-size: 16px; padding: 14px; letter-spacing: 0.5px;"
          )
        ),
        
        hr(style = "margin: 25px 0; border-color: #e0e0e0;"),
        
        # Statistics Section
        div(
          style = "background: linear-gradient(to bottom, #F0F9FF 0%, #F0FFF4 100%); padding: 20px; border-radius: 15px; border: 2px solid #4ECDC4; box-shadow: 0 4px 12px rgba(78, 205, 196, 0.1);",
          
          div(
            style = "text-align: center; margin-bottom: 18px;",
            h5(HTML("<b style='font-size: 16px; color: #2C3E50;'>📊 Statistics</b>"), style = "margin: 0;")
          ),
          
          # Places Found Card
          div(
            style = "background: white; padding: 16px; border-radius: 12px; margin-bottom: 12px; border-left: 5px solid #FF6B6B; box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);",
            div(
              style = "display: flex; justify-content: space-between; align-items: center;",
              span(HTML("<b style='color: #555;'>Places Found:</b>"), style = "font-size: 15px;"),
              span(
                textOutput("places_count", inline = TRUE),
                style = "font-size: 28px; font-weight: 900; color: #FF6B6B;"
              )
            )
          ),
          
          # Last Updated Card
          div(
            style = "background: white; padding: 16px; border-radius: 12px; border-left: 5px solid #4ECDC4; box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);",
            div(
              style = "display: flex; justify-content: space-between; align-items: center;",
              span(HTML("<b style='color: #555;'>Updated:</b>"), style = "font-size: 15px;"),
              span(
                textOutput("last_updated", inline = TRUE),
                style = "font-size: 12px; color: #4ECDC4; font-weight: bold;"
              )
            )
          )
        ),
        
        hr(style = "margin: 25px 0; border-color: #e0e0e0;"),
        
        # Info Box
        div(
          style = "background: linear-gradient(135deg, #FFF8E6 0%, #FFFAED 100%); padding: 16px; border-radius: 12px; border-left: 5px solid #FFA502; box-shadow: 0 4px 12px rgba(255, 165, 2, 0.1);",
          p(
            HTML("💡 <b style='color: #B8860B;'>Pro Tip:</b><br/><span style='font-size: 13px; color: #666;'>Start with <b>Jakarta + Hospital</b> for best results!</span>"),
            style = "margin: 0; font-size: 14px;"
          )
        )
      ),
      
      # Main Content Area
      navset_card_tab(
        nav_panel(
          title = "🗺️ Map View",
          div(
            style = "height: 700px; border-radius: 15px; overflow: hidden; box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);",
            withSpinner(
              leafletOutput(outputId = "map_output"),
              type = 4,
              color = "#FF6B6B",
              size = 1.5
            )
          )
        ),
        nav_panel(
          title = "📋 Data Table",
          div(
            style = "padding: 25px; height: 700px; overflow-y: auto;",
            div(
              style = "background: white; border-radius: 15px; padding: 20px; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);",
              h4(HTML("📍 <b>Location Details</b>"), style = "color: #2C3E50; margin-bottom: 20px; margin-top: 0;"),
              tableOutput("data_table")
            )
          )
        ),
        nav_panel(
          title = "ℹ️ About & Help",
          div(
            style = "padding: 30px; max-width: 900px;",
            
            # Header
            div(
              style = "background: linear-gradient(135deg, #FF6B6B 0%, #FF8787 50%, #4ECDC4 100%); color: white; padding: 35px; border-radius: 18px; margin-bottom: 35px; text-align: center; box-shadow: 0 8px 24px rgba(255, 107, 107, 0.3);",
              h2("🗺️ Geospatial POI Dashboard", style = "margin: 0; font-weight: 900; letter-spacing: 1px;"),
              p("Explore Points of Interest with Real-time OpenStreetMap Data", style = "margin: 12px 0 0 0; font-size: 16px; opacity: 0.95;")
            ),
            
            # How to Use
            div(
              style = "background: linear-gradient(135deg, #E3F8FF 0%, #F0FFFF 100%); padding: 25px; border-radius: 15px; margin-bottom: 25px; border-left: 5px solid #4ECDC4; box-shadow: 0 4px 15px rgba(78, 205, 196, 0.1);",
              h4(HTML("📖 <b style='color: #2C3E50;'>How to Use:</b>"), style = "margin-top: 0; margin-bottom: 15px;"),
              tags$ol(
                style = "font-size: 15px; line-height: 1.9; margin-bottom: 0;",
                tags$li("Enter a city name (e.g., Jakarta, Bandung, Yogyakarta)"),
                tags$li("Select a place category from the dropdown"),
                tags$li("Click the '🔄 Generate Map' button"),
                tags$li("Zoom and pan the map to explore"),
                tags$li("Click on markers to see location details"),
                tags$li("Check 'Data Table' tab for complete list")
              )
            ),
            
            # Features
            div(
              style = "background: linear-gradient(135deg, #F0FFE3 0%, #FFFFF0 100%); padding: 25px; border-radius: 15px; margin-bottom: 25px; border-left: 5px solid #45B7D1; box-shadow: 0 4px 15px rgba(69, 183, 209, 0.1);",
              h4(HTML("✨ <b style='color: #2C3E50;'>Features:</b>"), style = "margin-top: 0; margin-bottom: 15px;"),
              tags$ul(
                style = "font-size: 15px; line-height: 1.9; margin-bottom: 0;",
                tags$li("🌐 Real-time data from OpenStreetMap"),
                tags$li("🎨 Interactive map with beautiful styling"),
                tags$li("📍 Smart marker clustering"),
                tags$li("🔍 Support for 10+ place categories"),
                tags$li("📊 Live statistics & updates"),
                tags$li("⚡ Fast & responsive performance"),
                tags$li("📱 Works on all devices")
              )
            ),
            
            # Supported Cities
            div(
              style = "background: linear-gradient(135deg, #FFF8E6 0%, #FFFAED 100%); padding: 25px; border-radius: 15px; margin-bottom: 25px; border-left: 5px solid #FFA502; box-shadow: 0 4px 15px rgba(255, 165, 2, 0.1);",
              h4(HTML("🏙️ <b style='color: #2C3E50;'>Featured Cities:</b>"), style = "margin-top: 0; margin-bottom: 15px;"),
              p(
                HTML("<b>Indonesia:</b> Jakarta • Bandung • Yogyakarta • Surabaya • Medan • Semarang • Makassar • Palembang • Denpasar • Tangerang<br/><br/><b>International:</b> Works with any city worldwide!"),
                style = "font-size: 14px; line-height: 1.8; margin-bottom: 0; color: #666;"
              )
            ),
            
            # Data Source
            div(
              style = "background: linear-gradient(135deg, #F5F5F5 0%, #FAFAFA 100%); padding: 25px; border-radius: 15px; text-align: center; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);",
              p(
                HTML("<h5 style='margin: 0 0 12px 0; color: #2C3E50;'>📍 Data Source</h5><a href='https://www.openstreetmap.org' target='_blank' style='color: #FF6B6B; text-decoration: none; font-weight: bold;'>OpenStreetMap</a> - A free, open-source collaborative mapping project<br/><span style='font-size: 13px; color: #999;'>© OpenStreetMap contributors</span>"),
                style = "margin: 0; font-size: 14px;"
              )
            )
          )
        )
      )
    )
  )
)


# ============================================================================
# SERVER SECTION
# ============================================================================

server <- function(input, output, session) {
  
  # Reactive value to store map data
  map_data <- reactiveVal(NULL)
  
  # Reactive value to store timestamp
  last_update_time <- reactiveVal(Sys.time())
  
  # Handle Generate Button Click
  observeEvent(input$generate_btn, {
    
    # Clear previous data
    map_data(NULL)
    
    # Get user inputs
    city <- input$city_name
    category <- input$place_category
    
    # Validate inputs
    if (is.null(city) || city == "") {
      showNotification(
        "Please enter a city name",
        type = "error",
        duration = 5
      )
      return()
    }
    
    # Show loading message
    showNotification(
      "Fetching data from OpenStreetMap...",
      type = "message",
      duration = NULL,
      id = "loading_msg"
    )
    
    # Fetch data with retry logic
    tryCatch({
      
      # Set timeout
      options(timeout = 120)
      
      # Try to get bounding box
      cat("Getting bounding box for:", city, "\n")
      bbox <- getbb(city, format_out = "sf_polygon")
      
      # Parse category into key and value
      cat_parts <- strsplit(category, "=")[[1]]
      cat_key <- trimws(cat_parts[1])
      cat_value <- trimws(cat_parts[2])
      
      cat("Category key:", cat_key, "value:", cat_value, "\n")
      
      # Build OSM query with proper key-value
      cat("Building OSM query...\n")
      query <- opq(bbox = bbox) %>%
        add_osm_feature(key = cat_key, value = cat_value)
      
      # Fetch data
      cat("Fetching OSM data...\n")
      osm_data <- osmdata_sf(query)
      
      cat("OSM data retrieved. Checking for results...\n")
      
      # Try to get points, lines, or polygons
      features_found <- FALSE
      points <- NULL
      
      # Check points first
      if (!is.null(osm_data$osm_points) && nrow(osm_data$osm_points) > 0) {
        points <- osm_data$osm_points
        features_found <- TRUE
        cat("Found", nrow(points), "point features\n")
      }
      
      # If no points, try polygons (convert to centroids)
      if (!features_found && !is.null(osm_data$osm_polygons) && nrow(osm_data$osm_polygons) > 0) {
        polygons <- osm_data$osm_polygons
        # Get centroids
        centroids <- sf::st_centroid(polygons)
        points <- centroids
        features_found <- TRUE
        cat("Found", nrow(points), "polygon features (using centroids)\n")
      }
      
      # If still no features, try lines
      if (!features_found && !is.null(osm_data$osm_lines) && nrow(osm_data$osm_lines) > 0) {
        lines <- osm_data$osm_lines
        # Get centroids
        centroids <- sf::st_centroid(lines)
        points <- centroids
        features_found <- TRUE
        cat("Found", nrow(points), "line features (using centroids)\n")
      }
      
      # Extract points layer
      if (features_found && !is.null(points) && nrow(points) > 0) {
        
        # Create name from multiple sources
        name_col <- if ("name" %in% colnames(points)) points$name else NA
        operator_col <- if ("operator" %in% colnames(points)) points$operator else NA
        brand_col <- if ("brand" %in% colnames(points)) points$brand else NA
        amenity_col <- if ("amenity" %in% colnames(points)) points$amenity else NA
        tourism_col <- if ("tourism" %in% colnames(points)) points$tourism else NA
        shop_col <- if ("shop" %in% colnames(points)) points$shop else NA
        
        # Combine names with fallback
        names_combined <- ifelse(is.na(name_col) | name_col == "", 
                                  ifelse(is.na(operator_col) | operator_col == "",
                                         ifelse(is.na(brand_col) | brand_col == "",
                                                ifelse(is.na(amenity_col) | amenity_col == "",
                                                       ifelse(is.na(tourism_col) | tourism_col == "",
                                                              tourism_col,
                                                              tourism_col),
                                                       amenity_col),
                                                brand_col),
                                         operator_col),
                                  name_col)
        
        # Extract coordinates from geometry
        coords <- sf::st_coordinates(points)
        points$lon <- coords[, "X"]
        points$lat <- coords[, "Y"]
        
        # Keep only name, lat, lon
        points_clean <- data.frame(
          name = names_combined,
          lat = points$lat,
          lon = points$lon,
          stringsAsFactors = FALSE
        )
        
        # Remove rows with NA coordinates
        points_clean <- points_clean[!is.na(points_clean$lat) & !is.na(points_clean$lon), ]
        
        # Remove rows with empty or NA names
        points_clean <- points_clean[!is.na(points_clean$name) & points_clean$name != "", ]
        
        cat("Clean points with valid names:", nrow(points_clean), "\n")
        
        if (nrow(points_clean) > 0) {
          # Limit to 1000 results
          if (nrow(points_clean) > 1000) {
            points_clean <- points_clean[1:1000, ]
            showNotification(
              "Showing first 1000 results (many more available)",
              type = "warning",
              duration = 3
            )
          }
          
          # Store data
          map_data(points_clean)
          last_update_time(Sys.time())
          
          # Remove loading message and show success
          removeNotification(id = "loading_msg")
          showNotification(
            paste("Successfully found", nrow(points_clean), "locations!"),
            type = "success",
            duration = 3
          )
        } else {
          removeNotification(id = "loading_msg")
          showNotification(
            "No valid locations found with coordinates.",
            type = "warning",
            duration = 5
          )
        }
        
      } else {
        removeNotification(id = "loading_msg")
        cat("No locations found\n")
        showNotification(
          "No locations found for this category. Try Jakarta + Cafe or Hospital.",
          type = "warning",
          duration = 5
        )
      }
      
    }, error = function(e) {
      removeNotification(id = "loading_msg")
      
      error_msg <- as.character(e)
      cat("Error:", error_msg, "\n")
      
      # Handle specific error types
      if (grepl("Cannot find|not found", error_msg, ignore.case = TRUE)) {
        showNotification(
          paste("City not found:", city, 
                "\nTry: Jakarta, Bandung, Yogyakarta, Surabaya"),
          type = "error",
          duration = 8
        )
      } else if (grepl("timeout|timed out", error_msg, ignore.case = TRUE)) {
        showNotification(
          "Request timeout. OpenStreetMap is slow. Please try again or use a smaller city.",
          type = "error",
          duration = 8
        )
      } else if (grepl("connect|network|internet", error_msg, ignore.case = TRUE)) {
        showNotification(
          "Network error. Please check your internet connection.",
          type = "error",
          duration = 8
        )
      } else {
        showNotification(
          paste("Error fetching data:", substr(error_msg, 1, 100)),
          type = "error",
          duration = 8
        )
      }
    })
  })
  
  # Render Leaflet Map
  output$map_output <- renderLeaflet({
    
    data <- map_data()
    
    if (is.null(data)) {
      # Display default map with instructions
      leaflet() %>%
        addProviderTiles("CartoDB.Positron") %>%
        setView(lng = 106.8456, lat = -6.2088, zoom = 12) %>%
        addControl(
          html = tags$div(
            style = "background: linear-gradient(135deg, rgba(255, 107, 107, 0.95) 0%, rgba(78, 205, 196, 0.95) 100%); color: white; padding: 20px; border-radius: 10px; font-family: 'Arial', sans-serif; max-width: 300px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);",
            h4("👋 Welcome!", style = "margin: 0 0 10px 0; font-weight: bold;"),
            p("Enter a city name (e.g., Jakarta) and select a category (e.g., Cafe), then click '🔄 Generate Map' to explore!", style = "margin: 0; font-size: 14px; line-height: 1.5;")
          ),
          position = "topleft"
        ) %>%
        addControl(
          html = tags$div(
            style = "background: white; padding: 10px 15px; border-radius: 8px; font-size: 12px; color: #666; box-shadow: 0 2px 4px rgba(0,0,0,0.1);",
            p(HTML("🗺️ <b>CartoDB.Positron</b> | Powered by OpenStreetMap"), style = "margin: 0;")
          ),
          position = "bottomleft"
        )
    } else {
      # Create map with fetched data
      map <- leaflet(data = data) %>%
        addProviderTiles("CartoDB.Positron") %>%
        setView(
          lng = mean(data$lon, na.rm = TRUE),
          lat = mean(data$lat, na.rm = TRUE),
          zoom = 13
        ) %>%
        addCircleMarkers(
          lng = ~lon,
          lat = ~lat,
          radius = 8,
          fillColor = "#FF6B6B",
          fillOpacity = 0.75,
          stroke = TRUE,
          weight = 2,
          color = "white",
          popup = ~paste(
            "<div style='font-family: Arial; width: 200px;'>",
            "<b style='color: #FF6B6B; font-size: 16px;'>", name, "</b><br/>",
            "<i style='color: #999; font-size: 12px;'>Coordinates</i><br/>",
            "Latitude: ", round(lat, 5), "<br/>",
            "Longitude: ", round(lon, 5),
            "</div>",
            sep = ""
          ),
          label = ~name,
          clusterOptions = markerClusterOptions(
            iconCreateFunction = JS(
              "function(cluster) {",
              "var count = cluster.getChildCount();",
              "var c = ' marker-cluster-';",
              "if (count < 10) c += 'small';",
              "else if (count < 30) c += 'medium';",
              "else c += 'large';",
              "return new L.DivIcon({",
              "html: '<div style=\"background: linear-gradient(135deg, #FF6B6B 0%, #FF8787 100%); color: white; border-radius: 50%; width: 40px; height: 40px; display: flex; align-items: center; justify-content: center; font-weight: bold; box-shadow: 0 2px 4px rgba(0,0,0,0.2);\"><span>' + count + '</span></div>',",
              "className: c,",
              "iconSize: new L.Point(40, 40)",
              "});",
              "}",
              sep = ""
            )
          )
        ) %>%
        addControl(
          html = tags$div(
            style = "background: white; padding: 10px 15px; border-radius: 8px; font-size: 12px; color: #666; box-shadow: 0 2px 4px rgba(0,0,0,0.1);",
            p(HTML("<b>📍 " , nrow(data), " locations found</b>"), style = "margin: 0;")
          ),
          position = "bottomleft"
        )
      
      map
    }
  })
  
  # Display Places Count
  output$places_count <- renderText({
    data <- map_data()
    if (is.null(data)) {
      "0"
    } else {
      nrow(data)
    }
  })
  
  # Display Last Updated Time
  output$last_updated <- renderText({
    data <- map_data()
    if (is.null(data)) {
      "Never"
    } else {
      format(last_update_time(), "%Y-%m-%d %H:%M:%S")
    }
  })
  
  # Display Data Table
  output$data_table <- renderTable({
    data <- map_data()
    if (is.null(data)) {
      data.frame(
        `#` = 1,
        `📍 Place Name` = "No data available",
        `🧭 Latitude` = "—",
        `🧭 Longitude` = "—"
      )
    } else {
      # Select relevant columns
      table_data <- data.frame(
        `#` = seq_len(nrow(data)),
        `📍 Place Name` = data$name,
        `🧭 Latitude` = round(data$lat, 5),
        `🧭 Longitude` = round(data$lon, 5),
        check.names = FALSE
      )
      
      # Sort by name
      table_data <- table_data[order(table_data[, 2]), ]
      rownames(table_data) <- NULL
      
      table_data
    }
  }, striped = TRUE, hover = TRUE, bordered = TRUE, width = "100%")
}

# ============================================================================
# RUN APPLICATION
# ============================================================================

shinyApp(ui = ui, server = server)
