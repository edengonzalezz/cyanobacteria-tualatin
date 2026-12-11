library(tidyverse)
library(sf)


# Load seperate data sets 

water_quality <- read_csv("data/Water_Quality_Data.csv") 
site_info <- read_csv("data/Site_Information.csv") 


# Clean 

cyanobacteria <- water_quality |> 
       mutate(Date = ymd(as.character(Date))) |> 
       arrange(Date) |> 
       filter(Parameter %in% c("Water Temperature", "Phycocyanin", "Chlorophyll a")) |> 
       group_by(Site_Number, Date, Parameter) |> 
       summarise(value = mean(Result), .groups = "drop") |> 
       pivot_wider(names_from = Parameter, values_from = value) |> 
       rename(temp = `Water Temperature`, phyco = `Phycocyanin`, chl = `Chlorophyll a`) |> 
       filter(!is.na(temp), !is.na(phyco), !is.na(chl), phyco > 0, chl > 0) |> 
       mutate(ratio =  phyco / chl,
              year = as.character(year(Date)),
              month = as.character(month(Date)))


# New columns

# Create column for site_type: either wetland or river 
wetland <- site_info$Site_Number[1:24]
# not necessary to make a river vector, as the rest of the columns (site_info$Site_Number[25:32]) are river 
cyanobacteria$site_type <- ifelse(cyanobacteria$Site_Number %in% wetland, "wetland", "river")

sites_sf <- st_as_sf(site_info, coords = c("Longitude", "Latitude"), crs = "EPSG:4326")

river_sites_sf <- sites_sf |> 
  filter(!str_detect(Site_Name, "WETLAND"))

river_sites_sf <- river_sites_sf[order(st_coordinates(river_sites_sf)[, 1]), ]
river_sites_sf <- rbind(sites_sf[sites_sf$Site_Number == "USGS_453021123051800", ], river_sites_sf)

difference <- st_distance(river_sites_sf[-nrow(river_sites_sf), ], river_sites_sf[-1, ], by_element = TRUE)
river_sites_sf$distance <- c(0, cumsum(as.numeric(difference))) / 1000



cyanobacteria <- cyanobacteria |> 
  left_join(st_drop_geometry(river_sites_sf)[, c("Site_Number", "distance")], by = "Site_Number") |> 
  mutate(distance = if_else(site_type == "wetland", 0, distance))




# Write csv
write_csv(cyanobacteria, "output/output.csv")

