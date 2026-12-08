-- Compares the SQL cleaning with notebook 02
-- Expected: 1,306,021 days | 14,356 homes | -8.3% | 1,456 low days
SELECT
    COUNT(*) AS days,
    COUNT(DISTINCT PROVNUM) AS homes,
    ROUND(
        (
            AVG(
                IF(
                    is_weekend,
                    handson_hprd,
                    NULL
                )
            ) / AVG(
                IF(
                    NOT is_weekend,
                    handson_hprd,
                    NULL
                )
            ) - 1
        ) * 100,
        1
    ) AS weekend_drop_pct,
    COUNTIF (low_day) AS low_days
FROM pbj.clean_daily;