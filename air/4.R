library(dplyr)

load("air.RData")

# One county, largest sources first
air <- air |>
  filter(county == "OR - Multnomah") |>
  arrange(desc(emissions))

save(air, file = "4.RData")
