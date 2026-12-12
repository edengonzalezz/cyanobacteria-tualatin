# Cyanobacteria in the Tualatin River Basin
## Statistics for Environmental Data Science

[GitHub Pages](https://edengonzalezz.github.io/cyanobacteria-tualatin/reports/blog-post.html)


![Kayaking in the Tualatin River. Source: [National Recreation Trail & National Water Trail](https://www.nationalrecreationtrails.com/trails/tualatin-river-water-trail)](https://mountain-trail.transforms.svdcdn.com/dev/images/4001__tualatin_river_water_trail_01.jpg?w=785&h=420&auto=compress%2Cformat&fit=crop&dm=1673476739&s=08af7225216396875dec37ab58c3edad) 




# Context and background

Blooms like it hot has come to shape how scientists and the public perceive cyanobacteria in the warming world. As water temperatures rise, cyanobacteria are expected to increase in frequency and intensities (Paerl and Huisman). In the Tualatin River Basin, however, temperature is not impacted solely by predictable seasonal patterns. Among environmental variables, temperature's affect on algal community composition remains most notable (Han et al., Striebel et al.). Warmer water generally increases algal growth, but whether it specifically favors cyanobacteria over other algae is contested. The influence of temperature on cyanobacteria in the Tualatin River increases in complexity when we consider its unique river flow. Formally sewage lagoons, the Fernhill Wetlands are a natural water treatment system that purifies and cools wastewater that is then discharged into the Tualatin River (Tree for All Partners). An estimate of 7 million gallons of water flow through the wetlands and into the Tualatin River each day (Clean Water Services, Fernhill). Fluxes of such magnitude potentially containing remnants of a cyanobacteria bloom can introduce large amounts of cyanobacteria as has the ability to reshape the downstream river conditions. 


# Purpose 

The purpose of this analysis is to study the relationship between temperature and cyanobacteria abundance and/or dominance in the Tualatin River. To investigate this, I estimate the effect of water temperature on cyanobacteria at sites in the Tualatin River, accounting for distance from the wetlands. First, I estimate the effect temperature has on cyanobacteria abundance, using phycocyanin as a proxy. Then, I use the ratio of phycocyanin to chlorophyll-a, the pigment present in all algal taxa, to measure relative cyanobacterial dominance. 

Understanding the role of temperature in a system where temperature is no longer solely an artifact of seasonal variation can reveal how restoration projects impact cyanobacteria and overall community composition. Rising temperatures and changing hydrology continue to separate water temperatures from predictable seasonal cycles. Decoupling the effects of temperature from restoration project can identify strategies to effectively suppress recurrent bloom events under ever-changing climate conditions. 




## Repository organization

This repository is structured as follows: 
```
cyanobacteria-tualatin
├── README.md
├── _quarto.yml  
├── data/ 
   └── Site_Information.csv   
   └──Water_Quality_Data.csv   
├── docs/    
├── images/      
├── output/    
   └── output.csv
├── R/     
    └── clean_data.R
    └── coef_tables.R
└── reports/
    └── blog-post.qmd
```

The `data` folder contains the two files from the USGS dataset that were crucial for testing if there is a relationship between temperature and cyanobacteria in the Tualatin River. 

The `images` folder contains the two images used in the `blog-post.qmd`. 

The `output` folder contains the cleaned data for this analysis called `output.csv`.  It combines information from both the site and water quality datasets. 

The `R` folder contains the two files to produce a blog post with condensed strictly calculation code chunks. `clean_data.R` is the script that transforms the original data into a usable format for this analysis. `coff_tables.R` is the script that creates the coefficient tables for the model output. 

The `reports` folder contains the quarto document that holds the analysis. 

## Data

The data, *[Plankton taxonomy and water quality in the Tualatin River Basin to the west of Portland, Oregon, during the summers of 2019-21](https://doi.org/10.5066/P9HJ8JH5)*, were collected by the USGS to monitor water quality in the Tualatin River Basin. The data were collected with the purpose to understand how water discharged from the upstream Fernhill Wetlands (natural water treatment wetland) affect algal species and water quality in the Tualatin River. 


## Acknowledgements

[Max Czapanskiy](https://bren.ucsb.edu/people/max-czapanskiy) and Sloane Stephenson. 

## References 

Fernhill. “Treatment System.” Fernhill, https://fernhillnts.org/watertreatment. Accessed 9 Dec. 2026.

Clean Water Services. "Forest Grove Water Resource Recovery Facility." Clean Water Services. https://cleanwaterservices.org/our-water/treatment-process/forest-grove/. Accessed 9 Dec. 2026.

Fernhill. “Treatment System.” Fernhill, https://fernhillnts.org/watertreatment. Accessed 9 Dec. 2026.

Han, Pyo Il, et al. “Seasonal Dynamics of Algal Communities and Key Environmental Drivers in the Subpolar Front Zone off Eastern Korea.” Biology, vol. 14, no. 7, June 2025, p. 738. PubMed Central, https://doi.org/10.3390/biology14070738.

Paerl, Hans W., and Jef Huisman. "Blooms Like It Hot." *Science*, vol. 320, no. 5872, Apr. 2008, pp. 57–58, https://doi.org/10.1126/science.1155398.

Poor, E.K., and Carpenter, K., 2024, Plankton taxonomy and water quality in the Tualatin River Basin to the west of Portland, Oregon, during the summers of 2018-21: U.S. Geological Survey data release, https://doi.org/10.5066/P9HJ8JH5.

Striebel, Maren, et al. “Phytoplankton Responses to Temperature Increases Are Constrained by Abiotic Conditions and Community Composition.” Oecologia, vol. 182, no. 3, Nov. 2016, pp. 815–27. Springer Link, https://doi.org/10.1007/s00442-016-3693-3.

Tree for All Partners. “Fernhill Case Study.” Tree for All, https://www.jointreeforall.org/fernhill. Accessed 9 Dec. 2026.

“Tualatin River Water Trail.” National Recreation Trail & National Water Trail, https://www.nationalrecreationtrails.com/trails/tualatin-river-water-trail. Accessed 12 Dec. 2026.

