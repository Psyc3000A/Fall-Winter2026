# PSYC 3000A - 5th assignment, Part A: Multiple regression
# Georgia Allen
# Data: Chapter-14-GLM-MultipleRegression.py (Student Statistics Lab / SPySS)
# Question: Do study time and motivation predict grades?
import pandas as pd
import statsmodels.formula.api as smf
import streamlit as sl

df = pd.DataFrame({
    "studyTime": [0.67, 1.00, 1.67, 2.00, 2.00, 1.67, 3.33, 4.00],
    "grade": [77, 85, 84, 80, 90, 77, 98, 93],
    "motivation": [77, 95, 154, 80, 210, 77, 198, 93],
})

# Unstandardized regression (b, SE, t, p, R2, F)
model = smf.ols("grade ~ studyTime + motivation", data=df).fit()
sl.code(model.summary())

# Standardized coefficients (beta): z-score every variable, refit
z = (df - df.mean()) / df.std()
model_z = smf.ols("grade ~ studyTime + motivation", data=z).fit()
sl.code(model_z.params.round(3))
