# Required Packages for Geospatial Dashboard

## Package List

The following R packages are required and will be automatically installed when you first run the application:

| Package | Version | Purpose |
|---------|---------|---------|
| `shiny` | Latest | Web application framework |
| `leaflet` | Latest | Interactive maps |
| `osmdata` | Latest | OpenStreetMap data access |
| `bslib` | Latest | Bootstrap styling and theming |
| `shinycssloaders` | Latest | Loading spinners and animations |

## Optional Dependencies

These packages are automatically installed by the main packages:

- `sf` - Spatial features (part of osmdata)
- `dplyr` - Data manipulation (part of shiny ecosystem)
- `htmlwidgets` - Widget framework (part of leaflet)

## Installation Details

### Automatic Installation
The `app.R` script includes automatic package installation:
```r
packages <- c("shiny", "leaflet", "osmdata", "bslib", "shinycssloaders")

for (pkg in packages) {
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}
```

**First run**: Packages will be installed automatically (30-60 seconds)

**Subsequent runs**: Packages are already installed and load quickly

### Manual Installation

If you prefer to pre-install packages before running the app:

```r
# In R console or RStudio:
install.packages("shiny")
install.packages("leaflet")
install.packages("osmdata")
install.packages("bslib")
install.packages("shinycssloaders")
```

Alternatively, install all at once:
```r
install.packages(c("shiny", "leaflet", "osmdata", "bslib", "shinycssloaders"))
```

## Minimum System Requirements

- **R Version**: 3.6.0 or higher
- **RAM**: 2GB minimum (4GB+ recommended)
- **Disk**: ~500MB for R + packages
- **Internet**: Required for OpenStreetMap API access
- **OS**: Windows 7+, macOS 10.13+, or Linux (Ubuntu/Debian)

## Package Sizes (Approximate)

| Package | Size |
|---------|------|
| shiny | 4-5 MB |
| leaflet | 2-3 MB |
| osmdata | 1-2 MB |
| bslib | 2-3 MB |
| shinycssloaders | 0.5 MB |
| **Total** | **~12-15 MB** |

## Dependency Tree

```
shiny
├── htmlwidgets
├── jsonlite
├── mime
└── httpuv

leaflet
├── htmlwidgets
├── magrittr
└── raster

osmdata
├── httr
├── sf
│   ├── gdal
│   └── proj
└── jsonlite

bslib
├── htmltools
├── sass
└── cachem

shinycssloaders
└── shiny
```

## Version Compatibility

**Tested with:**
- R 3.6.0+
- R 4.0.x
- R 4.1.x
- R 4.2.x
- R 4.3.x (latest)

## Troubleshooting Package Issues

### Issue: Package installation fails

**Solution:**
```r
# Update R packages
update.packages()

# Then try installation again
install.packages("package_name")
```

### Issue: "Package not found" after installation

**Solution:**
```r
# Restart R and try again
.rs.restartR()  # In RStudio

# Or restart your R console
```

### Issue: Specific package version conflict

**Solution:**
```r
# Install specific version
remotes::install_version("package_name", version = "1.2.3")
```

### Issue: GDAL/PROJ errors (common with sf/osmdata)

**Solution (Windows):**
```r
# Install from binary (usually works better on Windows)
install.packages("sf", type = "binary")
install.packages("osmdata", type = "binary")
```

## Offline Installation

If you need to install packages offline:

1. **Download packages on a machine with internet**:
   ```r
   download.packages("shiny", "C:/packages")
   download.packages("leaflet", "C:/packages")
   # ... etc
   ```

2. **Transfer to offline machine** and install:
   ```r
   install.packages("C:/packages/shiny_*.tar.gz", repos = NULL)
   ```

## Platform-Specific Notes

### Windows
- All packages available as pre-compiled binaries
- Installation via `install.packages()` usually works smoothly
- Visual C++ may be required for some compilation

### macOS
- Most packages have pre-built binaries
- May need Xcode Command Line Tools for compilation
- Install with: `xcode-select --install`

### Linux (Ubuntu/Debian)
Install system dependencies:
```bash
sudo apt-get install r-base
sudo apt-get install libudunits2-dev
sudo apt-get install libgdal-dev
sudo apt-get install libproj-dev
```

## License Information

All packages used are open-source:
- **shiny**: GPL-3
- **leaflet**: GPL-2
- **osmdata**: GPL-2
- **bslib**: MIT/Apache 2.0
- **shinycssloaders**: GPL-3

See individual package documentation for full details.

## Getting Package Updates

To keep packages up-to-date:

```r
# Check which packages have updates
old.packages()

# Update specific package
update.packages("package_name")

# Update all packages
update.packages()
```

## Performance Notes

- First load of packages (first app run): 30-60 seconds
- Subsequent loads: <5 seconds
- Package sizes are small, minimal disk impact
- No background processes after installation

---

**Last Updated**: February 2026  
**Compatible with**: R 3.6.0+
