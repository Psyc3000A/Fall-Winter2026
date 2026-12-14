df = pd.DataFrame({
    "studyTime": [0.67, 1.00, 1.67, 2.00, 2.00, 1.67, 3.33, 4.00],
    "grade": [77, 85, 84, 80, 90, 77, 98, 93],
        "motivation": [1, 0, 1, 0, 1, 0, 1, 0],

})

sl.code(smf.ols("grade ~ studyTime + motivation + studyTime * motivation", data=df).fit().summary())
sns.lmplot(data=df, x="grade", y="studyTime", hue="motivation")
