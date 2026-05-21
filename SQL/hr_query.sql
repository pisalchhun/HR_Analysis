Select * FROM Employee

--Total Employee
SELECT COUNT(*) AS Total_Employees
FROM Employee

--Active Employee
SELECT COUNT(*) AS ActiveEmployees
FROM Employee
WHERE Attrition = '0';

--Attrition Count
SELECT COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = '1';

--Attrition Rate
SELECT CAST(100.0 * SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END)/ COUNT(*) AS DECIMAL(5,2)) AS Attrition_Rate
FROM Employee;

--Avg Salary
SELECT AVG(Salary) AS Avg_Salary
FROM Employee;

--Employee by Department
SELECT Department,
       COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department
ORDER BY Employee_Count DESC

--Employee by State
SELECT State,
       COUNT(*) AS Employee_Count
FROM Employee
GROUP BY State

--Attrition by Department
SELECT Department,
       COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = '1'
GROUP BY Department

--Attrition by Gender
SELECT Gender,
       COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Gender

--Business Travel vs Attrition
SELECT BusinessTravel,
       COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = 0
GROUP BY BusinessTravel;

SELECT Age,
       COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = 1
GROUP BY Age;


--Employee by Edu
SELECT el.EducationLevel,
       COUNT(*) AS EmployeeCount
FROM Employee e
JOIN EducationLevel el
ON e.Education = el.EducationLevelID
GROUP BY el.EducationLevel

--Salary by Job Role
SELECT JobRole,
       AVG(Salary) AS Avg_Salary
FROM Employee
GROUP BY JobRole
ORDER BY Avg_Salary DESC

--Employees by Marital Status
SELECT MaritalStatus,
       COUNT(*) AS Employee_Count
FROM Employee
GROUP BY MaritalStatus

--Ethnicity Distribution
SELECT Ethnicity,
       COUNT(*) AS EmployeeCount
FROM Employee
GROUP BY Ethnicity


--Average Manager Rating
SELECT ROUND(AVG(CAST(ManagerRating AS FLOAT)),2) AS Avg_ManagerRating
FROM PerformanceRating

--Average Self Rating
SELECT ROUND(AVG(CAST(SelfRating AS FLOAT)), 2) AS AvgSelfRating
FROM PerformanceRating;

--Job Satisfaction Level
SELECT sl.SatisfactionLevel AS Satisfaction_Level,
       COUNT(*) AS Employee_Count
FROM PerformanceRating pr
JOIN SatisfiedLevel sl
ON pr.JobSatisfaction = sl.SatisfactionID
GROUP BY sl.SatisfactionLevel;

--Environment Satisfaction
SELECT sl.SatisfactionLevel AS Satisfaction_Level,
       COUNT(*) AS Employee_Count
FROM PerformanceRating pr
JOIN SatisfiedLevel sl
ON pr.EnvironmentSatisfaction = sl.SatisfactionID
GROUP BY sl.SatisfactionLevel

--Work Life Balance
SELECT rl.RatingLevel AS Rating_Level,
       COUNT(*) AS Employee_Count
FROM PerformanceRating pr
JOIN RatingLevel rl
ON pr.WorkLifeBalance = rl.RatingID
GROUP BY rl.RatingLevel

--Performance
SELECT 
    YEAR(ReviewDate) AS Review_Year,
    AVG(ManagerRating) AS Avg_ManagerRating
FROM PerformanceRating
GROUP BY YEAR(ReviewDate)
ORDER BY Review_Year;

--Attrition by Job Role
SELECT JobRole,
       COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = '1'
GROUP BY JobRole
ORDER BY Attrition_Count DESC;

--Attrition by Overtime
SELECT OverTime,
       COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = '1'
GROUP BY OverTime;

--Attrition by Salary range
SELECT 
    CASE 
        WHEN Salary < 30000 THEN 'Low Salary'
        WHEN Salary BETWEEN 30000 AND 80000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS Salary_Range,
    COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = '1'
GROUP BY 
    CASE 
        WHEN Salary < 30000 THEN 'Low Salary'
        WHEN Salary BETWEEN 30000 AND 80000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END

--Attrition by Years
SELECT YearsAtCompany,
       COUNT(*) AS Attrition_Count
FROM Employee
WHERE Attrition = '1'
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;