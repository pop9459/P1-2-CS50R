# Prompt the user for a country
country <- readline("Country: ")

years <- 2020:2024

for (year in years) {
  # Each year's data lives in its own CSV file
  data <- read.csv(paste0(year, ".csv"), stringsAsFactors = FALSE)

  if (country %in% data$country) {
    row <- data[data$country == country, ]
    # Happiness score is the sum of every factor column (all but the country)
    score <- sum(row[1, -1])
    cat(paste0(year, ": ", format(round(score, 2), nsmall = 2), "\n"))
  } else {
    cat(paste0(year, ": unavailable\n"))
  }
}
