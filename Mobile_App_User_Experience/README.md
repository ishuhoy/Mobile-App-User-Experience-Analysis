# Mobile App User Experience Analysis

An end-to-end data analytics project exploring mobile app user
experience using **Python, SQL, and Tableau Public**.

## Project Overview

The goal of this project is to analyse user experience data and identify
patterns across app sections, device types, crash status, feedback tags,
session duration, and states. The analysis is intended to turn raw data
into findings that can help a product team identify areas for further
investigation and improvement.

## Business Questions

This project explores the following questions:

1.  Which app sections have the highest and lowest average experience
    ratings?
2.  How do average ratings differ between Android and iOS users?
3.  Are crash records associated with lower experience ratings?
4.  Which state has the highest average user satisfaction?
5.  Which feedback tags are associated with higher or lower ratings?
6.  How does average session duration vary by app section and device
    type?
7.  What key metrics and patterns should be presented in a dashboard?

## Tools and Technologies

-   **Python -- Pandas:** data inspection, cleaning, validation, and
    exploratory data analysis.
-   **MySQL -- MySQL Workbench:** SQL-based exploration, aggregation,
    and business analysis.
-   **Tableau Public:** interactive dashboard and visual presentation of
    findings.
-   **Google Colab:** running the Python notebook.

## Project Structure

Mobile-App-User-Experience-Analysis/
│
├── Dataset/
│   └── cleaned_data.csv
│
├── Python/
│   └── Data_Cleaning.ipynb
│
├── SQL/
│   └── Mobile_App_Analysis.sql
│
├── Key_Findings.md
│
└── README.md



## Workflow

### 1. Python -- Data Cleaning and EDA

The dataset was inspected and cleaned using Pandas in Google Colab. The
checks included:

-   Reviewing the dataset structure and data types.
-   Checking missing values and duplicate records.
-   Checking duplicate user IDs.
-   Validating experience ratings, session duration, and crash indicator
    values.
-   Exploring numerical and categorical columns.
-   Exporting the cleaned dataset for SQL analysis.

### 2. SQL -- Data Exploration and Business Analysis

The cleaned data was analysed in MySQL Workbench. The SQL script
contains queries for:

-   Record counts and data-quality checks.
-   Category distributions and rating distributions.
-   Average ratings by app section and device type.
-   Rating comparisons by crash status.
-   State-wise and feedback-tag analysis.
-   Session-duration analysis by app section and device type.
-   KPI outputs to support dashboard reporting.

### 3. Tableau Public -- Dashboard

An interactive dashboard is being developed to present key
user-experience metrics and comparisons.


## Key Findings

The analysis produced the following results:

-   **App sections:** Notifications had the highest average rating
    (3.049), while Profile had the lowest (2.954).
-   **Device types:** Android's average rating was 3.028 compared with
    2.974 for iOS.
-   **Crash analysis:** The crash rate was 9.44%. Crash records had a
    43.01% low-rating share, compared with 39.53% for records without a
    crash. This is an association, not proof of causation.
-   **States:** Karnataka had the highest average rating (3.064), while
    Tamil Nadu had the lowest (2.921).
-   **Feedback tags:** Great UI had the highest average rating (3.075);
    Feature-Rich had the lowest (2.924).
-   **Session duration:** Settings had the longest average duration
    (313.56 seconds), while Home had the shortest (301.68 seconds).
    Settings on Android had the longest average duration among the
    section-device combinations (319.91 seconds).

More detailed results and business recommendations are available in
[`Mobile_App_User_Experience/Key_Findings_Complete.md`](Key_Findings.md).

## Business Recommendations

Based on the observed patterns:

1.  Investigate crash-related feedback and technical issues.
2.  Review the Profile and Search experiences for possible usability
    improvements.
3.  Examine slow-loading feedback and app response times.
4.  Compare Android and iOS experiences at the app-section level.
5.  Review state-level ratings together with the number of records from
    each state.
6.  Interpret longer sessions alongside ratings and feedback; longer
    duration does not automatically mean a better experience.

## Limitations

-   The analysis describes patterns in the available dataset; it does
    not establish cause and effect.
-   Small differences in average ratings should not be overstated.
-   Session duration can indicate engagement or difficulty completing a
    task, so it should be interpreted with other measures.
-   Findings reflect this dataset and may not represent all users of the
    app.

## Author

**Ishaan Chahar**

