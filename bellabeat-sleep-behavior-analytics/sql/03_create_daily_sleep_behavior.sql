-- =====================================================
-- File:03_create_daily_sleep_behavior.sql
-- Project: Bellabeat Sleep Behavior Analytics
--
--Author: Keasha Sims
--Date: June 2026
--
-- Purpose: Combines sleep and activity data into a
-- daily behavioral table for analysis.
--
-- Source Table(s):
-- clean_data.cleaned_sleep
-- clean_data.cleaned_activity
--
-- Output Table:
-- analytics.daily_sleep_behavior
--
-- Description:
-- Creates daily sleep metrics such as weekday
-- indicators,and activity level indicators
--=====================================================

CREATE OR REPLACE TABLE `bellabeat-sleep-analytics.analytics.daily_sleep_behavior` AS

SELECT
  a.user_id,
  a.activity_date as date,

-- creates day of the week
  FORMAT_DATE('%A', a.activity_date) AS weekday_name,

-- creates weekend indicator
  CASE
    WHEN EXTRACT(DAYOFWEEK FROM a.activity_date) BETWEEN 2 AND 6 THEN 'WEEKDAY'
    ELSE 'WEEKEND'

  END AS is_weekend,

  s.total_sleep_hour as sleep_hours,
  s.sleep_efficiency,
  a.total_steps,

--creates daily activity level
  CASE
    WHEN total_steps < 5000 THEN 'SEDENTARY'
    WHEN total_steps BETWEEN 5000 AND 7499 THEN 'LIGHTLY ACTIVE'
    WHEN total_steps BETWEEN 7500 AND 9999 THEN 'MODERATELY ACTIVE'
    ELSE 'VERY ACTIVE'

  END AS activity_level,

  a.calories,
  a.sedentary_minutes,
  a.light_active_minutes,
  a.fair_active_minutes,
  a.very_active_minutes

FROM `bellabeat-sleep-analytics.clean_data.cleaned_activity` as a 
JOIN `bellabeat-sleep-analytics.clean_data.cleaned_sleep` as s
  ON a.user_id = s.user_id
 AND a.activity_date = s.sleep_date;

