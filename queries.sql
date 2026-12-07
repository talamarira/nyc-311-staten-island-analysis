-- Staten Island 311 Service Requests Analysis (2025)
-- Table: requests (cleaned data loaded from the Python cleaning step)
-- Database: SQLite (run in DB Browser for SQLite)

-- 1. Top 10 complaint types and share of all requests
SELECT complaint_type,
       COUNT(*) AS requests,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM requests), 1) AS pct_of_total
FROM requests
GROUP BY complaint_type
ORDER BY requests DESC
LIMIT 10;

-- 2. Median resolution time (hours) by agency
-- SQLite has no MEDIAN function, so the middle value of each agency's sorted times is selected
WITH ranked AS (
  SELECT agency, resolution_hours,
         ROW_NUMBER() OVER (PARTITION BY agency ORDER BY resolution_hours) AS rn,
         COUNT(*) OVER (PARTITION BY agency) AS cnt
  FROM requests
  WHERE resolution_hours IS NOT NULL
)
SELECT agency,
       MAX(cnt) AS closed_requests,
       ROUND(AVG(resolution_hours), 1) AS median_hours
FROM ranked
WHERE rn IN ((cnt + 1) / 2, (cnt + 2) / 2)
GROUP BY agency
ORDER BY closed_requests DESC
LIMIT 8;

-- 3. Monthly request trend
SELECT month, COUNT(*) AS requests
FROM requests
GROUP BY month
ORDER BY month;

-- 4. Requests by channel
SELECT open_data_channel_type AS channel, COUNT(*) AS requests
FROM requests
GROUP BY channel
ORDER BY requests DESC;

-- 5. Requests by day of week
SELECT day_of_week, COUNT(*) AS requests
FROM requests
GROUP BY day_of_week
ORDER BY requests DESC;
