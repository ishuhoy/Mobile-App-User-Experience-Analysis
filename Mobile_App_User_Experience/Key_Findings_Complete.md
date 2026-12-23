# Key Findings -- Mobile App User Experience Analysis

**Tools:** Python (Pandas), MySQL Workbench, Tableau Public\
**Dataset size:** 5,000 records and 8 columns

## 1. Project Overview

This project analyses mobile app user experience using ratings, app
sections, device types, crash information, user feedback, session
duration, and state-level data.

The analysis aims to identify experience patterns and areas where the
app experience may be improved.

## 2. Dataset Quality Summary

  Check                                Result
  ------------------------- -----------------
  Total records                         5,000
  Total columns                             8
  Missing values                            0
  Duplicate rows                            0
  Duplicate user IDs                        0
  Experience rating range                1--5
  Session duration range      10--600 seconds

All eight columns were checked for missing values. No missing values,
duplicate rows, or duplicate user IDs were found in the cleaned file.

## 3. App Section Analysis

  App section       Average experience rating
  --------------- ---------------------------
  Notifications                         3.049
  Home                                  3.026
  Settings                              3.002
  Search                                2.976
  Profile                               2.954

**Finding:** Notifications had the highest average rating (3.049), while
Profile had the lowest (2.954). The difference is modest, so ratings
were broadly similar across sections.

## 4. Device Analysis

  Device type     Average experience rating
  ------------- ---------------------------
  Android                             3.028
  iOS                                 2.974

**Finding:** Android's average rating was approximately 0.054 points
higher than iOS's. This is a small difference and should not be
overstated.

## 5. Crash Analysis

  -----------------------------------------------------------------------
  Crash status              Records     Average rating   Low-rating share
                                                            (rating 1--2)
  -------------- ------------------ ------------------ ------------------
  No Crash                    4,528              3.004             39.53%

  Crash                         472              2.972             43.01%
  -----------------------------------------------------------------------

-   Crash records: **472**
-   Crash rate: **9.44%**

**Finding:** Records with a crash had a slightly lower average rating
and a higher proportion of low ratings than records without a crash.
This is an observed association; it does not prove that crashes caused
lower ratings.

## 6. State-wise Analysis

  State             Average experience rating
  --------------- ---------------------------
  Karnataka                             3.064
  Uttar Pradesh                         3.045
  Delhi                                 2.992
  Maharashtra                           2.985
  Tamil Nadu                            2.921

**Finding:** Karnataka had the highest average rating (3.064), while
Tamil Nadu had the lowest (2.921). State averages should be considered
alongside the number of records from each state.

## 7. Feedback Tag Analysis

  Feedback tag     Average experience rating
  -------------- ---------------------------
  Great UI                             3.075
  Confusing                            3.070
  Helpful                              3.010
  Buggy                                2.998
  Crash                                2.995
  Easy to Use                          2.985
  Slow Loading                         2.951
  Feature-Rich                         2.924

**Finding:** Great UI had the highest average rating (3.075), while
Feature-Rich had the lowest (2.924). These averages describe the ratings
associated with each tag; they do not establish why users gave those
ratings.

## 8. Session Duration Analysis

### Average session duration by app section

  App section       Records   Average duration
  --------------- --------- ------------------
  Settings            1,044         313.56 sec
  Profile               998         310.85 sec
  Notifications         946         307.62 sec
  Search                975         303.19 sec
  Home                1,037         301.68 sec

**Finding:** Settings had the longest average session duration (313.56
seconds), while Home had the shortest (301.68 seconds). The difference
between these averages was approximately 11.88 seconds.

### Average session duration by device type

  Device type     Records   Average duration
  ------------- --------- ------------------
  Android           2,494         309.39 sec
  iOS               2,506         305.43 sec

**Finding:** Average session duration was approximately 3.96 seconds
longer on Android than on iOS.

### Average session duration by app section and device

  App section     Device      Records   Average duration
  --------------- --------- --------- ------------------
  Home            iOS             505         305.64 sec
  Home            Android         532         297.91 sec
  Notifications   iOS             483         310.39 sec
  Notifications   Android         463         304.73 sec
  Profile         Android         494         316.46 sec
  Profile         iOS             504         305.36 sec
  Search          Android         481         307.85 sec
  Search          iOS             494         298.65 sec
  Settings        Android         524         319.91 sec
  Settings        iOS             520         307.15 sec

**Finding:** Settings on Android had the longest average duration in the
section-device comparison (319.91 seconds). Home on Android had the
shortest (297.91 seconds). Longer session duration does not
automatically mean a better experience; it may reflect engagement or
difficulty completing a task.

## 9. Business Recommendations

1.  **Investigate crash-related feedback:** Review crash reports and
    technical issues because crash records show a higher share of low
    ratings.
2.  **Review lower-rated sections:** Examine the Profile and Search
    experiences to identify potential usability improvements.
3.  **Investigate performance feedback:** Review feedback tagged Slow
    Loading and check app response times.
4.  **Compare device experiences:** Investigate differences between
    Android and iOS at the app-section level before making
    platform-specific changes.
5.  **Review regional patterns:** Examine state-level ratings alongside
    record counts before deciding whether regional improvements are
    needed.
6.  **Interpret session duration carefully:** Combine duration with
    ratings and feedback to distinguish positive engagement from
    possible user friction.

## 10. Conclusion

The analysis describes mobile app experience across app sections,
devices, crash status, states, feedback tags, and session duration.
Notifications had the highest average section rating, Karnataka had the
highest state average, and crash records had a slightly higher share of
low ratings. Settings had the longest average session duration, while
Home had the shortest. These findings can help a product team decide
where to investigate further and prioritise potential user-experience
improvements.

------------------------------------------------------------------------

