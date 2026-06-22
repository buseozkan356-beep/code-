# Exam Data Setup

This repository contains the script and dataset used to generate personalised exam data subsets for each student.

## Repository structure

```
.
├── data/
│   └── raw/
│       └── webtraffic.csv   # Source web-traffic dataset (5 000 sessions, Jan–Jun 2023)
└── R/
    └── create_exam_data.R   # Script that creates each student's df_exam subset
```

## Dataset columns

| Column | Type | Description |
|---|---|---|
| `session_id` | character | Unique session identifier |
| `start_time` | datetime | Session start timestamp (UTC) |
| `duration_sec` | integer | Session duration in seconds |
| `location` | character | Visitor region (`Africa`, `Americas`, `Asia`, `Europe`, `Oceania`) |
| `source` | character | Traffic source (`google`, `bing`, `organic`, `mail`, `advertisement`) |
| `device` | character | Device type (`desktop`, `mobile`, `tablet`) |
| `browser` | character | Browser used |
| `pages_visited` | integer | Number of pages visited in the session |
| `bounced` | integer | 1 = session bounced (single-page visit), 0 = did not bounce |
| `converted` | integer | 1 = session resulted in a conversion, 0 = no conversion |
| `revenue` | numeric | Revenue attributed to the session (0 if no conversion) |

## How to create your exam data file

1. Open `R/create_exam_data.R`.
2. Replace `XXXX` on the `value_seed` line with the seed value printed on **your** exam copy.
3. Run the entire script.
4. Your personalised subset is stored in `df_exam`.

### Required R packages

```r
install.packages(c("tidyverse", "readxl", "here"))
```

### Common errors

| Symptom | Likely cause | Fix |
|---|---|---|
| `df_exam` is empty or unexpected | Wrong / missing seed value | Set `value_seed` to the number on your exam copy and rerun |
| Error on the `mutate` line | `webtraffic` object not found | Make sure `read.csv(...)` ran successfully and assigned to `webtraffic` |
| `here()` cannot find the file | Working directory is not the project root | Open the `.Rproj` file (if present) or call `setwd()` to point at the repo root |
