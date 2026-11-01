library(dplyr)

load("zelda.RData")

# First release(s) of each title, oldest first
zelda <- zelda |>
  group_by(title) |>
  filter(year == min(year)) |>
  ungroup() |>
  arrange(year, title, system)

save(zelda, file = "3.RData")
