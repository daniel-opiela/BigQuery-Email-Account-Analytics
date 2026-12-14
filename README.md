
# Email & Account Performance Analytics

## Project Overview

An end-to-end data analytics project focused on email marketing performance, account acquisition, customer segmentation and geographic analysis using Google BigQuery and Looker Studio.

Originally developed as part of the Mate Academy Data Analytics programme and subsequently enhanced through SQL refactoring, data quality analysis, result validation and dashboard redesign.

## Dashboard

- [Interactive dashboard – Looker Studio](https://datastudio.google.com/reporting/a636e42d-2212-45e0-9726-13c3cd322dd3)
- [Full dashboard – PDF](./Email_%26_Account_Performance_Analytics..pdf)
- [SQL source code](./email-account-analysis.sql)

### Executive Overview

![Executive Overview](./executive-overview.png)

### Audience & Engagement

![Audience and Engagement](./audience-engagement.png)

## Business Objectives

- Monitor email marketing performance and account acquisition.
- Identify leading markets by account and email volumes.
- Compare engagement across different sending intervals.
- Analyse engagement by account verification status.
- Explore customer subscription status.
- Provide data-driven business recommendations.

## Key Performance Indicators

Reporting period: 1 November 2020 – 25 February 2021.

| Metric | Value |
|---|---:|
| Accounts created | 21,327 |
| Emails sent | 403,014 |
| Emails opened | 143,103 |
| Clicked emails | 15,754 |
| Open rate | 35.51% |
| Click rate | 3.91% |
| Markets analysed | 11 |

Open rate = unique opened messages / sent messages.

Click rate = unique clicked messages / sent messages.

## Technologies & Skills

- Google BigQuery
- GoogleSQL
- Looker Studio (Data Studio)
- Common Table Expressions (CTEs)
- INNER JOIN and LEFT JOIN
- UNION ALL
- Window functions and DENSE_RANK()
- Data aggregation and transformation
- Data quality assessment
- SQL result validation
- Interactive dashboard development
- Business intelligence and customer segmentation

## Data Processing Workflow

1. Combine account, session and geographic information.
2. Identify duplicate email records and deduplicate message-level data.
3. Calculate account and email metrics separately.
4. Calculate email sending dates using date offsets.
5. Combine aggregated datasets using UNION ALL.
6. Calculate country-level totals and rankings using window functions.
7. Select countries ranked in the top 10 by account or email volume.
8. Visualise the resulting dataset in Looker Studio.

The final dataset contains 4,553 aggregated records.

## Data Quality & Validation

Data quality checks identified:

- 868,056 source email records.
- 866,605 unique sent message IDs.
- 1,433 repeated message IDs.
- 1,451 additional duplicate rows.
- Missing relationships between source tables.
- Email opening and clicking records without matching sent messages.

The refactored SQL query was validated against the original implementation using bidirectional EXCEPT DISTINCT comparisons.

| Validation metric | Result |
|---|---:|
| Original query rows | 4,553 |
| Refactored query rows | 4,553 |
| Records found only in the original result | 0 |
| Records found only in the refactored result | 0 |

The refactored query produced an equivalent final result for the tested dataset.

## Key Business Insights

### 1. Market Concentration

The United States was the largest market, accounting for approximately 58% of analysed email volume.

### 2. Email Sending Frequency

The three-day sending interval achieved the highest engagement:

- Open rate: 58.19%.
- Click rate: 11.17%.

However, this segment contained only 38 accounts, while daily sending represented approximately 98.56% of analysed email volume.

Recommendation: conduct a controlled A/B test before changing the sending frequency.

### 3. Account Verification

Verified accounts achieved a higher click rate than unverified accounts (3.95% vs. 0.97%).

Recommendation: investigate the relationship between verification and engagement before introducing changes to the verification process.

### 4. Subscription Status

82.9% of analysed accounts were subscribed, while 17.1% were unsubscribed.

Recommendation: investigate factors associated with unsubscription to identify opportunities for improving subscriber retention.

## Data Scope & Limitations

- Approximately 39% of unique source sent messages were excluded due to missing relationships between source tables, before country ranking filters were applied.
- The analysis covers 11 markets selected using two independent top-10 country rankings.
- Country rankings are calculated for the full reporting period.
- Opens and clicks are attributed to the corresponding email sending date.
- Segment sizes differ substantially, limiting direct comparisons.
- Subscription status is not a time-based unsubscribe rate.
- Observed relationships do not establish causality.
- The interactive dashboard depends on access to the original BigQuery data source. A static PDF and dashboard previews are provided as alternatives.

## Data Source

Educational e-commerce dataset provided by Mate Academy.

Source-level data is not included in this repository.

## Author

Daniel Opiela

Computer Science student specialising in Database Administration, developing skills in Data Analytics and Data Engineering.
