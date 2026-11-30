# PSYC 3000A - 5th assignment, Part C: Study time x motivation interaction
# Georgia Allen
# Motivation dummy coded with a median split (median = 94):
#   0 = low motivation (<= 94), 1 = high motivation (> 94)
# Same 0/1 coding approach used for priorClass in Chapter-14-GLM-Interaction1.py
import pandas as pd
import statsmodels.formula.api as smf
import matplotlib.pyplot as plt
import streamlit as sl

df = pd.DataFrame({
    "studyTime": [0.67, 1.00, 1.67, 2.00, 2.00, 1.67, 3.33, 4.00],
    "grade": [77, 85, 84, 80, 90, 77, 98, 93],
    "motivation": [77, 95, 154, 80, 210, 77, 198, 93],
})

df["motivHigh"] = (df["motivation"] > df["motivation"].median()).astype(int)
# -> motivHigh = [0, 1, 1, 0, 1, 0, 1, 0]

# Moderation model: studyTime * motivHigh = both main effects + interaction
model = smf.ols("grade ~ studyTime * motivHigh", data=df).fit()
sl.code(model.summary())

# Interaction plot: separate fitted regression line for each motivation group
colors = {0: "#257de0", 1: "#f47230"}
labels = {0: "Low motivation (0)", 1: "High motivation (1)"}
fig, ax = plt.subplots(figsize=(7, 5))
for g in [0, 1]:
    sub = df[df["motivHigh"] == g]
    ax.scatter(sub["studyTime"], sub["grade"], s=60, color=colors[g],
               edgecolor="white", linewidth=1.5, zorder=3, label=labels[g])
    xs = pd.Series([df["studyTime"].min(), df["studyTime"].max()])
    pred = model.predict(pd.DataFrame({"studyTime": xs, "motivHigh": g}))
    ax.plot(xs, pred, color=colors[g], linewidth=2)
    b = model.params["studyTime"] + (model.params["studyTime:motivHigh"] if g else 0)
    ax.text(xs.iloc[-1] + 0.06, pred.iloc[-1], f"b = {b:.2f}", color="#333333",
            va="center", fontsize=10)
ax.set_xlabel("Study time (hours)")
ax.set_ylabel("Grade")
ax.set_title("Grade by study time for low vs. high motivation")
ax.set_xlim(0.4, 4.6)
ax.grid(color="#e6e6e6", linewidth=0.8)
ax.set_axisbelow(True)
for s in ["top", "right"]:
    ax.spines[s].set_visible(False)
ax.legend(frameon=False, loc="upper left")
fig.tight_layout()
fig.savefig("GeorgiaAllen-Ch14-C-InteractionPlot.png", dpi=130)
sl.pyplot(fig)
