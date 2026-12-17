# Wednesday | How do two eligibility rules change the sample?
# Replace each ... before running the line.
library(tidyverse)

people <- read_csv("data/bilingual.csv")
glimpse(people)
count(people, reading_rating)

# Inspect the filtered table before counting its ratings.
rated_high <- filter(people, reading_rating >= 9)
count(rated_high, reading_rating)

# Return to Rowena's vignette. What does each measure tell us about reading?
# Try a self-rating of at least 9 and a LexTALE score above .70.
# These are illustrative rules. Neither defines bilingualism.
sample_rules <- mutate(people,
                       high_rating = reading_rating >= 9,
                       high_score = ...)

# How many meet each rule? How many meet both? Who meets only one?
count(sample_rules, high_rating, high_score)
included <- filter(sample_rules, high_rating & high_score)
summarise(included, n_people = n(), mean_score = mean(lextale))

# Change one threshold. Which participants would you lose or gain?
# Which rule, if either, is defensible for the question in your vignette?
