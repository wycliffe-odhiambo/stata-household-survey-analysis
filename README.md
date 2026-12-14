# 🏠 Household Income & Mobile Money Survey Analysis (Stata)

**Tools:** Stata · `regress` with robust SE · `logit` + `margins` · `ttest` · `tabstat` · graphs

Uses a 2,000-household survey to answer two questions: **what explains differences in household income, and who uses mobile money?**

> Data is **simulated** (`data/generate_data.py`) so it can be shared publicly. The structure mirrors a typical Kenyan household survey (KIHBS-style).

## Methods
1. Data checks: missing values, duplicate IDs, labels
2. Descriptives by region, plus a chi-square test of mobile money use by region
3. t-tests: urban vs rural, and female- vs male-headed households
4. OLS on log income with robust standard errors and region fixed effects
5. Logit for mobile money adoption with average marginal effects

## Key results
| Result | Estimate |
|---|---|
| Return to one extra year of schooling | **+8.3%** monthly income |
| Urban households | **+23%** income (median KES 47K vs 29K) |
| Female-headed households | **−12%** income, holding other factors equal |
| Model fit (R²) | 0.44 |
| Each year of schooling → mobile money use | **+3.3 pts** probability |
| Urban → mobile money use | **+13 pts** probability |

*These estimates were cross-checked in Python (statsmodels) on the same data.*

## Run it
```stata
cd "path/to/stata-household-survey-analysis"
do do/analysis.do
```
This writes the log and charts to `output/`.
