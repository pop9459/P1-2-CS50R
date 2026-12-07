library(testthat)

source("believe.R")

# collatz_steps(n): number of steps for the Collatz sequence starting at the
# positive integer n to reach 1 (applying n -> n/2 when n is even and
# n -> 3n + 1 when n is odd).

test_that("a starting value of 1 takes zero steps", {
  expect_equal(collatz_steps(1), 0)
})

test_that("matches a sequence worked out by hand", {
  # 6 -> 3 -> 10 -> 5 -> 16 -> 8 -> 4 -> 2 -> 1 is 8 steps.
  expect_equal(collatz_steps(6), 8)
  # 2 -> 1 is 1 step.
  expect_equal(collatz_steps(2), 1)
})

test_that("matches a well-known longer sequence", {
  # 27 is the classic example quoted everywhere as taking 111 steps.
  expect_equal(collatz_steps(27), 111)
})

test_that("rejects non-positive input", {
  expect_error(collatz_steps(0))
  expect_error(collatz_steps(-5))
})

test_that("rejects non-integer input", {
  expect_error(collatz_steps(3.5))
})

test_that("rejects non-numeric input", {
  expect_error(collatz_steps("6"))
})
