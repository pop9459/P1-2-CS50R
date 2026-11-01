library(dplyr)

load("air.RData")

# The single largest source in each county, largest first
air <- air |>
  group_by(county) |>
  slice_max(emissions, n = 1, with_ties = FALSE) |>
  ungroup() |>
  arrange(desc(emissions))

save(air, file = "5.RData")
