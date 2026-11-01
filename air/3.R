library(dplyr)

load("air.RData")

# All pollutant sources in one county
air <- air |>
  filter(county == "OR - Multnomah")

save(air, file = "3.RData")
