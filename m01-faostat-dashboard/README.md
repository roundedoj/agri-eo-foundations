# How Nigeria increased its staple harvests, 2004–2024

## Question
Did Nigeria's staple harvests grow because more land was harvested, or because each hectare produced more?

## Data
[FAOSTAT, Crops and livestock products](https://www.fao.org/faostat/en/#data/QCL) (FAO), accessed 28 November 2026. Nigeria, five staples (cassava, yam, maize, rice, sorghum), 2000–2024, with data-quality flags.

## Method
Cleaned in Python, stored in PostgreSQL, analysed in Power BI. Yield is production divided by harvested area. Changes compare 2004 with 2024.

## Key findings
- Harvested area increased by more than yield for cassava, yam, rice and maize. Cassava's area rose 204% while its yield fell 47%.
- 15.7 million more hectares were harvested across the five crops in 2024 than in 2004.
- Rice production rose 174%. Sorghum was the only crop that declined (-24%).

## Limitations
Harvested area can count one field more than once, so it is not physical farmland. 12 of the 15 production figures for 2022–2024 are not official values, and sharp one-year changes may reflect changes in measurement.

![Dashboard](outputs/faostat_nga_dashboard.png)