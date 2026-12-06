import pandas as pd

base_url = "https://raw.githubusercontent.com/Psyc3000A/Fall-Winter2026/main/2ndPresentation/Kamrun"

# Experiment 1 & 2 Post-Chat Affiliation Ratings
ratings_1 = pd.read_csv(f"{base_url}/ratings_final%20(1).csv")
ratings_2 = pd.read_csv(f"{base_url}/ratings_final%20(2).csv")

# Experiment 3 BFI-44 Scores & Post-Chat Questionnaire
bfi_exp3 = pd.read_csv(f"{base_url}/2025_gpt_bfi_scores.csv")
pcq_exp3 = pd.read_csv(f"{base_url}/2025_gpt_pcq_bfi.csv")

print("Exp 1 Ratings rows:", len(ratings_1))
print("Exp 2 Ratings rows:", len(ratings_2))
print("Exp 3 BFI-44 participants:", len(bfi_exp3))
print("\n--- Exp 1 Affiliation Summary ---")
print(ratings_1.groupby('chat_condition')['Response'].agg(['count', 'mean', 'std']))
