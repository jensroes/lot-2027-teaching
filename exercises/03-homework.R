# Wednesday homework | Bring your table and one question to Thursday.
library(tidyverse)
people <- read_csv("data/exposure.csv")

# 1. Count participants by exposure_dominance. Include missing classifications.
#    Use the full sample as the denominator when reporting percentages.
#    Use the same method as for age bands. The count column is now called n.

# 2. A balanced profile here means English and Chinese-family exposure
#    differ by at most 10 percentage points. Create a stricter indicator
#    using 5 points. Keep missing values missing.
#    Hint: abs(english_pct - chinese_family_pct) gives the gap.

# 3. Cross-tabulate the original classification and your new indicator.
#    How many people move out of the balanced group?

# 4. How much exposure to Chinese varieties do English-dominant readers report?
#    Calculate the smallest and largest percentages in that group.
english_group <- filter(people, exposure_dominance == "English-dominant")
#    Try min() and max() on chinese_family_pct inside summarise().

# Pinyin and English both use Latin letters. Which question would help us
# investigate whether reading English affects Pinyin word recognition?
