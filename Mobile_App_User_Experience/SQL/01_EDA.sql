CREATE DATABASE mobile_app_analysis;
USE mobile_app_analysis;

SELECT *
FROM mobile_app_users
LIMIT 10;

SELECT COUNT(*)
FROM mobile_app_users;

#Now we will do EDA
DESCRIBE mobile_app_users;

SELECT COUNT(DISTINCT user_id) AS unique_users
FROM mobile_app_users;

#checks missing values
SELECT
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN state IS NULL THEN 1 ELSE 0 END) AS missing_state,
    SUM(CASE WHEN device_type IS NULL THEN 1 ELSE 0 END) AS missing_device,
    SUM(CASE WHEN app_section IS NULL THEN 1 ELSE 0 END) AS missing_section,
    SUM(CASE WHEN experience_rating IS NULL THEN 1 ELSE 0 END) AS missing_rating,
    SUM(CASE WHEN feedback_tag IS NULL THEN 1 ELSE 0 END) AS missing_feedback,
    SUM(CASE WHEN session_duration_sec IS NULL THEN 1 ELSE 0 END) AS missing_duration,
    SUM(CASE WHEN is_crash IS NULL THEN 1 ELSE 0 END) AS missing_crash
FROM mobile_app_users;



# Count users in each state
SELECT state, COUNT(*) AS user_count
FROM mobile_app_users
GROUP BY state
ORDER BY user_count DESC;

# Count users by device type
SELECT device_type, COUNT(*) AS user_count
FROM mobile_app_users
GROUP BY device_type
ORDER BY user_count DESC;

# Count users in each app section
SELECT app_section, COUNT(*) AS user_count
FROM mobile_app_users
GROUP BY app_section
ORDER BY user_count DESC;

# Count each feedback tag
SELECT feedback_tag, COUNT(*) AS user_count
FROM mobile_app_users
GROUP BY feedback_tag
ORDER BY user_count DESC

# Calculate average, minimum, maximum and standard deviation of ratings
SELECT
 AVG(experience_rating) AS average_rating,
 MIN(experience_rating) AS minimum_rating,
 MAX(experience_rating) AS maximum_rating,
 STDDEV_POP(experience_rating) AS rating_std_dev
FROM mobile_app_users;

# Calculate average, minimum, maximum and standard deviation of session duration
SELECT
 AVG(session_duration_sec) AS average_session_duration,
 MIN(session_duration_sec) AS minimum_session_duration,
 MAX(session_duration_sec) AS maximum_session_duration,
 STDDEV_POP(session_duration_sec) AS session_duration_std_dev
FROM mobile_app_users;

# Show the distribution of experience ratings from 1 to 5
SELECT experience_rating, COUNT(*) AS user_count
FROM mobile_app_users
GROUP BY experience_rating
ORDER BY experience_rating;

# Count crash and no-crash records and calculate their percentages
SELECT
 is_crash,
 COUNT(*) AS user_count,
 ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM mobile_app_users), 2) AS percentage
FROM mobile_app_users
GROUP BY is_crash
ORDER BY is_crash;

#PHASE 4 — BUSINESS ANALYSIS
# Q1: Find the highest- and lowest-rated app sections
SELECT
 app_section,
 ROUND(AVG(experience_rating), 3) AS average_rating,
 COUNT(*) AS total_users
FROM mobile_app_users
GROUP BY app_section
ORDER BY average_rating DESC;

# Q2: Compare average experience ratings across device types
SELECT
 device_type,
 ROUND(AVG(experience_rating), 3) AS average_rating,
 COUNT(*) AS total_users
FROM mobile_app_users
GROUP BY device_type
ORDER BY average_rating DESC;

# Q3: Compare ratings and low-rating percentages for crash vs no-crash users
SELECT
 CASE WHEN is_crash = 1 THEN 'Crash' ELSE 'No Crash' END AS crash_status,
 COUNT(*) AS total_users,
 ROUND(AVG(experience_rating), 3) AS average_rating,
 SUM(CASE WHEN experience_rating <= 2 THEN 1 ELSE 0 END) AS low_rating_users,
 ROUND(
 SUM(CASE WHEN experience_rating <= 2 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
 2
 ) AS low_rating_percentage
FROM mobile_app_users
GROUP BY is_crash
ORDER BY is_crash;

# Q4: Find user satisfaction by state; satisfied means rating 4 or 5
SELECT
 state,
 COUNT(*) AS total_users,
 ROUND(AVG(experience_rating), 3) AS average_rating,
 SUM(CASE WHEN experience_rating >= 4 THEN 1 ELSE 0 END) AS satisfied_users,
 ROUND(
 SUM(CASE WHEN experience_rating >= 4 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
 2
 ) AS satisfied_user_percentage
FROM mobile_app_users
GROUP BY state
ORDER BY average_rating DESC;

# Q5: Compare average ratings and high/low ratings for each feedback tag
SELECT
 feedback_tag,
 COUNT(*) AS total_users,
 ROUND(AVG(experience_rating), 3) AS average_rating,
 SUM(CASE WHEN experience_rating >= 4 THEN 1 ELSE 0 END) AS high_rating_users,
 SUM(CASE WHEN experience_rating <= 2 THEN 1 ELSE 0 END) AS low_rating_users
FROM mobile_app_users
GROUP BY feedback_tag
ORDER BY average_rating DESC;

# Q6: Compare average session duration by app section and device type
SELECT
 app_section,
 device_type,
 COUNT(*) AS total_sessions,
 ROUND(AVG(session_duration_sec), 2) AS average_session_duration_sec
FROM mobile_app_users
GROUP BY app_section, device_type
ORDER BY app_section, average_session_duration_sec DESC;

# Dashboard KPI: Calculate overall users, rating, session duration, crashes and satisfaction
SELECT
 COUNT(*) AS total_users,
 ROUND(AVG(experience_rating), 3) AS overall_average_rating,
 ROUND(AVG(session_duration_sec), 2) AS average_session_duration_sec,
 SUM(is_crash) AS total_crashes,
 ROUND(AVG(is_crash) * 100, 2) AS crash_percentage,
 SUM(CASE WHEN experience_rating >= 4 THEN 1 ELSE 0 END) AS satisfied_users,
 ROUND(
 SUM(CASE WHEN experience_rating >= 4 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
 2
 ) AS satisfied_user_percentage
FROM mobile_app_users;

# Dashboard chart: Average rating by app section
SELECT
 app_section,
 ROUND(AVG(experience_rating), 3) AS average_rating,
 COUNT(*) AS total_users
FROM mobile_app_users
GROUP BY app_section
ORDER BY average_rating DESC;

# Dashboard chart: Regional ratings and crash percentage by state
SELECT
 state,
 ROUND(AVG(experience_rating), 3) AS average_rating,
 COUNT(*) AS total_users,
 ROUND(AVG(is_crash) * 100, 2) AS crash_percentage
FROM mobile_app_users
GROUP BY state
ORDER BY average_rating DESC;

# Dashboard chart: Share of users who experienced a crash vs no crash
SELECT
 is_crash,
 COUNT(*) AS total_users,
 ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM mobile_app_users), 2) AS user_percentage
FROM mobile_app_users
GROUP BY is_crash;