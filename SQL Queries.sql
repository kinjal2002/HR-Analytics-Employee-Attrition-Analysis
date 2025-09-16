CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

CREATE TABLE hr_analytics (
    Age INT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    DailyRate INT,
    Department VARCHAR(50),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(50),
    EmployeeCount INT,
    EmployeeNumber INT PRIMARY KEY,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(10),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(100),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(50),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(5),
    OverTime VARCHAR(5),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StandardHours INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);


-- 1. Total Employees
SELECT COUNT(*) AS TotalEmployees
FROM hr_analytics;

-- 2. Attrition Count
SELECT Attrition, COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY Attrition;

-- 3. Attrition by Department
SELECT Department, Attrition, COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY Department, Attrition
ORDER BY Department;

-- 4. Average Monthly Income by Job Role
SELECT JobRole, ROUND(AVG(MonthlyIncome), 2) AS AvgMonthlyIncome
FROM hr_analytics
GROUP BY JobRole
ORDER BY AvgMonthlyIncome DESC;

-- 5. Attrition by Gender
SELECT Gender, Attrition, COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY Gender, Attrition;

-- 6. Attrition by OverTime
SELECT OverTime, Attrition, COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY OverTime, Attrition;

-- 7. Average Years at Company by Attrition
SELECT Attrition, ROUND(AVG(YearsAtCompany), 2) AS AvgYearsAtCompany
FROM hr_analytics
GROUP BY Attrition;

-- 8. Education Field vs Attrition
SELECT EducationField, Attrition, COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY EducationField, Attrition
ORDER BY EmployeeCount DESC;

-- 9. Attrition by Age Group
SELECT 
  CASE 
    WHEN Age < 25 THEN 'Under 25'
    WHEN Age BETWEEN 25 AND 34 THEN '25-34'
    WHEN Age BETWEEN 35 AND 44 THEN '35-44'
    WHEN Age BETWEEN 45 AND 54 THEN '45-54'
    ELSE '55+' END AS AgeGroup,
  Attrition,
  COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY AgeGroup, Attrition
ORDER BY AgeGroup;

-- 10. Average Salary Hike by Performance Rating
SELECT PerformanceRating, ROUND(AVG(PercentSalaryHike), 2) AS AvgSalaryHike
FROM hr_analytics
GROUP BY PerformanceRating
ORDER BY PerformanceRating;

-- 11. Attrition by Marital Status
SELECT MaritalStatus, Attrition, COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY MaritalStatus, Attrition;

-- 12. Average Work-Life Balance by Department
SELECT Department, ROUND(AVG(WorkLifeBalance), 2) AS AvgWorkLifeBalance
FROM hr_analytics
GROUP BY Department
ORDER BY AvgWorkLifeBalance DESC;

-- 13. Top 5 Highest Paid Employees
SELECT EmployeeNumber, JobRole, MonthlyIncome
FROM hr_analytics
ORDER BY MonthlyIncome DESC
LIMIT 5;

-- 14. Average Training Times per Year by Department
SELECT Department, ROUND(AVG(TrainingTimesLastYear), 2) AS AvgTrainingTimes
FROM hr_analytics
GROUP BY Department
ORDER BY AvgTrainingTimes DESC;

-- 15. Attrition Rate by Job Role
SELECT JobRole,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS AttritionRate
FROM hr_analytics
GROUP BY JobRole
ORDER BY AttritionRate DESC;

-- 16. Average Years Since Last Promotion by Job Level
SELECT JobLevel, ROUND(AVG(YearsSinceLastPromotion), 2) AS AvgYearsSincePromotion
FROM hr_analytics
GROUP BY JobLevel
ORDER BY JobLevel;

-- 17. Attrition by Environment Satisfaction
SELECT EnvironmentSatisfaction, Attrition, COUNT(*) AS EmployeeCount
FROM hr_analytics
GROUP BY EnvironmentSatisfaction, Attrition
ORDER BY EnvironmentSatisfaction;

-- 18. Correlation Check - Monthly Income vs Years at Company
SELECT YearsAtCompany, ROUND(AVG(MonthlyIncome), 2) AS AvgMonthlyIncome
FROM hr_analytics
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;
