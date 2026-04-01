PHQ-9 symptom profile heterogeneity at equal total scores

Data
This project uses the PHQ-9 Student Depression Dataset (Mendeley Data, DOI: 10.17632/kkzjk253cy.6, N = 682, CC BY 4.0).

Aim
The aim is to show how many different PHQ-9 item profiles exist at each total score, and how common the most frequent profile is.

Methods
We recode PHQ-9 items to 0–3, create a 9-digit profile string for each person, and count unique profiles within each total score using IBM SPSS Statistics 30.

Main files
- PHQ9_raw_and_numeric.sav   (analysis dataset based on the Mendeley data)
- PHQ9_score_profile_counts.sav   (profile counts by PHQ-9 total score)
- PHQ9_score_summary.sav   (summary per total score: unique profiles and max percentage)
- PHQ9_heterogeneity_analysis.sps   (SPSS syntax)
- PHQ9_heterogeneity_report.docx   (short report)
- Fig1_unique_profiles_by_score.png
- Fig2_max_profile_percent_by_score.png
- Fig2_max_profile_percent_by_score_1to26.png

How to reproduce
1. Open PHQ9_raw_and_numeric.sav in SPSS.
2. Run PHQ9_heterogeneity_analysis.sps.
3. Running the SPSS syntax recreates the PHQ9_score_summary.sav file. Figures can be recreated from this summary table.

License
All project files on OSF are shared under the CC BY 4.0 license, unless otherwise stated.