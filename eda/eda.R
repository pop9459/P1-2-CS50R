library(readr)
library(dplyr)
library(ggplot2)

# Combine every circuit's pit-stop CSV (same data as the Pit Stop problem,
# problem set 1, copied into data/ so this folder is self-contained) into one
# data set, tagging each row with its race.
pitstop_dir <- "data"
race_files <- list.files(pitstop_dir, pattern = "\\.csv$", full.names = TRUE)

all_stops <- bind_rows(lapply(race_files, function(path) {
  race <- tools::file_path_sans_ext(basename(path))
  read_csv(path, show_col_types = FALSE) %>% mutate(race = race)
}))

# I was curious whether some teams are consistently quicker in the pits than
# others across a season, rather than just within one race.
team_summary <- all_stops %>%
  group_by(team) %>%
  summarise(
    stops = n(),
    median_time = median(time),
    .groups = "drop"
  ) %>%
  arrange(median_time)

print(team_summary)

plot <- ggplot(all_stops, aes(x = reorder(team, time, FUN = median), y = time)) +
  geom_boxplot(fill = "steelblue", outlier.alpha = 0.4) +
  coord_cartesian(ylim = c(0, 15)) +
  labs(
    title = "Pit stop time by team, seven 2024 races",
    subtitle = "Boxes ordered by median stop time; outliers above 15s not shown",
    x = "Team",
    y = "Pit stop time (s)"
  ) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("visualization.png", plot = plot, width = 9, height = 5.5)
