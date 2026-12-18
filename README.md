# Diversifying psycholinguistics

[Course website](https://jensroes.github.io/lot-2027-teaching/) · [Instructors](index.html#instructors) · [Joint publications](index.html#together) · [Rowena's publications](index.html#rowena) · [Jens's publications](index.html#jens)

[All three days](https://jensroes.github.io/lot-2027-teaching/downloads/lot-2027-all.zip) · [Wednesday](https://jensroes.github.io/lot-2027-teaching/downloads/lot-2027-wednesday.zip) · [Thursday](https://jensroes.github.io/lot-2027-teaching/downloads/lot-2027-thursday.zip) · [Friday](https://jensroes.github.io/lot-2027-teaching/downloads/lot-2027-friday.zip)

Extract the entire ZIP. On Windows, right-click and choose **Extract All**. On a Mac, double-click the ZIP. Open `lot-2027.Rproj` inside the extracted folder, keeping the subfolders together. If you chose all three days, reopen that project each day to keep your work.

## Slides and session guides

Open the HTML decks in [`slides/`](slides/) in a browser. Use Previous and Next at the bottom of the screen or the left and right arrow keys. Each R Markdown source knits independently with the shared `presentation.css` and `slide-navigation.html` files.

The title photograph is [Amsterdam-Schnee](https://commons.wikimedia.org/wiki/File:Amsterdam-Schnee.jpg) by Matthias v.d. Elbe, 4 December 2010, [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). The slides display a cropped view of the Wikimedia Commons preview.
Tuesday’s [Non-WEIRD Web dashboard](https://jensroes.github.io/Non-WEIRD-WEB/) explores who can take part online. The R practicals run from Wednesday to Friday. See [Working in RStudio](#working-in-rstudio) for pre-course setup.

| Day | Session | Materials |
| --- | --- | --- |
| Wednesday | Working with demographic data in diverse populations: Data wrangling in R/RStudio | [Slides](slides/03-wednesday.html) · [Rmd](slides/03-wednesday.Rmd) · [Guide](guides/03-wednesday.html) · [Homework](slides/homework.html#3) |
| Thursday | Detecting bias and understanding behavioral data from understudied populations: Data visualization in R/RStudio | [Slides](slides/04-thursday.html) · [Rmd](slides/04-thursday.Rmd) · [Guide](guides/04-thursday.html) · [Homework](slides/homework.html#5) |
| Friday | Understanding behavioral data from understudied populations: Introduction to modeling data in R/RStudio | [Slides](slides/05-friday.html) · [Rmd](slides/05-friday.Rmd) · [Guide](guides/05-friday.html) · [Optional practice](slides/homework.html#7) |

Each deck ends with the assignment or optional practice. The [short homework and handover deck](slides/homework.html) is also available separately.

## Working in RStudio

Before Monday, install [R](https://cran.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/). Complete [RYouWithMe BasicBasics 1-3](https://rladiessydney.org/courses/01-basicbasics-0). In the RStudio Console run
`install.packages(c("tidyverse", "lme4"))` once. Check that both libraries load. Open `lot-2027.Rproj` in RStudio.
Run each exercise from the project root. In guided exercises replace each
`...` with code before running that line.

## What does a row represent?

The full project contains five CSVs. Each daily project includes only the data used that day. See [data sources and reuse](data/SOURCES.md).

| File in data/ | One row | Variables |
| --- | --- | --- |
| bilingual.csv | One respondent in a bilingual recruitment sample | Self-rated English reading and writing proficiency (`reading_rating`, `writing_rating`, both 0–10) and `lextale` (mean of word and nonword accuracy proportions). |
| age_counts.csv | One age band in the same recruitment pool | Number of respondents per band, with no participant identifiers. |
| exposure.csv | One participant in a Chinese-English lexical decision study | Percentage exposure to English, Chinese varieties and other languages. `exposure_dominance` describes relative exposure. Two unclassified records have missing percentages. |
| indonesian.csv | One sentence-picture matching trial with an Indonesian prime in Experiment 3 | Picture direction, correctness and response time in milliseconds. |
| tagalog.csv | One sentence-picture matching trial with a Tagalog prime in Experiment 1 | The same measures, from a separate experiment. |

Participant and item codes are local to each file. Do not join across files.
In the matching task, LR means the agent appears on the left and the patient on
the right. RL reverses their positions. `correct` records whether the judgement
was accurate. `rt_ms` includes long responses. Keep a record of any exclusions.

The matching trials come from [Garcia et al. (2025)](https://doi.org/10.1080/23273798.2025.2558640).
We explore the picture counterbalancing in the matching phase. The paper's
main priming question concerns the subsequent picture description.
