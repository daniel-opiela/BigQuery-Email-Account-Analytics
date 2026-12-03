
# Email & Account Performance Analysis

## Project Overview

A cloud-based data analytics project focused on
email marketing performance, account metrics
and geographic segmentation using Google BigQuery
and Looker Studio (Data Studio).

This educational project was developed as part of
the Mate Academy Data Analytics program.

## Business Objectives

- Analyze email marketing performance.
- Compare email engagement across countries.
- Analyze verified and unverified accounts.
- Explore the relationship between sending
  intervals and email engagement.
- Identify leading countries based on account
  and email volumes.

## Dashboard Preview

![Looker Studio Dashboard](looker-dashboard.png)

## SQL Query

[View SQL source code](email-account-analysis.sql)

The SQL query combines account, session and email
data from seven source tables in Google BigQuery.

## Data Workflow

1. Extract account and session data.
2. Extract email activity data.
3. Aggregate account and email metrics separately.
4. Combine datasets using UNION ALL.
5. Calculate country-level totals.
6. Rank countries using window functions.
7. Visualize analytical results in Looker Studio.

## Key Metrics

| Metric | Description |
|---|---|
| Account Count | Account count within each group |
| Sent Messages | Number of sent messages |
| Open Messages | Number of opened messages |
| Visit Messages | Messages associated with visits |
| Open Rate | Email opening rate |
| CTR | Click-through rate |
| Send Interval | Email sending interval |
| Verification Status | Account verification status |

## Key Business Insights

- The United States recorded the highest email
  volume among the displayed countries.
- India and Canada were also major contributors
  to email volume.
- Engagement metrics varied across sending intervals.
- The report allows comparison between verified
  and unverified accounts.

## Business Recommendations

- Investigate differences in email engagement
  across countries.
- Evaluate email sending frequency.
- Analyze engagement by account verification status.
- Test email content and campaign strategies.

Further analysis is required before implementing
these recommendations.

## SQL Techniques

- Common Table Expressions (CTEs)
- INNER JOIN
- LEFT JOIN
- COUNT(DISTINCT)
- SUM and GROUP BY
- UNION ALL
- DATE_ADD
- Window functions
- PARTITION BY
- DENSE_RANK
- Data filtering

## Tools and Technologies

- Google BigQuery
- Google Cloud Platform
- GoogleSQL
- Looker Studio / Data Studio
- GitHub

## Data Quality and Limitations

- Multiple sessions per account may affect
  aggregation and message attribution.
- Distinct counts within individual groups
  may not remain distinct when summed.
- The ranking combines the top 10 positions
  from two different metrics, potentially
  returning more than 10 countries.
- The dashboard includes an Others category.
- SQL results and dashboard rate calculations
  require further validation against source data.

## Skills Demonstrated

- Relational database querying
- Multi-table joins
- Data aggregation
- Analytical SQL
- Window functions
- Data transformation
- Business intelligence reporting
- Data visualization
- Project documentation

## Project Status

Completed educational project - Mate Academy.

SQL formatting and project documentation were
subsequently improved with AI assistance.

The original analytical logic was preserved.
