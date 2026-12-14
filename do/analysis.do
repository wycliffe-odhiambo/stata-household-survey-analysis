*==============================================================*
* Household Income & Mobile Money Survey Analysis
* Data: data/household_survey.csv (SIMULATED, n = 2,000)
* Run from the project root:  do do/analysis.do
*==============================================================*
clear all
set more off
capture log close
log using "output/analysis_log.txt", text replace

import delimited "data/household_survey.csv", clear

*--- 1. Clean and label ---------------------------------------*
encode region, gen(region_c)
gen ln_income = ln(monthly_income_kes)
gen age_sq    = age_head^2
label define yn 0 "No" 1 "Yes"
label values urban female_head uses_mobile_money yn
label var monthly_income_kes "Monthly household income (KES)"
label var educ_years         "Years of schooling, household head"
label var uses_mobile_money  "Household uses mobile money"
misstable summarize
duplicates report hh_id

*--- 2. Descriptive statistics --------------------------------*
summarize monthly_income_kes educ_years age_head hh_size, detail
tabstat monthly_income_kes, by(region) stat(mean median n) format(%12.0fc)
tab region uses_mobile_money, row chi2

*--- 3. Group comparisons -------------------------------------*
ttest ln_income, by(urban)
ttest ln_income, by(female_head)

*--- 4. Income regression (OLS, robust SE) --------------------*
regress ln_income educ_years urban female_head age_head age_sq hh_size i.region_c, vce(robust)
estimates store ols
* Each extra year of schooling ~ (exp(b)-1)*100 % higher income
display "Return to a year of schooling: " %4.1f (exp(_b[educ_years])-1)*100 "%"

*--- 5. Mobile money adoption (logit) -------------------------*
logit uses_mobile_money educ_years urban ln_income female_head, vce(robust)
margins, dydx(*)

*--- 6. Charts -------------------------------------------------*
graph bar (mean) monthly_income_kes, over(region, sort(1) descending) ///
    title("Mean monthly income by region") ytitle("KES")
graph export "output/income_by_region.png", replace width(1200)
twoway (scatter ln_income educ_years, msize(tiny) mcolor(%30)) ///
       (lfit ln_income educ_years), title("Schooling and income") ///
       ytitle("Log monthly income") legend(off)
graph export "output/educ_income.png", replace width(1200)

log close
