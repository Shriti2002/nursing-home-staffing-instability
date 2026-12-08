-- Rebuilds the 7 cleaning rules from notebooks/02_staffing_analysis.ipynb
-- Input:  pbj.daily_staffing (raw daily staffing, April-June 2026)
-- Output: pbj.clean_daily    (one row per home per day, cleaned)

CREATE OR REPLACE TABLE pbj.clean_daily AS
WITH
cna_zero_homes AS (              -- Rule 2: homes with zero CNA hours on all 91 days
  SELECT PROVNUM
  FROM pbj.daily_staffing
  GROUP BY PROVNUM
  HAVING COUNTIF(Hrs_CNA = 0) = 91
),
step3 AS (                       -- Rules 1-3: residents > 0, not a rule-2 home, CNA hours > 0
  SELECT *,
    (Hrs_RN + Hrs_LPN + Hrs_CNA + Hrs_NAtrn + Hrs_MedAide) / MDScensus AS handson_hprd
  FROM pbj.daily_staffing
  WHERE MDScensus > 0
    AND PROVNUM NOT IN (SELECT PROVNUM FROM cna_zero_homes)
    AND Hrs_CNA > 0
),
step4 AS (                       -- Rule 4: homes with at least 80 days of data
  SELECT * FROM step3
  WHERE PROVNUM IN (SELECT PROVNUM FROM step3 GROUP BY PROVNUM HAVING COUNT(*) >= 80)
),
step5 AS (                       -- Rule 5: homes that usually have at least 10 residents
  SELECT * EXCEPT (median_census)
  FROM (
    SELECT *, PERCENTILE_CONT(MDScensus, 0.5) OVER (PARTITION BY PROVNUM) AS median_census
    FROM step4
  )
  WHERE median_census >= 10
),
step6 AS (                       -- Rule 6: no more than 12 hours of care per resident
  SELECT * FROM step5 WHERE handson_hprd <= 12
),
step7 AS (                       -- Rule 7: homes with average care of at least 1.5 hours
  SELECT * EXCEPT (home_avg)
  FROM (
    SELECT *, AVG(handson_hprd) OVER (PARTITION BY PROVNUM) AS home_avg
    FROM step6
  )
  WHERE home_avg >= 1.5
)
SELECT *,
  PARSE_DATE('%Y%m%d', CAST(WorkDate AS STRING)) AS work_date,
  EXTRACT(DAYOFWEEK FROM PARSE_DATE('%Y%m%d', CAST(WorkDate AS STRING))) IN (1, 7) AS is_weekend,  -- 1 = Sunday, 7 = Saturday
  handson_hprd < 1.5 AS low_day
FROM step7;