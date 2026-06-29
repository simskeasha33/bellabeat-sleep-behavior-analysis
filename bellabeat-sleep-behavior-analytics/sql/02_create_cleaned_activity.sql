-- =====================================================
-- File: 02_create_cleaned_activity.sql
-- Project: Bellabeat Sleep Behavior Analytics
--
--Author: Keasha Sims
--Date: June 2026
--
-- Purpose:
-- Clean and standardize sleep data from the 
-- dailyActivity table.
--
-- Source Table:
-- raw_data.dailyActivity
--
-- Output Table:
-- clean_data.cleaned_activity
-- =====================================================

CREATE OR REPLACE TABLE `bellabeat-sleep-analytics.clean_data.cleaned_activity` as
SELECT Id as user_id,

-- coverted date format
  PARSE_DATE('%m/%d/%Y', ActivityDate) as activity_date,

-- standardized column names
  TotalSteps as total_steps,
  Calories as calories,
  SedentaryMinutes as sedentary_minutes,
  LightlyActiveMinutes as light_active_minutes,
  FairlyActiveMinutes as fair_active_minutes,
  VeryActiveMinutes as very_active_minutes


FROM `bellabeat-sleep-analytics.raw_data.dailyActivity`
