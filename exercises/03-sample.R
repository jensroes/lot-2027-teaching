# Wednesday | Who would our screen include?
# Replace each ... before running the line.
library(tidyverse)

people <- read_csv("data/bilingual.csv")
glimpse(people)
ratings <- select(people, participant, reading_rating, writing_rating)
head(ratings, 3)
count(people, reading_rating)

# Inspect the filtered table before counting its ratings.
rated_high <- filter(people, reading_rating >= 9)
count(rated_high, reading_rating)

# Rowena showed how a questionnaire can end a session early.
# Flag both decisions first so we can see everyone who would be excluded.
# Try a self-rating of at least 9 and a LexTALE score above .70.
# These are illustrative rules. Neither defines bilingualism.
sample_rules <- mutate(people,
                       high_rating = reading_rating >= 9,
                       high_score = ...)

# How many meet each rule? How many meet both? Who meets only one?
count(sample_rules, high_rating, high_score)
included <- filter(sample_rules, high_rating & high_score)
nrow(included)

# Compare writing self-ratings inside and outside the screen.
# sum() counts how many comparisons are TRUE.
sample_rules <- mutate(sample_rules, eligible = high_rating & high_score)
writing_table <- summarise(sample_rules,
                           people = n(),
                           writing_9_plus = sum(writing_rating >= 9),
                           .by = eligible)
writing_table

# Your turn. Each row now represents an age band in the original pool.
ages <- read_csv("data/age_counts.csv")
ages
# Complete the denominator. Which column tells you how many people there are?
age_table <- mutate(ages, pct = round(100 * respondents / ..., 1))
age_table

# Compare both tables with a partner. Could we calculate the age profile
# of the people who meet both rules? Which information would we need?
