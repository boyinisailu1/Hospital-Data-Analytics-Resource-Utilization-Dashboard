-- Level 4 – Expert SQL analysis

-- Question 14. What is the month-over-month patient visit trend?

WITH Monthly_Visits AS (
    SELECT
        DATE_FORMAT(Visit_Date, '%Y-%m') AS Visit_Month,
        COUNT(*) AS Total_Visits
    FROM Patients_Visit
    GROUP BY DATE_FORMAT(Visit_Date, '%Y-%m')
),
Monthly_Comparison AS (
    SELECT
        Visit_Month,
        Total_Visits,
        LAG(Total_Visits) OVER (
            ORDER BY Visit_Month
        ) AS Previous_Month_Visits
    FROM Monthly_Visits
)
SELECT
    Visit_Month,
    Total_Visits,
    Previous_Month_Visits,
    Total_Visits - Previous_Month_Visits AS Visit_Change,
    ROUND(
        100.0 * (Total_Visits - Previous_Month_Visits) /
        NULLIF(Previous_Month_Visits, 0),
        2
    ) AS Growth_Percentage
FROM Monthly_Comparison
ORDER BY Visit_Month;



-- Question 15. Rank hospital departments based on patient visits.

WITH Department_Visits AS (
    SELECT
        Department,
        COUNT(*) AS Total_Visits
    FROM Patients_Visit
    GROUP BY Department
)
SELECT
    Department,
    Total_Visits,
    DENSE_RANK() OVER (
        ORDER BY Total_Visits DESC
    ) AS Department_Rank
FROM Department_Visits;


-- Question 16. What are the top 3 diseases in each department?

WITH Disease_Analysis AS (
    SELECT
        Department,
        Disease,
        COUNT(*) AS Total_Visits
    FROM Patients_Visit
    GROUP BY
        Department,
        Disease
),
Disease_Ranking AS (
    SELECT
        Department,
        Disease,
        Total_Visits,
        ROW_NUMBER() OVER (
            PARTITION BY Department
            ORDER BY Total_Visits DESC
        ) AS Disease_Rank
    FROM Disease_Analysis
)
SELECT
    Department,
    Disease,
    Total_Visits,
    Disease_Rank
FROM Disease_Ranking
WHERE Disease_Rank <= 3
ORDER BY
    Department,
    Disease_Rank;
