library(dplyr)

load("air.RData")

# Total emissions of each pollutant from each broad source category
air <- air |>
  group_by(source = level_1, pollutant) |>
  summarize(emissions = sum(emissions), .groups = "drop") |>
  arrange(source, pollutant)

save(air, file = "7.RData")
