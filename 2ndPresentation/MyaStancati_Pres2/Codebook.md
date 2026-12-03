**Contains descriptions of files and associated (column-wise) variables**



EMA\_data\_new.csv file: contains state survey and symptom log data

Variables:

1\) dataID: anonymised ID

2\) beID: Brain Explorer ID

3\) DateTime: Date (1st) and time (2nd) notification was completed  

4\) Confidence: raw confidence rating (1-5)

5\) Anxiety: raw anxiety rating (1-5)

6\) Happy: raw happiness rating (1-5)

7\) OCD: raw OCD severity rating (1-5)

8\) Sleep: raw sleep quality rating, only associated with morning notification (1-5)

9\) Task: what they're doing right now (1 = work, 2 = resting, 3 = errands, 4 = leisure, 5 = sports, 6 = travelling, 7 = self-care/eating/drinking

10\) Think\_clear: raw brain fog (thought clarity) rating (1-5)

11\) Social: who they are currently with (1 = Alone, 2 = With Others)

12\) freeText: free text response asking participants to elaborate on current state

13\) SymptomLog: whether they logged a symptom or not (1 or 0)

14\) Gender: 2 = male, 1 = female 

15\) zAge: z-scored age

16\) Ethnicity: 1 - Arab, 2 - Asian, 3 - Black/African/Caribbean, 4 - Latino/Hispanic, 5 - White/Caucasian, 6 - Other, 7- Unknown

17\) Education: 1 - No formal schooling, 2 - Primary, 3 - Secondary, 4 - College, 5 - Undergraduate or equivalent, 6 - Master's, 7 - Doctorate

18\) Rest of columns: dummy scored versions for Gender and current activities

&#x20; 

Notif\_times.csv: single column of times for when participants are meant to receive notifications



OCI.csv: contains trait obsessive-compulsive scores 



space-observer-dta.csv: trial-by-trial data for perceptual metacognitive task (Space Observer)

Variables:

1. Subject: anonymised ID
2. trial: trial number
3. run: number of times participants have played game 
4. signal: 
5. response: 0 - left, 1 - right
6. accuracy: 1 - correct, 0 - incorrect
7. RT\_choice: response time of choice
8. stimulus intensity: trial difficulty, the higher the number, the easier
9. confidence: raw confidence (0 -100)
10. confidenceRT: RT of confidence



TraitQ: trait-level data

Variables: 

stai: state-trait anxiety

phq: patient health questionnaire (depression)

ius: intolerance of uncertainty

bis: impulsivity

caioc: functional impairment

Rosenberg: self-esteem



