library(dplyr)

load("zelda.RData")

# Number of releases per year, most to least
zelda <- zelda |>
  group_by(year) |>
  summarize(releases = n()) |>
  arrange(desc(releases))

save(zelda, file = "2.RData")
