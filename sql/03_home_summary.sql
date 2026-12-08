-- Builds one row per home, like Section 10 of notebook 02
-- Input:  pbj.clean_daily
-- Output: pbj.home_summary

CREATE
OR
REPLACE
TABLE pbj.home_summary AS
WITH
    basic AS ( -- averages and counts per home
        SELECT
            PROVNUM,
            ANY_VALUE(PROVNAME) AS name,
            ANY_VALUE(STATE) AS state,
            COUNT(*) AS days,
            AVG(MDScensus) AS avg_residents,
            AVG(handson_hprd) AS avg_handson_hprd,
            AVG(Hrs_RN / MDScensus) AS avg_rn_hprd,
            AVG(
                IF(
                    NOT is_weekend,
                    handson_hprd,
                    NULL
                )
            ) AS weekday_hprd,
            AVG(
                IF(
                    is_weekend,
                    handson_hprd,
                    NULL
                )
            ) AS weekend_hprd,
            COUNTIF (
                Hrs_RN + Hrs_RNDON + Hrs_RNadmin = 0
            ) AS no_rn_days,
            COUNTIF (low_day) AS low_days
        FROM pbj.clean_daily
        GROUP BY
            PROVNUM
    ),
    weekday_change AS ( -- change from one weekday to the next
        SELECT PROVNUM, ABS(
                handson_hprd - LAG(handson_hprd) OVER (
                    PARTITION BY
                        PROVNUM
                    ORDER BY work_date
                )
            ) AS
        change
        FROM pbj.clean_daily
        WHERE
            NOT is_weekend
    ),
    swing AS ( -- average change per home (the first day has no change and is skipped)
        SELECT PROVNUM, AVG(
                change
            ) AS avg_change
        FROM weekday_change
        GROUP BY
            PROVNUM
    )
SELECT
    b.*,
    (
        b.weekend_hprd - b.weekday_hprd
    ) / b.weekday_hprd * 100 AS weekend_gap_pct,
    s.avg_change / b.weekday_hprd * 100 AS weekday_swing_pct
FROM basic b
    JOIN swing s USING (PROVNUM)
ORDER BY PROVNUM;