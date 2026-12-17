# Friday | Complete each ... with Jens. Start in the LOT RStudio project.
library(tidyverse)
library(lme4)

trials <- read_csv("data/indonesian.csv")
d <- trials |>
  filter(correct) |>
  mutate(direction = factor(direction, levels = c("LR", "RL")),
         log_rt = log(rt_ms))

# 1. Return to Thursday's plots. Why are 988 observations not 988 people?
summarise(d, trials = n(), people = n_distinct(participant), items = n_distinct(item))
by_person <- summarise(d, average = mean(log_rt), .by = participant)
ggplot(by_person, aes(x = average)) +
  geom_histogram(bins = 15) +
  geom_vline(xintercept = mean(d$log_rt), colour = "red") +
  labs(x = "Participant mean log RT", y = "Participants")

# 2. One overall mean, then two directions. Which is the reference?
# Use these as descriptions. Trial rows share participants and items.
overall <- lm(log_rt ~ 1, data = d)
pooled <- lm(log_rt ~ ..., data = d)
coef(overall)
coef(pooled)

# 3. Add a baseline for each participant. Fill in the grouping variable.
people <- lmer(log_rt ~ direction + (1 | ...), data = d)
fixef(people)
VarCorr(people)

# 4. The same picture item appears for many people. Add its grouping term.
count(d, item, name = "trials")
crossed <- lmer(log_rt ~ direction + (1 | participant) + ..., data = d)
fixef(crossed)
VarCorr(crossed)

# 5. Which estimate compares RL with LR? Convert the log difference to
# a predicted percentage difference in geometric mean RT.
100 * (exp(fixef(crossed)[["directionRL"]]) - 1)

# Which SD describes participant variation in baseline log RT?
# Does this model allow the direction effect to differ between participants?
# Revisit Rowena's recruitment question. Whose behaviour can we describe?
# What would we need to know before extending this claim to other speakers?
# This exercise uses simulated practice data.
