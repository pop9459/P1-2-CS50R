library(dplyr)

load("air.RData")

# Largest sources of pollutants first
air <- air |>
  arrange(desc(emissions))

save(air, file = "2.RData")
