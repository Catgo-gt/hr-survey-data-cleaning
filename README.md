# HR Response Survey Analysis

An exploratory and data-cleaning evaluation of the employee engagement survey dataset stored in `HR response data cleaned.xlsx`.

## Dataset Overview
- **Workbook Tabs:** `Data Dictionary` and `Hr response servey`
- **Structure:** **14,710 rows** × **10 columns** in long format (**1,471 rows per question** across **10 survey questions** and **21 departments**)
- **Overall Scores:**
  - **All non-null responses (n = 14,575, scale `0–4`):** Mean **2.98**, **75.2%** favorable (`Agree` = `3` or `Strongly Agree` = `4`)
  - **Agreement scale only (n = 14,181, excluding `0 = Not Applicable`):** Mean **3.07**, **77.3%** favorable

## Key Takeaways
- **Highest-rated item:** *1. I know what is expected of me at work* (**3.48** mean across all non-null responses).
- **Lowest-rated items:** *6. I have a best friend at work* (**2.27** mean, with **184** `Not Applicable` responses) and *3. In the last seven days, I have received recognition or praise for doing good work* (**2.74** mean).
- **Department range:** Averages span from **3.51** in *Family Justice Center* down to **2.40** in *Sheriff's Department*.

## Data Quality & Handling Notes
- **Missing records:** **135 rows** have blank (`NaN`) values across `Status`, `Response`, and `Response Text` and should be excluded from numeric averages.
- **Scale values:** `0` represents *Not Applicable* (**394 rows**); evaluate `0` counts separately from the `1–4` agreement scale so averages are not diluted.
- **Role flags:** `Director`, `Manager`, `Supervisor`, and `Staff` are binary (`0/1`) indicators where **10,560 rows** have `0` across all four columns.
- **Unit of analysis:** Each row represents an individual question-response record (`Response ID` `1` to `14,710`) rather than a respondent-level profile.

## Repository Structure
*[HR%20Employee%20Survey%20Responses.xlsx](HR%20Employee%20Survey%20Responses.xlsx) — Raw employee engagement survey dataset and data dictionary

*[HR_response_data_cleaned.xlsx](HR_response_data_cleaned.xlsx) — Cleaned and standardized survey dataset

*[scripts/clean_hr_survey.m](scripts/clean_hr_survey.m) — Power Query M script documenting all data-cleaning transformations

*README.md` — Project overview, summary statistics, and data quality notes
