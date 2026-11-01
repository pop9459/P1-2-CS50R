library(readr)
library(dplyr)
library(tidyr)
library(stringr)

# Each release becomes one row: roles go from rows to columns, and the
# "year - system" text is split into two columns.
zelda <- read_csv("zelda.csv", show_col_types = FALSE) |>
  pivot_wider(names_from = role, values_from = names) |>
  separate_wider_delim(release, delim = " - ", names = c("year", "system")) |>
  mutate(year = as.integer(year)) |>
  rename_with(str_to_lower) |>
  select(title, year, system, directors, producers, designers,
         programmers, writers, composers, artists)

save(zelda, file = "zelda.RData")
