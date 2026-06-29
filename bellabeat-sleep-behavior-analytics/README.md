## Introduction
    Bellabeat is a wellness technology company that develops smart devices designed to help women monitor and improve their health and well-being. To support data-driven decision making, Bellabeat seeks to better understand how users' daily behaviors influence sleep outcomes.

    This project analyzes wearable device data from smart device users to identify behavioral patterns associated with healthy and consistent sleep. Using SQL and Tableau, the analysis explores relationships between daily activity levels, sedentary behavior, sleep efficiency, and sleep consistency to generate actionable business recommendations that can improve user engagement and promote healthier habits.

## Business Problem
    Bellabeat's leadership team wants to better understand how users' daily behaviors influence sleep outcomes in order to develop personalized wellness experiences, improve customer engagement, and support healthier  habits.

## Stakeholders
    •	Urška Sršen: Bellabeat’s cofounder and Chief Creative Officer
    •	Sando Mur: Mathematician and Bellabeat’s cofounder; key member of the Bellabeat executive team
    •	Bellabeat marketing analytics team: A team of data analysts responsible for collecting, analyzing, and reporting data that helps guide Bellabeat’s marketing strategy. 

 ## Objective
    Identify behavioral patterns associated with healthy and consistent sleep and provide data-driven recommendations to support product and marketing strategies.
    
## Data Sources
    This project uses the Bellabeat FitBit Fitness Tracker dataset provided through Kaggle and made available as part of the Google Data Analytics Capstone.

    Data Used
    Two datasets were selected for analysis:
    - `sleepDay`
    - `dailyActivity`

    Data Scope
    The analysis focused exclusively on sleep-related behaviors, using activity metrics as explanatory variables to better understand factors associated with healthy and consistent sleep.
    *   Observation period: April 12, 2016 – May 12, 2016
    *	Approximately 31 days of activity and sleep data
    *	24 users with both sleep and activity records.

    Limitations
    *	The dataset contains Fitbit users rather than Bellabeat users.
    *	User participation varied, resulting in unequal numbers of observations per user.
    *	The sample size is relatively small (24 users).
    *	The dataset was collected in 2016 and may not reflect current user behavior.
    *	Activity levels were classified at the daily level, allowing the same user to appear in multiple activity categories.
    *	The analysis identifies associations between behaviors and sleep outcomes but does not establish causation.
    
## Tools Used
    Google BigQuery - Data warehousing, cleaning, transformation, and analysis
    SQL - Data extraction, feature engineering, and segmentation
    Tableau - Dashboard development and visualization
    Visual Studio Code - SQL script and documentation management
    GitHub - Version control and project portfolio hosting
    Markdown - Project documentation and README creation

## Data Cleaning Process
    *	Standardized column names using consistent naming conventions.
    *	Converted date and timestamp fields into DATE format.
    *	Renamed fields for readability.
    *	Removed unnecessary variables not relevant to the sleep-focused analysis.
    *	Verified data completeness and consistency.
    
## Analytical Framework
    The analysis was guided by a behavioral framework consisting of:

    Level
    Measures the amount or quality of sleep.
    Metrics:
    *	Average sleep hours
    *	Average sleep efficiency

    Stability
    Measures consistency in sleep behavior.
    Metric:
    *	Standard deviation of sleep hours

    Shape
    Examines how sleep behaviors are distributed across the population.
    Metrics:
    *	Sleep distributions
    *	Segment distributions

    Direction
    Examines relationships and trends between sleep and activity behaviors.
    Metrics:
    *	Sleep vs. steps relationship
    *	Weekday versus weekend sleep patterns
    
## Key Insights
    User Sleep Overview
    *	Average sleep duration was 6.3 hours, below the recommended 7–9 hour range.
    *	Average sleep efficiency remained above 90% across the user population.
    *	Sleep consistency varied substantially across users.

    Daily Activity & Sleep
    *	Moderately active days exhibited the highest average sleep efficiency (92.9%) and lowest sleep variability (1.60 hours).
    *	Sedentary days were associated with the longest, but least consistent, sleep.
    *	Very active days were associated with the shortest average sleep duration (6.6 hours) and lowest sleep efficiency (90.3%).
    *	Daily steps showed only a weak relationship with sleep duration.

    Behavior Segmentation
    Several distinct user personas emerged, including:
    *	Healthy Balanced Users
    *	Active but Sleep Inconsistent Users
    *	Inactive but Efficient Sleepers
    *	Sedentary Poor Sleepers
    These findings suggest that activity alone does not fully explain sleep quality.
    
## Recommendations
    Based on the analysis, three recommendations were developed for Bellabeat.
    Recommendation 1: Deliver Personalized Sleep Guidance
    Provide targeted sleep notifications and wellness recommendations based on users' daily activity patterns to encourage balanced recovery and healthier sleep behaviors.
    
    Recommendation 2: Promote Consistent Sleep Routines
    Encourage users to maintain regular sleep schedules through bedtime and wind-down reminders, particularly following highly active days.
    
    Recommendation 3: Encourage Moderate Daily Activity
    Promote moderate activity levels, as moderately active days were associated with the highest sleep efficiency and lowest sleep variability.
    
    These recommendations can help Bellabeat improve user engagement while supporting healthier and more sustainable sleep behaviors.
    
## Dashboard Images
    Three interactive Tableau dashboards were developed to communicate findings:

### Dashboard 1: User Sleep Overview

Explores user-level sleep duration, efficiency, and consistency patterns.

![User Sleep Overview](dashboards/user_sleep_overview.png)


### Dashboard 2: Daily Activity Sleep

Explores user-level sleep duration, efficiency, and consistency patterns.

![Daily Activity Sleep](dashboards/daily_activity_sleep.png)

### Dashboard 3: Behavior Segments & Business Insights

Explores user-level sleep duration, efficiency, and consistency patterns.

![Behavior Segments & Business Insights](dashboards/behavior_segments_business_insights.png)



## Repository Structure

```text
BELLABEAT-SLEEP-BEHAVIOR-ANALYTICS/
│
├── dashboards/        # Tableau dashboard screenshots
├── documentation/     # Project report and supporting documents
├── sql/               # SQL scripts used for data cleaning and analysis
├── README.md          # Project overview and findings
└── .gitignore
```


