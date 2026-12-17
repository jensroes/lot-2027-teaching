# Diversifying psycholinguistics

[Course website](https://jensroes.github.io/lot-2027-teaching/) · [Instructors](index.html#instructors) · [Rowena's publications](index.html#rowena) · [Jens's publications](index.html#jens) · [Joint research](index.html#together)

[Download the student project](https://github.com/jensroes/lot-2027-teaching/archive/refs/heads/main.zip). Extract the ZIP before opening `lot-2027.Rproj`. All four exercise files contain simulated observations. The examples illustrate statistical methods and should not be cited as research findings.

## Slides and session guides

Open the HTML decks in a browser. Use Previous and Next at the bottom of the screen or the left and right arrow keys. Each R Markdown source knits independently with the shared `presentation.css` and `slide-navigation.html` files.

The title photograph is [Amsterdam-Schnee](https://commons.wikimedia.org/wiki/File:Amsterdam-Schnee.jpg) by Matthias v.d. Elbe, 4 December 2010, [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). The slides display a cropped view of the Wikimedia Commons preview.
The methods practicals run from Wednesday to Friday. See [Working in RStudio](#working-in-rstudio) for pre-course setup.

| Day | Session slides | Editable source |
| --- | --- | --- |
| Wednesday | [Data wrangling](03-wednesday.html) | [03-wednesday.Rmd](03-wednesday.Rmd) |
| Thursday | [Visualisation](04-thursday.html) | [04-thursday.Rmd](04-thursday.Rmd) |
| Friday | [Mixed effects](05-friday.html) | [05-friday.Rmd](05-friday.Rmd) |

Each deck ends with the assignment or optional practice. The [short homework and handover deck](homework.html) is also available separately.

| Day | Session guide | Homework slide |
| --- | --- | --- |
| Wednesday | [Eligibility and data wrangling](guides/03-wednesday.html) | [Exposure table](homework.html#3) |
| Thursday | [Visualising individual differences](guides/04-thursday.html) | [Two plots](homework.html#5) |
| Friday | [Modelling repeated responses](guides/05-friday.html) | [Optional independent exercise](homework.html#7) |

## Working in RStudio

Before Monday, install [R](https://cran.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/). Complete [RYouWithMe BasicBasics 1-3](https://rladiessydney.org/courses/01-basicbasics-0). In the RStudio Console run
`install.packages(c("tidyverse", "lme4"))` once. Check that both libraries load. Open `lot-2027.Rproj` in RStudio.
Run each exercise from the project root. In guided exercises replace each
`...` with code before running that line.

## What does a row represent?

The four simulated CSVs in `data/` are included in the project.

| File in data/ | One row | Variables |
| --- | --- | --- |
| bilingual.csv | One respondent in a bilingual recruitment sample | Self-rated English reading proficiency (`reading_rating`, higher means more proficient) and `lextale` (mean of word and nonword accuracy proportions). |
| exposure.csv | One participant in a Chinese-English lexical decision study | Percentage exposure to English, Chinese varieties and other languages. `exposure_dominance` describes relative exposure. Two unclassified records have missing percentages. |
| indonesian.csv | One sentence-picture matching trial with an Indonesian prime in Experiment 3 | Picture direction, correctness and response time in milliseconds. |
| tagalog.csv | One sentence-picture matching trial with a Tagalog prime in Experiment 1 | The same measures, from a separate experiment. |

Participant and item codes are local to each file. Do not join across files.
In the matching task, LR means the agent appears on the left and the patient on
the right. RL reverses their positions. `correct` records whether the judgement
was accurate. `rt_ms` includes long responses. Keep a record of any exclusions.

The simulated trials use a design inspired by [Garcia et al. (2025)](https://doi.org/10.1080/23273798.2025.2558640).
We explore the picture counterbalancing in the matching phase. The paper's
main priming question concerns the subsequent picture description.
