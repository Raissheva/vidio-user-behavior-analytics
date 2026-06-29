SELECT
    platform,
    COUNT(*) AS total_plays,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM plays_processed pp
GROUP BY platform
ORDER BY total_plays DESC;

SELECT
    platform,
    COUNT(DISTINCT hash_watcher_id) AS unique_watchers
FROM plays_processed pp
GROUP BY platform
ORDER BY unique_watchers DESC;

SELECT
    platform,
    ROUND(AVG(watch_duration_minutes)::NUMERIC, 2) AS avg_watch_duration
FROM plays_processed
GROUP BY platform
ORDER BY avg_watch_duration DESC;

SELECT
    platform,
    COUNT(*) AS total_play,
    SUM(CASE WHEN completed = TRUE THEN 1 ELSE 0 END) AS completed_play,
    ROUND(
        100.0 * SUM(CASE WHEN completed = TRUE THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS completion_rate
FROM plays_processed
GROUP BY platform
ORDER BY completion_rate DESC;

SELECT
    platform,
    ROUND(
        AVG(CASE WHEN is_login THEN 1 ELSE 0 END) * 100,
        2
    ) AS login_rate
FROM plays_processed
GROUP BY platform
ORDER BY login_rate DESC;