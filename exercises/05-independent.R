# Optional after Friday | Repeat the analysis for Tagalog primes.
# Aim for a runnable script, one figure and a short interpretation.
library(tidyverse)
library(lme4)
trials <- read_csv("data/tagalog.csv")

# 1. Select correct responses and create log_rt using the natural log of
#    RT in milliseconds. Set LR as the reference level for direction.
#    Count trials, participants and items separately.

# 2. Plot participant means against the overall mean, or show paired
#    participant means for LR and RL. What varies across people?

# 3. Fit a model predicting log_rt from direction. Include separate
#    random intercepts for participant and item. Inspect fixef() and VarCorr().

# 4. Explain the intercept, the direction estimate and one random-effect SD.
#    State the scale of each. Which differences does the model allow?

# 5. Return to Rowena's question about generalisation. Give one restriction
#    on the population your result describes. Explain why comparing these
#    two experiments directly cannot isolate the effect of language.

# Self-check after fitting: 629 correct trials, 59 people, 24 items.
# This exercise uses simulated practice data.
