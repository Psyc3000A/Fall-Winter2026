# PSYC 3000A - 5th assignment, Part B: Pearson correlations
# Georgia Allen
# Same data as Chapter-14-GLM-MultipleRegression.py
import pandas as pd
import pingouin as pg
import streamlit as sl

df = pd.DataFrame({
    "studyTime": [0.67, 1.00, 1.67, 2.00, 2.00, 1.67, 3.33, 4.00],
    "grade": [77, 85, 84, 80, 90, 77, 98, 93],
    "motivation": [77, 95, 154, 80, 210, 77, 198, 93],
})

# Correlation matrix
sl.code(df.corr().round(3))

# Each pair with r, 95% CI and p
sl.code(pg.pairwise_corr(df, columns=["studyTime", "grade", "motivation"], method="pearson")
        [["X", "Y", "n", "r", "CI95%", "p-unc"]])
