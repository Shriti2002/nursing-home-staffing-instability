-- Hands-on care by day of week, split by state, ownership and size,
-- so every dashboard filter also works on the day-of-week chart.
-- Stores totals (not averages) so Tableau can combine groups correctly.
SELECT
    c.STATE AS state,
    COALESCE(h.ownership, 'Unknown') AS ownership,
    COALESCE(h.size_group, 'Unknown') AS size_group,
    FORMAT_DATE ('%A', c.work_date) AS weekday,
    MOD(
        EXTRACT(
            DAYOFWEEK
            FROM c.work_date
        ) + 5,
        7
    ) + 1 AS day_order,
    c.is_weekend,
    COUNT(*) AS days,
    SUM(c.handson_hprd) AS sum_handson_hprd
FROM pbj.clean_daily c
    LEFT JOIN pbj.home_groups h USING (PROVNUM)
GROUP BY
    state,
    ownership,
    size_group,
    weekday,
    day_order,
    is_weekend
ORDER BY
    state,
    ownership,
    size_group,
    day_order;