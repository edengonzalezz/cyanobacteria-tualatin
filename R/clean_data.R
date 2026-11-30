library(tidyverse)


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

# Create column for blooms 
# Setting phycocyanin values over the 0.90 quantile as a bloom
bloom_cutoff <- quantile(cyanobacteria$phyco, 0.90)
cyanobacteria$bloom <- as.integer(cyanobacteria$phyco > bloom_cutoff)



# Write csv
write_csv(cyanobacteria, "cyanobacteria-tualatin/output/output.csv")