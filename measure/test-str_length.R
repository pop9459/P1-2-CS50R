library(stringr)
library(testthat)

test_that("counts plain ASCII strings correctly", {
  expect_equal(str_length("abc"), 3)
  expect_equal(str_length("Hello, world!"), 13)
  expect_equal(str_length(""), 0)
})

test_that("counts whitespace and punctuation as characters", {
  expect_equal(str_length("a b c"), 5)
  expect_equal(str_length("   "), 3)
  expect_equal(str_length("!?.,"), 4)
})

test_that("treats a multi-byte emoji as a single character", {
  # stringr counts characters, not bytes, so a single emoji is length 1
  # even though it takes several bytes in UTF-8.
  expect_equal(str_length("\U0001F600"), 1)
  expect_equal(str_length("abc\U0001F600"), 4)
})

test_that("handles special values the way the documentation says it should", {
  expect_equal(str_length(NA), NA_integer_)
  expect_equal(str_length(NaN), 3)
  expect_equal(str_length(Inf), 3)
  expect_equal(str_length(-Inf), 4)
})

test_that("is vectorised over its input", {
  expect_equal(str_length(c("a", "bb", "ccc")), c(1, 2, 3))
  expect_equal(str_length(c("a", NA, "ccc")), c(1, NA, 3))
  expect_equal(length(str_length(character(0))), 0)
})

test_that("applies to every element when given a data frame column", {
  df <- data.frame(word = c("cat", "elephant", ""), stringsAsFactors = FALSE)
  expect_equal(str_length(df$word), c(3, 8, 0))
})
