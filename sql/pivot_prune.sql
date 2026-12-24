WITH src AS (
  SELECT part_day, metric,
         lag(metric) OVER (ORDER BY part_day) AS prev_metric
  FROM read_csv_auto('https://example.internal/pivot.csv')
)
SELECT part_day, count(*) AS kept_rows
FROM src
WHERE part_day >= DATE '2025-01-01'
  AND metric IS DISTINCT FROM prev_metric
GROUP BY part_day
ORDER BY part_day;