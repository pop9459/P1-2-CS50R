random_character <- function() {
  # Return one random lowercase letter
  sample(letters, 1)
}

print_sequence <- function(length) {
  # Print `length` random letters, one at a time, with a short pause between
  for (i in seq_len(length)) {
    cat(random_character())
    Sys.sleep(0.25)
  }
  cat("\n")
}

print_sequence(20)
