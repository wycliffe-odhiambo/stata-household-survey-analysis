"""SIMULATED household survey (n=2,000) for practising survey analysis in Stata.
Not real survey data."""
import numpy as np, pandas as pd
rng=np.random.default_rng(2024); n=2000
region=rng.choice(["Nairobi","Central","Coast","Rift Valley","Nyanza","Western"],n,p=[.2,.17,.13,.22,.15,.13])
urban=(rng.random(n)<np.where(region=="Nairobi",.95,.35)).astype(int)
female_head=(rng.random(n)<.32).astype(int)
age=np.clip(rng.normal(42,12,n),20,80).round()
educ=np.clip(rng.normal(9+2.5*urban,3.5,n),0,18).round()
hhsize=np.clip(rng.poisson(4.2,n),1,12)
reg_eff={"Nairobi":.25,"Central":.12,"Coast":0,"Rift Valley":.02,"Nyanza":-.08,"Western":-.1}
ln_inc=9.2+0.085*educ+0.18*urban-0.12*female_head+0.02*age-0.0002*age**2-0.03*hhsize+np.vectorize(reg_eff.get)(region)+rng.normal(0,.45,n)
income=np.exp(ln_inc).round(-1)
mobile_money=(rng.random(n)<1/(1+np.exp(-(-3+0.2*educ+0.8*urban+0.00003*income)))).astype(int)
pd.DataFrame(dict(hh_id=np.arange(1,n+1),region=region,urban=urban,female_head=female_head,age_head=age.astype(int),
  educ_years=educ.astype(int),hh_size=hhsize,monthly_income_kes=income,uses_mobile_money=mobile_money)).to_csv("data/household_survey.csv",index=False)
