# Course data

These are extracts from real studies, prepared for the LOT Winter School. The full project includes all five CSVs. Each daily project includes the data used in that session. Participant and item codes were reassigned for teaching. Keep the files separate and do not attempt to identify participants.

## Recruitment

`bilingual.csv` contains English reading and writing self-ratings and a LexTALE score for each of 45 respondents before final study selection. The study team provided the questionnaire and vocabulary task data for teaching. The score averages accuracy on words and nonwords, giving each type equal weight. The thresholds in the exercise are illustrative.

`age_counts.csv` summarises the same 45 respondents in three age bands. Each row contains a group total. The file has no participant key and cannot be used to recover the age distribution after screening.

## Language exposure

`exposure.csv` comes from Sandy Chen, Jens Roeser and Mark Torrance, [Chinese word recognition across characters and Pinyin](https://osf.io/zrax4/). We selected the exposure percentages and dominance classification from `participant_language_background.csv`, recoded participant IDs and retained missing values. The extract is distributed under the GNU General Public License version 3. See `GPL-3.txt` in the projects containing this CSV.

## Picture matching

`indonesian.csv` and `tagalog.csv` contain matching trials from Experiments 3 and 1, respectively, of [Garcia et al. (2025)](https://doi.org/10.1080/23273798.2025.2558640). We use the [reanalysis data](https://osf.io/dx4zt/) by Jens Roeser, Shazia Ali and Rowena Garcia, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). We selected trials by experiment and prime language from `sentence_picture_match_data.csv`, recoded participant and item IDs, and retained picture direction, correctness and response time in milliseconds. Incorrect trials remain in the files for students to filter.
