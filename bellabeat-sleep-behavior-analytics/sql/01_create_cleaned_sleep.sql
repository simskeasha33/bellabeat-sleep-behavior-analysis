-- =====================================================
-- File: 01_create_cleaned_sleep.sql
-- Project: Bellabeat Sleep Behavior Analytics
-- 
--Author: Keasha Sims
--Date: June 2026
--
-- Purpose: 
-- Clean and standardize sleep data from the 
-- sleepDay table.
--
-- Source Table(s):
-- raw_data.sleepDay
--
-- Output Table: 
-- clean_data.cleaned_sleep
-- =====================================================
CREATE OR REPLACE TABLE `bellabeat-sleep-analytics.clean_data.cleaned_sleep` as

SELECT
-- creates standarized column names.
  Id as user_id,
  SleepDay as sleep_date,
  TotalMinutesAsleep as total_sleep_min,
  TotalTimeInBed as total_inbed_min,

  -- calculated sleep metrics
  round(safe_divide(TotalMinutesAsleep, 60), 2) as total_sleep_hour,
  round(safe_divide(TotalTimeInBed, 60), 2) as total_inbed_hour,
  round(safe_divide(TotalMinutesAsleep, TotalTimeinBed),2) as sleep_efficiency

FROM `bellabeat-sleep-analytics.raw_data.sleepDay`

