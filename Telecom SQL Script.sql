select *
from telecom_customers;


-- Calculated overall churn rate by aggregating binary churn indicators and dividing by total customer count 
SELECT 
    ROUND(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_percentage
FROM telecom_customers;


-- Quantified churn rate analysis by contract type using Group by to identify high risk client categories 
SELECT 
    Contract_Type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telecom_customers
GROUP BY Contract_Type;


-- Joined customer and complaints databases to asses whether  complaint frequency correlates with churn behavior
SELECT 
    Churn,
    COUNT(tc.Complaint_ID) AS total_complaints
FROM telecom_customers c
LEFT JOIN telecom_complaints tc
    ON c.Customer_ID = tc.Customer_ID
GROUP BY Churn;

SELECT 
    tc.Customer_ID,
    COUNT(tc.Complaint_ID) AS complaint_count
FROM telecom_complaints as tc
GROUP BY tc.Customer_ID
ORDER BY complaint_count DESC;

SELECT 
    Region,
    AVG(`[Avg_Drop_Rate (%)]`) AS average_drop_rate
FROM telecom_network_performance
GROUP BY Region
ORDER BY average_drop_rate DESC;


SELECT 
    Complaint_Type,
    AVG(Resolution_Time_Days) AS avg_resolution_time
FROM telecom_complaints
GROUP BY Complaint_Type
ORDER BY avg_resolution_time DESC;

SELECT 
    c.Churn,
    AVG(u.Data_GB) AS avg_data_usage
FROM telecom_customers c
JOIN telecom_usage_log u
    ON c.Customer_ID = u.Customer_ID
GROUP BY c.Churn;




SELECT 
    Region,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*), 
    2) AS churn_rate_percentage
FROM telecom_customers
GROUP BY Region
ORDER BY churn_rate_percentage DESC;






