CREATE DATABASE Hospital_Analytics;

USE Hospital_Analytics;


USE Hospital_Analytics;

DROP TABLE IF EXISTS Patients_Visit;

CREATE TABLE Patients_Visit (
    Patient_ID VARCHAR(20) PRIMARY KEY,
    Visit_Date DATE,
    Age INT,
    Gender VARCHAR(20),
    Disease VARCHAR(100),
    Severity VARCHAR(20),
    Admission_Type VARCHAR(30),
    Length_of_Stay INT,
    Bed_Required VARCHAR(10),
    ICU_Required VARCHAR(10),
    Oxygen_Required VARCHAR(10),
    VentilatorRequired VARCHAR(20) NULL,
    TotalBedsAvailable INT,
    BedsOccupied INT,
    ICUBedsAvailable INT,
    ICUBedsOccupied INT,
    OxygenUnitsUsed INT,
    Month INT,
    Season VARCHAR(20),
    Day_of_Week VARCHAR(20),
    Department VARCHAR(100),
    ReadmissionWithin30Days VARCHAR(10),
    VentilatorRequired_Original INT,
    Data_Quality_Review_Required TINYINT
);


-- What is the total number of patient visits?

SELECT COUNT(Patient_ID) AS Total_Records
FROM Patients_Visit;

SELECT *
FROM Patients_Visit
LIMIT 10;


-- How many patients belong to each gender?

SELECT
    Gender,
    COUNT(*) AS Total_Patients
FROM Patients_Visit
GROUP BY Gender
ORDER BY Total_Patients DESC;



-- Which diseases have the highest patient visits?

-- Senario: Helps hospitals understand disease patterns and plan department resources.

SELECT Disease, COUNT(*) Total_Visits
FROM Patients_Visit
GROUP BY Disease 
order by Total_Visits DESC
LIMIT 10;
-- Helps hospitals understand disease patterns and plan department resources.



-- Which departments handle the highest number of patients?


SELECT Department,
COUNT(*) AS Highest_Patient
FROM Patients_Visit
GROUP BY Department
order by Highest_Patient DESC;


-- Level 2 – Intermediate hospital analysis

-- Question 5. What is the average length of stay for each department?

SELECT Department, ROUND(AVG(Length_of_Stay),1) AS Average_Stay
FROM Patients_Visit
group by Department
order by Average_Stay DESC;


-- Question 6. Which age group has the highest patient visits?

SELECT 
CASE 
	WHEN Age < 18 THEN "Childern < 18"
    WHEN Age BETWEEN 18 AND 35 THEN "Young Aduilt [18-35]"
    WHEN Age BETWEEN 35 AND 55 THEN "Middle Aged [35-55]"
    WHEN Age BETWEEN 55 AND 75 THEN "Senoir Adults [55-75]"
    ELSE "Elderly Aged >75"
    END AS Age_Group,
    COUNT(*) AS Total_Visits
    FROM Patients_Visit
    GROUP BY Age_Group
    order by Total_Visits DESC;
    
    
    select * FROM Patients_Visit;
    
    
    
--     Question 7. How many emergency, inpatient and OPD visits occur each month? ===== Business value: Helps plan monthly staffing and operational resources.

SELECT MONTH(Visit_Date) AS Month_Visits,
Admission_Type,
COUNT(*) AS Total_Visits
FROM Patients_Visit
GROUP BY  MONTH(Visit_Date),
Admission_Type
order by Month_Visits, Total_Visits DESC;



-- 	Question 8. What percentage of patients require ICU admission?

SELECT 				-- Business value: Helps management understand ICU demand and capacity planning.
SUM(
	CASE
		WHEN ICU_Required = "Yes" THEN 1
        ELSE 0
        END
        ) AS ICU_Required_Count,
        
        ROUND(
        100.00 * SUM(
			CASE
				WHEN ICU_Required = 'Yes' THEN 1
                ELSE 0
                END
                )/ NULLIF(COUNT(*), 0),2) AS ICU_Requirement_Percentage
                FROM Patients_Visit;
                
        
        
-- Question 9. What is the 30-day patient readmission rate?


SELECT COUNT(*) AS Total_Visits,

SUM(
	CASE
		WHEN ReadmissionWithin30Days = 'Yes' THEN 1 ELSE 0
        END) AS Readmitted_Visits,
        
        ROUND(
        100.00 * SUM(
					CASE 
						WHEN ReadmissionWithin30Days = 'Yes' THEN 1 ELSE 0 
                        END) / NULLIF(COUNT(*),0),2) AS Readmission_Rate
FROM Patients_Visit;



SELECT COUNT(*) AS Totall_Visits,

SUM( CASE
		WHEN ReadmissionWithin30Days = 'Yes' THEN 1 ELSE 0
        END) AS Total_Readmited,
        
        ROUND( 
        100.00 * SUM(
        CASE 
			WHEN ReadmissionWithin30Days = 'Yes' THEN 1 ELSE 0
            END)/ NULLIF(COUNT(*),0),2) AS Rate_Readmited
            FROM Patients_Visit;
            
            
            