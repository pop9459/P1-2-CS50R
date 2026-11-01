library(dplyr)
library(stringr)

load("zelda.RData")

# First release(s) of titles with more than one producer.
# Names are separated by commas, so count commas and add one.
zelda <- zelda |>
  group_by(title) |>
  filter(year == min(year)) |>
  ungroup() |>
  filter(str_count(producers, ",") + 1 > 1) |>
  arrange(year, title, system)

save(zelda, file = "5.RData")
