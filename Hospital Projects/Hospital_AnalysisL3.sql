-- Level 3 – Advanced business analysis

-- Question 10. Which severity category has the highest average length of stay?

SELECT severity,
COUNT(*) as total_visits,
ROUND(AVG(Length_of_Stay),2) AS Avg_Stay
FROM patients_visit
group by severity
order by Avg_Stay DESC;


-- Question 11. Which departments have the highest oxygen demand?
	
SELECT Department,
COUNT(*) AS Total_visits,
SUM(OxygenUnitsUsed) AS Total_Oxygen_Units,
ROUND(AVG(OxygenUnitsUsed),2) AS Avg_Oxygen_Units
FROM patients_visit
WHERE Oxygen_Required = 'yes'
group by Department
order by Total_Oxygen_Units DESC;



-- Question 12. What is the reported bed occupancy percentage?

SELECT
COUNT(BedsOccupied) AS TotalVisits,
SUM(TotalBedsAvailable) AS avalilableBeds,
    ROUND(
        AVG(
            BedsOccupied * 100.0 /
            NULLIF(TotalBedsAvailable, 0)
        ),
        2
    ) AS Avg_Reported_Bed_Occupancy_Percentage
FROM Patients_Visit;



-- Question 13. Which departments have the highest readmission rates?

SELECT
    Department,
    COUNT(*) AS Total_Visits,

    SUM(
        CASE
            WHEN ReadmissionWithin30Days = 'Yes'
            THEN 1 ELSE 0
        END
    ) AS Readmitted_Visits,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN ReadmissionWithin30Days = 'Yes'
                THEN 1 ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate

FROM Patients_Visit
GROUP BY Department
ORDER BY Readmission_Rate DESC;



