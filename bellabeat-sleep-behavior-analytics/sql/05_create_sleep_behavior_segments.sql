-- =====================================================
-- File: 05_create_sleep_behavior_segments.sql
-- Project: Bellabeat Sleep Behavior Analytics
--
--Author: Keasha Sims
--Date: June 2026
--
-- Purpose: uses data from user_sleep_summary table to 
-- create user segmentation
--
-- Source Table(s):
-- analytics.user_sleep_summary
--
-- Output Table:
-- analytics.sleep_behavior_segments
--
-- Description: segment users into groups for based on -- daily sleep and activity behavior.
-- =====================================================

CREATE OR REPLACE TABLE `bellabeat-sleep-analytics.analytics.sleep_behavior_segments` as 

WITH behavioral_segments as(
  SELECT
    *,
  -- sleep hours segments
    CASE
      WHEN avg_sleep_hours < 6 THEN 'SHORT SLEEP'
      WHEN avg_sleep_hourS BETWEEN 6 AND 9 THEN 'HEALTHY SLEEP'
      ELSE 'LONG SLEEP'
    END AS sleep_segment,


  --sleep efficiency 
    CASE
      WHEN avg_sleep_efficiency < 0.85 THEN 'POOR'
      WHEN avg_sleep_efficiency BETWEEN 0.85 AND 0.9 THEN 'MODERATE'
      ELSE 'STRONG'
    END AS sleep_efficiency_segment,


  --sleep hours consistency segments
    CASE
      WHEN sleep_stddev < 0.75 THEN 'CONSISTENT'
      WHEN sleep_stddev BETWEEN 0.75 AND 1.5  THEN 'MODERATE'
      ELSE 'INCONSISTENT'
    END AS sleep_consistency_segment,


  -- activity level segments 
    CASE
      WHEN avg_steps < 5000 THEN 'SEDENTARY'
      WHEN avg_steps BETWEEN 5000 AND 7499 THEN 'LIGHTLY ACTIVE'
      WHEN avg_steps BETWEEN 7500 AND 9999 THEN 'MODERATELY ACTIVE'
      ELSE 'VERY ACTIVE'
    END as activity_segment
  
  FROM `bellabeat-sleep-analytics.analytics.user_sleep_summary` as s

)


SELECT
  s.user_ID,
  S.avg_sleep_hours,
  s.avg_sleep_efficiency,
  s.sleep_stddev,
  s.avg_steps,

-- the following cases will categorize user into segments
  CASE
    WHEN sleep_segment = 'HEALTHY SLEEP'
      AND sleep_efficiency_segment = 'STRONG'
      AND sleep_consistency_segment IN ('CONSISTENT', 'MODERATE')
      AND activity_segment != 'SEDENTARY'
    THEN 'Healthy Balanced Users'

    WHEN activity_segment IN ('MODERATELY ACTIVE', 'VERY ACTIVE')
      AND sleep_consistency_segment != 'CONSISTENT'
    THEN 'Active but Sleep Inconsistent'
  
    WHEN activity_segment = 'SEDENTARY'
      AND (sleep_segment = 'SHORT SLEEP'
        OR sleep_efficiency_segment = 'POOR')
    THEN 'Sedentary Poor Sleepers'  

    WHEN sleep_segment = 'SHORT SLEEP'
      AND sleep_efficiency_segment = 'STRONG'
    THEN 'Efficient but Short Sleepers'

    WHEN activity_segment IN ('LIGHTLY ACTIVE', 'SEDENTARY')
      AND sleep_efficiency_segment = 'STRONG'
    THEN 'Inactive but Efficient Sleeper'

    ELSE 'Other User'
  END AS behavior_persona

FROM `bellabeat-sleep-analytics.analytics.user_sleep_summary` as s
join behavioral_segments as b
  on b.user_id = s.user_id
  