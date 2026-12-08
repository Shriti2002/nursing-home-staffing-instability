-- Average hands-on care per resident by day of the week, for the Tableau dashboard
-- Input: pbj.clean_daily
SELECT
    FORMAT_DATE ('%A', work_date) AS weekday,
    MOD(
        EXTRACT(
            DAYOFWEEK
            FROM work_date
        ) + 5,
        7
    ) + 1 AS day_order, -- Monday = 1 ... Sunday = 7
    is_weekend,
    ROUND(AVG(Hrs_RN / MDScensus), 3) AS rn_hprd,
    ROUND(AVG(Hrs_LPN / MDScensus), 3) AS lpn_hprd,
    ROUND(
        AVG(
            (
                Hrs_CNA + Hrs_NAtrn + Hrs_MedAide
            ) / MDScensus
        ),
        3
    ) AS aide_hprd,
    ROUND(AVG(handson_hprd), 3) AS handson_hprd
FROM pbj.clean_daily
GROUP BY
    weekday,
    day_order,
    is_weekend
ORDER BY day_order;