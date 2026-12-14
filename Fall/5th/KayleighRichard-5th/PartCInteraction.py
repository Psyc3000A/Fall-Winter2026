df = pd.DataFrame({
    "studyTime": [0.67, 1.00, 1.67, 2.00, 2.00, 1.67, 3.33, 4.00],
    "grade": [77, 85, 84, 80, 90, 77, 98, 93],
    "motivation": [77, 95, 154, 80, 210, 77, 198, 93],
})

# Dummy code motivation
df["motivation"] = (df["motivation"] > df["motivation"].median()).astype(int)

# Interaction analysis
model = smf.ols("grade ~ studyTime * motivation", data=df).fit()
sl.code(model.summary())

# Interaction plot
fig, ax = plt.subplots(figsize=(8, 6))

sns.regplot(data=df[df["motivation"] == 0],
            x="studyTime", y="grade",
            ci=None, color="blue",
            label="Low motivation", ax=ax)

sns.regplot(data=df[df["motivation"] == 1],
            x="studyTime", y="grade",
            ci=None, color="orange",
            label="High motivation", ax=ax)

ax.set_xlabel("Study Time")
ax.set_ylabel("Grade")
ax.legend()
sl.pyplot(fig)