-- Gaana Music Streaming Skip and Subscription Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_music_genre
SELECT music_genre, COUNT(*) AS records, ROUND(SUM(streams_per_user_month),2) AS total_value, ROUND(AVG(streams_per_user_month),2) AS avg_value FROM records GROUP BY music_genre ORDER BY total_value DESC;

-- 02_flag_rate_by_music_genre
SELECT music_genre, ROUND(AVG(subscribed_or_renewed)*100,2) AS flag_rate_pct FROM records GROUP BY music_genre ORDER BY flag_rate_pct DESC;

-- 03_total_by_listener_segment
SELECT listener_segment, COUNT(*) AS records, ROUND(SUM(streams_per_user_month),2) AS total_value FROM records GROUP BY listener_segment ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(streams_per_user_month),2) AS total_value, ROUND(AVG(subscribed_or_renewed)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_music_genre
SELECT music_genre, ROUND(SUM(streams_per_user_month),2) AS total_value, RANK() OVER (ORDER BY SUM(streams_per_user_month) DESC) AS value_rank FROM records GROUP BY music_genre;

-- 06_secondary_bands
SELECT CASE WHEN skip_rate_percent < 28.2 THEN 'Low' WHEN skip_rate_percent < 41.4 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(subscribed_or_renewed)*100,2) AS flag_rate_pct, ROUND(AVG(streams_per_user_month),2) AS avg_value FROM records GROUP BY band;

