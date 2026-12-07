#' Number of Collatz-sequence steps from n down to 1
#'
#' Repeatedly applies n -> n / 2 when n is even and n -> 3n + 1 when n is odd,
#' and counts how many steps it takes to reach 1.
#'
#' @param n A positive whole number.
#' @return The number of steps to reach 1 (0 if n is already 1).
collatz_steps <- function(n) {
  if (!is.numeric(n) || length(n) != 1 || is.na(n)) {
    stop("n must be a single positive integer")
  }
  if (n != round(n) || n < 1) {
    stop("n must be a single positive integer")
  }

  n <- as.integer(n)
  steps <- 0L
  while (n != 1L) {
    if (n %% 2L == 0L) {
      n <- n %/% 2L
    } else {
      n <- 3L * n + 1L
    }
    steps <- steps + 1L
  }
  steps
}
