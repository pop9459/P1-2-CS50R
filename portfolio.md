# CS50R - Introduction to Programming with R

- Course: Harvard CS50R, *CS50's Introduction to Programming with R* (https://cs50.harvard.edu/r)
- Code repository: https://github.com/pop9459/P1-2-CS50R
- This file is one section of the semester 3 personal portfolio. The code of each problem
  set is included below and is also in the repository.
- Module book (section 3): "Watch the assigned videos independently ... Assessment considers
  participation, effort and insight, not correctness alone." CS50R is scored at the
  mid-term and at the final.

Schedule as published on Blackboard (course TD-2526-0354, *Semester 3 - P1&P2 - Data Dynamics*):

| Module week | CS50R lecture | Problem set | Status |
|---|---|---|---|
| 1.1 | Lecture 1 - Representing Data | Pit Stop, `art.frame`, Big 5 | Done (10 Sep 2026) |
| 1.3 | Lecture 2 - Transforming Data | Librarian, Tea House, On Time | Done (11 Sep 2026) |
| 1.5 | Lecture 3 - Applying Functions | PDX Carpet, Happy, Variations | Done (31 Oct 2026) |
| 1.6 | Lecture 4 - Tidying Data | Northwest Air, Zeruda no Densetsu | Done (31 Oct 2026) |
| 2.1 | Lecture 5 - Visualizing Data | Parked Out By The Lake, Exploratory Data Analysis | Done (7 Dec 2026) |
| 2.3 | Lecture 6 - Testing Programs | Measure Twice, Can You Believe in Machines? | Done (7 Dec 2026) |
| 2.5 | Packaging Programs | Replaced by the individual project, which is an R package (module book section 1) | - |

---

## Week 1.1 - Representing Data

**Lecture:** Lecture 1 - Representing Data (vectors, data frames, reading CSV/TSV files,
factors).

### Pit Stop

#### Description
Asks for a race's CSV file name, reads the pit-stop times and prints four numbers for that
race: how many pit stops there were, the shortest and the longest stop, and the total time
spent in the pit lane. It uses `nrow()` for the count and `min()`, `max()` and `sum()` on
the `time` column.

#### Code
<!-- include: pitstop/pitstop.R -->

### art.frame

#### Description
Builds a small piece of ASCII art as a data frame. Each column (`A` to `E`) is a
character vector of five cells, so the picture is stored column by column and `print()`
shows it row by row. The exercise is about how a data frame is a list of equal-length
vectors.

#### Code
<!-- include: art.frame/art.R -->

### Big 5

#### Description
Reads the Big Five personality test results from a tab-separated file, turns the numeric
`gender` code into a labelled factor ("Unanswered", "Male", "Female", "Other"), and
computes the five trait scores (Extroversion, Neuroticism, Agreeableness,
Conscientiousness, Openness). Each score is the sum of that trait's three answers divided
by 15 (the highest possible total), rounded to two decimals. The result is written to
`analysis.csv`.

#### Code
<!-- include: big5/big5.R -->

### Notes on the week's assignments

The hard part of R was mostly the new syntax and the new data types. Data frames and vectors were not what I'm used to, and it took me a while to get my head around them. What was new and useful is that so many data science features come built in and neatly integrated, such as reading files, which suits this kind of job. The hardest part for me is imagining the data visually and how it moves and looks in the different data types. Next time I would look at more visual cheat sheets to help with that.

---

## Week 1.3 - Transforming Data

**Lecture:** Lecture 2 - Transforming Data (logical subsetting, combining conditions,
`aggregate()`, user input).

### Librarian

#### Description
Six library visitors each look for one book. For every visitor the script filters
`books.csv` with logical conditions (author, topic, year, page range, a pattern in the
title with `grepl()`), and for the teacher it also joins on `authors.csv` to keep only
authors from the town Zenthia. The six titles are written back into `answers.txt`.

#### Code
<!-- include: librarian/log.R -->

Result:

<!-- include: librarian/answers.txt -->

### Tea House

#### Description
Recommends a tea from a small data frame. It asks for a flavour (Bold or Light) and
whether the user wants caffeine, normalises and validates both answers (`stop()` on
invalid input), and prints the teas that match both conditions.

#### Code
<!-- include: teahouse/teahouse.R -->

#### Own variation: Linux distro house
The same filtering logic applied to something of my own: recommending a Linux
distribution by release model (fixed or rolling) and beginner-friendliness. It also
handles the case where nothing matches, which the tea version does not.

<!-- include: teahouse/linuxDistroHouse.R -->

### On Time

#### Description
Combines the bus and rail reliability data with `rbind()`, computes an on-time percentage
per row (`numerator / denominator * 100`), and averages it per route and peak period with
`aggregate()`. It then asks for a route and prints how often that route is on time in peak
and off-peak hours, or "Invalid route" for an unknown route.

#### Code
<!-- include: ontime/ontime.R -->

### Notes on the week's assignments

What stood out most about R is that variables and data persist between runs within a session. To me that felt more like an extra than a help, and it made R feel like a calculator or a tool more than a programming language. For a script I would rather start clean each run, as I do in Python. What I liked was the Librarian exercise, where filtering data felt like writing an if statement and not a database query. I would still choose Python for most work. It has more online documentation and support, it behaves more like a plain script, and it needs less setup. Learning R's quirks would be worth it if working with data were the main part of my job, but that isn't what interests me personally.

---

## Week 1.5 - Applying Functions

**Lecture:** Lecture 3 - Applying Functions (functions, loops, applying a function over rows).

### PDX Carpet

#### Description
Predicts how many travellers will walk over the PDX airport carpet in a given year.
`calculate_growth_rate()` takes the visitor difference between the last and the first
year and divides it by the difference in years. `predict_visitors()` starts from the
latest year's visitors and adds the growth rate once per year up to the asked year.

#### Code
<!-- include: carpet/carpet.R -->

### Happy

#### Description
Asks for a country and prints its World Happiness Report score for each year from 2020
to 2024. A `for` loop reads one CSV per year, checks the country with `%in%`, sums all
factor columns of that country's row (everything except the name), rounds to two
decimals, and prints "unavailable" for years where the country is missing.

#### Code
<!-- include: happy/happy.R -->

### Variations

#### Description
Prints a random 20-letter sequence one letter at a time. `random_character()` picks one
of the built-in `letters` with `sample()`, and `print_sequence()` loops, printing each
letter and waiting 0.25 seconds with `Sys.sleep()` so it looks like typing.

#### Code
<!-- include: variations/variations.R -->

### Notes on the week's assignments

All three pass `check50` (checked locally). Done with an AI agent, which is declared in
the AI record.

---

## Week 1.6 - Tidying Data

**Lecture:** Lecture 4 - Tidying Data (tidyverse, pipes, `pivot_wider`, `group_by`,
`summarize`).

### Northwest Air

#### Description
Seven scripts on Oregon's air-pollution inventory. `1.R` reads `air.csv` with
`read_csv`, selects and renames eight columns, and saves the `air` tibble. The other
scripts load it and answer one question each: sort by emissions (`2.R`), filter to one
county (`3.R`, Multnomah), both together (`4.R`), the largest source per county with
`slice_max` (`5.R`), total emissions per pollutant (`6.R`) and per pollutant within each
level-1 source category (`7.R`). Each saves its result as `N.RData`.

#### Code
<!-- include: air/1.R -->

<!-- include: air/2.R -->

<!-- include: air/3.R -->

<!-- include: air/4.R -->

<!-- include: air/5.R -->

<!-- include: air/6.R -->

<!-- include: air/7.R -->

### Zeruda no Densetsu

#### Description
Tidies the Legend of Zelda history file so that each row is one release. `1.R` turns the
role rows into columns with `pivot_wider`, splits "year - system" into two columns with
`separate_wider_delim`, and saves the `zelda` tibble. The following scripts count
releases per year (`2.R`), find each title's first release(s) (`3.R`), keep the first
releases Shigeru Miyamoto produced (`4.R`), and keep those of titles with more than one
producer (`5.R`).

#### Code
<!-- include: zelda/1.R -->

<!-- include: zelda/2.R -->

<!-- include: zelda/3.R -->

<!-- include: zelda/4.R -->

<!-- include: zelda/5.R -->

### Notes on the week's assignments

Both pass `check50` (checked locally). Done with an AI agent, which is declared in the
AI record.

---

## Week 2.1 - Visualizing Data

**Lecture:** Lecture 5 - Visualizing Data (ggplot2, grammar of graphics).

### Parked Out By The Lake

#### Description
Reads one lyrics file (Porter Robinson's "Look at the Sky", `robinson.txt`,
chosen for the punctuation/capitalisation quirks the problem spec calls out),
lowercases it, strips punctuation with `stringr`, and splits it into words.
Builds a word/count table, keeps words said more than once, and plots the
frequency with `ggplot2`, saved as `lyrics.png`.

#### Code
<!-- include: parked/parked.R -->

### Exploratory Data Analysis

#### Description
Reuses the seven circuits' pit-stop CSVs from problem set 1 (Pit Stop),
copied into `eda/data/` so the folder is self-contained, and combines them
into one data set tagged by race. Compares the ten teams' pit-stop times
across the season with a boxplot ordered by median stop time
(`visualization.png`); Red Bull and Ferrari come out fastest, Sauber slowest.

#### Code
<!-- include: eda/eda.R -->

### Notes on the week's assignments

> **TODO (Peter):** write the reflection note for this week.

---

## Week 2.3 - Testing Programs

**Lecture:** Lecture 6 - Testing Programs (`testthat`, unit tests, functional programming).

### Measure Twice

#### Description
Six `testthat` test groups for `stringr::str_length`: plain ASCII strings,
whitespace/punctuation, a multi-byte emoji (checks it counts as one
character, not one per byte), the special numeric values `NA`/`NaN`/`Inf`/
`-Inf`, vectorised input (including an `NA` inside a vector and an empty
vector), and a data frame column.

#### Code
<!-- include: measure/test-str_length.R -->

### Can You Believe in Machines?

#### Description
Picked a small, well-defined problem (Collatz step count: how many
`n -> n/2` / `n -> 3n+1` steps it takes a positive integer to reach 1),
wrote `test-believe.R` first (known sequences for 1, 2, 6 and the classic
27-step-111 case, plus rejecting non-positive, non-integer and non-numeric
input), then had the AI implement `believe.R` against those tests, declared
in the AI record.

#### Code
<!-- include: believe/test-believe.R -->

<!-- include: believe/believe.R -->

### Notes on the week's assignments

> **TODO (Peter):** write the reflection note for this week.
