# Thursday homework | Bring two plots and a caption for each to Friday.
library(tidyverse)
trials <- read_csv("data/indonesian.csv")
matches <- filter(trials, correct)

# Rowena asked whom online studies reach. Which of those people contribute
# to the response times we plot? Count participants before and after filtering.

# Plot 1. Compare mean RT by direction. Show the units.
# Hint: summarise(matches, mean_rt = mean(rt_ms), .by = direction)

# Plot 2. Reveal the individual participants behind those two means.
# Calculate mean RT by participant and direction. Use geom_point() and
# connect the two points for each participant with geom_line().
# Hint: aes(x = direction, y = mean_rt, group = participant)

# Inspect the longest trial. Keep it in the main plots. What might you
# want to know about the testing circumstances before deciding to exclude it?
# What does the second plot show that the first conceals?
# This exercise uses simulated practice data.
