# Staten Island 311 Service Requests Analysis (2025)

![Dashboard](dashboard.png)

## Overview
Analysis of 134,324 NYC 311 service requests from Staten Island in 2025, covering complaint types, seasonal trends, request channels, and resolution times by agency. Built with Python, SQL, and Power BI.

## Key Findings
- **Parking leads:** Illegal Parking is the top complaint (13% of requests). Parking and vehicle complaints together are about a fifth of all requests.
- **Summer peak:** July is the busiest month, about 46% above February.
- **Digital first:** About 47% of requests come in online and about 58% through online or mobile.
- **Weekday pattern:** Weekdays average about 20% more requests than weekends. Tuesday is the busiest day.
- **Resolution times vary widely:** DOB's median resolution time is about 21 days, compared with about 1 hour for NYPD.

## Recommendations
1. Focus enforcement on parking and vehicle complaints.
2. Plan staffing for the May to August peak.
3. Set response targets for the slowest agencies (DOB, DPR, HPD).

## Tools
Python (pandas), SQL (SQLite, DB Browser), Power BI, Jupyter Notebook

## Process
1. **Clean (Python):** Parsed timestamps, removed 24 records where the close time was before the creation time, and created resolution time, month, and weekday fields. 134,324 records remained.
2. **Analyze (SQL):** Queries for top complaint types, median resolution time by agency, monthly trend, channel mix, and requests by weekday.
3. **Visualize (Power BI):** Dashboard with KPI cards and six charts.

## Files
- `311_cleaning.ipynb`: cleaning code
- `queries.sql`: SQL queries
- `311_dashboard.pbix` and PDF: dashboard
- `data/`: query result CSVs

## Data Source
NYC Open Data, "311 Service Requests from 2020 to Present," filtered to Staten Island, 2025. The raw file is not included because of its size.

## Notes
Resolution times are heavily skewed, so medians are used instead of averages. I used Claude as an AI assistant for setup, code review, and documentation, and I verified all outputs against the data myself.
