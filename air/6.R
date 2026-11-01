library(dplyr)

load("air.RData")

# Total emissions per pollutant across the state
air <- air |>
  group_by(pollutant) |>
  summarize(emissions = sum(emissions)) |>
  arrange(desc(emissions))

save(air, file = "6.RData")
