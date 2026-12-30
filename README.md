# Gaana Music Streaming Skip and Subscription Analysis

## Overview

This is a learning portfolio project by Arijit Majumder, MBA Data Analytics graduate and fresher Data Analyst.
Industry: Music streaming. Primary tool: Python plus SQL plus Excel. Dashboard font: Georgia style book serif.

Business question: Which genres keep listeners from skipping and convert them to paid plans?

## Data honesty note

The dataset is clearly labelled realistic synthetic data generated for learning.
It is not internal company data and it does not claim any real company performance.
Every insight below was computed from the included cleaned CSV with 3,480 records.

## Dashboard

![Dashboard](dashboard.png)

The dashboard uses a company inspired colour theme, KPI cards, a category bar chart,
a monthly trend, an outcome rate chart and a scatter view. It is not a plain white template.

## Key insights

| Metric | Value | Business meaning |
|---|---|---|
| Records analysed | 3,480 | Enough rows to compare categories and months with stable averages |
| Total streams per user month | 17.55 lakh streams | Overall scale of the analysed activity |
| Average streams per user month | 504.4 streams | Typical value before skew is considered |
| Median streams per user month | 472.6 streams | Midpoint record, useful beside the mean |
| Average skip rate percent | 35.2 | Operating level of the secondary driver |
| Subscribed Or Renewed rate | 27.1% | Share of records reaching the tracked outcome |
| Top category | Podcasts | Largest contributor at 21.2% of total value |
| Top segment | Free Listener | Largest segment at 34.0% of total value |
| Peak month | November 2025 | Highest monthly total at 1.60 lakh streams |
| Correlation, value with secondary metric | 0.39 | Direction and strength of association, not causation |
| Average rating | 3.96 out of 5 | Experience quality signal in the synthetic records |

## Category summary

| Music Genre | Records | Total value | Outcome rate |
|---|---|---|---|
| Podcasts | 535 | 3.71 lakh streams | 35.7% |
| International | 553 | 3.49 lakh streams | 25.5% |
| Regional | 510 | 2.81 lakh streams | 27.1% |
| Bollywood | 799 | 2.74 lakh streams | 25.2% |
| Devotional | 535 | 2.52 lakh streams | 26.5% |
| Punjabi Pop | 548 | 2.27 lakh streams | 23.5% |

## Segment summary

| Listener Segment | Records | Total value | Outcome rate |
|---|---|---|---|
| Free Listener | 1,178 | 5.96 lakh streams | 26.5% |
| Paid Subscriber | 1,188 | 5.88 lakh streams | 27.4% |
| Trial User | 1,114 | 5.71 lakh streams | 27.3% |

## Process, step by step

1. Framed the business question before touching the data, so every chart answers a decision.
2. Generated clearly labelled synthetic records with a fixed random seed for reproducibility.
3. Checked missing values, duplicates, date range and numeric ranges after generation.
4. Standardised category and segment labels so grouping does not split the same label twice.
5. Created the cleaned CSV with one row per record and typed columns for streams_per_user_month, skip_rate_percent and subscribed_or_renewed.
6. Aggregated by music_genre to compare volume, total value, average value and outcome rate together.
7. Aggregated by listener_segment to see whether segment mix explains category differences.
8. Built a monthly trend to separate steady movement from one month spikes.
9. Compared mean with median to spot skew from large records.
10. Measured correlation between streams_per_user_month and skip_rate_percent and treated it as association, not proof of cause.
11. Ranked categories and segments so recommendations start where impact is largest.
12. Designed the dashboard with KPI cards first, then category, trend, outcome and scatter views.
13. Used Georgia style book serif on the dashboard so this project has its own visual identity.
14. Wrote findings only from numbers computed in the included data file.
15. Added limitations and a short interview explanation so the work can be defended honestly.

## Findings and recommendations

### Finding 1: Podcasts leads on total value

It contributes 3.71 lakh streams, which is 21.2% of the total across 3,480 records.

Recommendation: Protect the drivers behind this category first, because small percentage gains here move the overall number most.

### Finding 2: Podcasts has the strongest outcome rate

Its subscribed or renewed rate is 35.7%, against 23.5% for Punjabi Pop.

Recommendation: Study what differs in process, mix and timing before copying the playbook to weaker categories.

### Finding 3: Free Listener is the largest segment

It accounts for 34.0% of total value.

Recommendation: Segment level targets should reflect this weight instead of treating every segment as equal.

### Finding 4: Peak month was November 2025

Monthly value reached 1.60 lakh streams in that month.

Recommendation: Check whether seasonality, campaigns or supply explain the peak before forecasting it forward.

### Finding 5: Average value sits above the median

Mean is 504.4 streams and median is 472.6 streams, so larger records pull the average up.

Recommendation: Report median beside mean in reviews so a few large records do not hide the typical experience.

### Finding 6: Secondary metric moves with value, correlation 0.39

Average skip rate percent is 35.2 across the dataset.

Recommendation: Treat this as association only. Test changes on a small cohort before claiming cause and effect.

### Finding 7: Overall outcome rate is 27.1%

Average rating is 3.96 out of 5 in the synthetic records.

Recommendation: Set the next improvement target from the best category rate, then track weekly with the same definition.

## Files

| File | Purpose |
|---|---|
| README.md | Project file described in the run section |
| dashboard.png | Project file described in the run section |
| data/gaana_streaming_mixed_cleaned.csv | Project file described in the run section |
| linkedin_draft.md | Project file described in the run section |
| gaana_streaming_mixed_tracker.xlsx | Project file described in the run section |
| sql_queries.sql | Project file described in the run section |
| analysis.db | Project file described in the run section |
| results/ | Project file described in the run section |
| analysis.py | Project file described in the run section |

## How to run or recreate

1. Open the cleaned CSV in the data folder and confirm the column names.
2. Recreate the KPI cards from the key insights table definitions.
3. Build the category bar chart, monthly trend, outcome rate chart and scatter view in that order.
4. Apply the colour theme and the Georgia style book serif font family used on dashboard.png.
5. For SQL files, load the CSV into a table named records and run queries in order.
6. For Excel files, start on the Summary sheet, then inspect Data and Formulas Used.
7. For the Docker project, run docker compose up from the project folder, then open localhost port 8501.
8. Containers were not claimed as run during creation. The compose file is provided for local verification.

## Skills demonstrated

1. Business question framing for music streaming analytics.
2. Data cleaning and typed CSV preparation.
3. Aggregation by category, segment and month.
4. KPI definition with mean, median, share and outcome rate.
5. Correlation reading with honest causation limits.
6. Dashboard storytelling with colour, hierarchy and a distinct font.
7. Tool specific work in Python plus SQL plus Excel.
8. Recommendation writing tied to computed evidence.

## What I learned

1. Averages need medians beside them when large records skew the mean.
2. Category rank changes when volume, value and outcome rate are read together.
3. Monthly peaks need a seasonality check before they become forecasts.
4. A dashboard reads faster when KPI cards answer scale before charts explain mix.
5. Honest synthetic data labelling keeps a learning portfolio credible in interviews.

## Limitations

1. Synthetic data cannot prove real customer or company behaviour.
2. No cost, margin or competitor data is included, so profit conclusions are out of scope.
3. Correlation in this file does not establish cause and effect.
4. Category effects were built into generation, so real data may rank categories differently.
5. The next version should use a public dataset with a cited source and refresh the findings.

## Sixty second interview explanation

I built this music streaming project to answer one question: Which genres keep listeners from skipping and convert them to paid plans?
I prepared 3,480 clearly labelled synthetic records, cleaned them into one typed table,
then compared category, segment and monthly views. The headline result is that
Podcasts contributes 21.2% of total value, while
Podcasts reaches a 35.7% outcome rate.
I used Python plus SQL plus Excel for the analysis layer and designed the dashboard in Georgia style book serif
so the story is readable in under a minute. My recommendation is to protect the
leading category, learn from the best outcome rate, and test changes on a small
cohort before scaling, because correlation here is not proof of causation.

## Author

Arijit Majumder, fresher Data Analyst. Strongest tools: Power BI, Advanced Excel and SQL.
