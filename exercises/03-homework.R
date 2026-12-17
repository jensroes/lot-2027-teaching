# Wednesday homework | Bring a table and two sentences to Thursday.
library(tidyverse)
people <- read_csv("data/exposure.csv")

# 1. Count participants by exposure_dominance. Include missing classifications.
#    Use the full sample as the denominator when reporting percentages.

# 2. A balanced profile here means English and Chinese-family exposure
#    differ by at most 10 percentage points. Create a stricter indicator
#    using 5 points. Keep missing values missing.
#    Hint: abs(english_pct - chinese_family_pct) gives the gap.

# 3. Cross-tabulate the original classification and your new indicator.
#    How many people move out of the balanced group?

# 4. Return to Rowena's recruitment question. Would "English-dominant"
#    justify describing someone as monolingual? Use evidence from the file.
# This exercise uses simulated practice data.
