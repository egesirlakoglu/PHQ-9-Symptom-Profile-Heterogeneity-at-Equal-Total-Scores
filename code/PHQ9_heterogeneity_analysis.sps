* Encoding: UTF-8.
DATASET ACTIVATE DataSet1.

COMPUTE PHQ_Total = PHQ1_num + phq2 + phq3 + phq4 + phq5 + phq6 + phq7 + phq8 + ph9.
EXECUTE.

STRING profile (A9).

COMPUTE profile = CONCAT(
  STRING(PHQ1_num,F1.0),
  STRING(phq2,F1.0),
  STRING(phq3,F1.0),
  STRING(phq4,F1.0),
  STRING(phq5,F1.0),
  STRING(phq6,F1.0),
  STRING(phq7,F1.0),
  STRING(phq8,F1.0),
  STRING(ph9,F1.0)
).
EXECUTE.

DATASET DECLARE score_profile_counts.

AGGREGATE
  /OUTFILE='score_profile_counts'
  /BREAK=PHQ_Total profile
  /n_profile = N.
  
DATASET ACTIVATE score_profile_counts.

AGGREGATE
  /OUTFILE=*
  /BREAK=PHQ_Total
  /N_total = SUM(n_profile).

COMPUTE pct_profile = (n_profile / N_total) * 100.
EXECUTE.

DATASET DECLARE score_summary.

AGGREGATE
  /OUTFILE='score_summary'
  /BREAK=PHQ_Total
  /unique_profiles = N
  /max_pct_profile = MAX(pct_profile).

DATASET ACTIVATE score_summary.

SAVE OUTFILE='PHQ9_score_summary.sav'
  /COMPRESSED.
EXECUTE.
