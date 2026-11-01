calculate_growth_rate <- function(years, visitors) {
  # Average yearly increase: change in visitors divided by change in years
  n <- length(years)
  (visitors[n] - visitors[1]) / (years[n] - years[1])
}

predict_visitors <- function(years, visitors, year) {
  # Project from the latest data point using the average yearly growth
  n <- length(years)
  growth_rate <- calculate_growth_rate(years, visitors)
  visitors[n] + growth_rate * (year - years[n])
}

visitors <- read.csv("visitors.csv")
year <- as.integer(readline("Year: "))
predicted_visitors <- predict_visitors(visitors$year, visitors$visitors, year)
cat(paste0(predicted_visitors, " million visitors\n"))
