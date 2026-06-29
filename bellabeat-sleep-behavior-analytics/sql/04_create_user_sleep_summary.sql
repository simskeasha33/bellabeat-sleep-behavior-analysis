-- =====================================================
-- File: 04_create_user_sleep_summary.sql
-- Project: Bellabeat Sleep Behavior Analytics
--
--Author: Keasha Sims
--Date: June 2026
--
-- Purpose: Uses data fron the daily_sleep_behavior
-- table to summarize user data
--
-- Source Table(s):
-- analytics.daily_sleep_behavior
--
-- Output Table:
-- analytics.user_sleep-summary
--
-- Description: aggregates average daily metrics by user
-- =====================================================

CREATE OR REPLACE TABLE `bellabeat-sleep-analytics.analytics.user_sleep_summary` AS
SELECT
  user_id,
  round(avg(sleep_hours),2) as avg_sleep_hours,
  round(avg(sleep_efficiency),2) as avg_sleep_efficiency,
  round(stddev(sleep_hours),2)as sleep_stddev,
  round(avg(total_steps),2) as avg_steps,
  round(avg(sedentary_minutes),2) as avg_sedentary_minutes,
  round(avg(light_active_minutes),2) as avg_light_active_minutes,
  round(avg(fair_active_minutes),2) as avg_fair_active_minutes,
  round(avg(very_active_minutes),2) as avg_very_active_minutes,
  round(avg(calories),2) as avg_calories


FROM `bellabeat-sleep-analytics.analytics.daily_sleep_behavior`
GROUP BY user_id;