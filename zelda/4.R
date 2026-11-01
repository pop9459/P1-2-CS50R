library(dplyr)
library(stringr)

load("zelda.RData")

# First release(s) of titles that Shigeru Miyamoto produced
zelda <- zelda |>
  group_by(title) |>
  filter(year == min(year)) |>
  ungroup() |>
  filter(str_detect(producers, fixed("Shigeru Miyamoto"))) |>
  arrange(year, title, system)

save(zelda, file = "4.RData")
