-- Compares the SQL home summary with notebook 02, Section 10
-- Expected: 14,356 homes | 1,306,021 days | 3,948 no-RN days | 1,456 low days | median -7.6 | mean swing 6.2
WITH
    m AS (
        SELECT DISTINCT
            PERCENTILE_CONT (weekend_gap_pct, 0.5) OVER () AS median_gap
        FROM pbj.home_summary
    )
SELECT
    COUNT(*) AS homes,
    SUM(days) AS days,
    SUM(no_rn_days) AS no_rn_days,
    SUM(low_days) AS low_days,
    (
        SELECT ROUND(median_gap, 1)
        FROM m
    ) AS median_gap,
    ROUND(AVG(weekday_swing_pct), 1) AS mean_swing
FROM pbj.home_summary;