library(readr)
library(stringr)
library(dplyr)
library(ggplot2)

# Read and clean the lyrics file.
lyrics <- read_file("lyrics/robinson.txt")
lyrics <- str_to_lower(lyrics)
lyrics <- str_replace_all(lyrics, "[^a-z'\\s]", " ")
words <- str_split(lyrics, "\\s+")[[1]]
words <- words[words != ""]

# Summarize into a word/count data frame, keeping only words said more than once.
counts <- as.data.frame(table(words))
colnames(counts) <- c("word", "count")
counts <- counts[counts$count > 1, ]
counts <- counts[order(-counts$count), ]

# Visualize the frequency of each word.
plot <- ggplot(counts, aes(x = reorder(word, -count), y = count)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Word frequency - Porter Robinson, \"Look at the Sky\"",
    x = "Word",
    y = "Count"
  ) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("lyrics.png", plot = plot, width = 8, height = 5)
