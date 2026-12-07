
-- =====================================================
-- PROJECT: TELECOM CUSTOMER CHURN ANALYSIS
-- DATABASE: telecom_project
-- TOOL: MySQL
-- DESCRIPTION: SQL-based analysis of customer churn,
--              customer behavior and business patterns.
-- =====================================================

CREATE DATABASE telecom_project;
USE telecom_project;

-- -----------------------------------------------------
-- TASK 1: Count Total Customers
-- -----------------------------------------------------

SELECT COUNT(*) AS Total_Customers
FROM telecom_churn;

-- =====================================================
-- PROJECT: TELECOM CUSTOMER CHURN ANALYSIS
-- DATABASE: telecom_project
-- TOOL: MySQL
-- DESCRIPTION: SQL-based analysis of customer churn,
--              customer behavior and business patterns.
-- =====================================================

CREATE DATABASE telecom_project;
USE telecom_project;

-- -----------------------------------------------------
-- TASK 1: Count Total Customers
-- -----------------------------------------------------

SELECT COUNT(*) AS Total_Customers
FROM telecom_churn;


-- -----------------------------------------------------
-- TASK 2: Calculate Overall Churn Rate
-- -----------------------------------------------------

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Churn_Rate_Percentage
FROM telecom_churn;


-- -----------------------------------------------------
-- TASK 3: Calculate Average Monthly Charges
-- -----------------------------------------------------

SELECT
    ROUND(AVG(MonthlyCharges), 2)
    AS Average_Monthly_Charges
FROM telecom_churn;


-- -----------------------------------------------------
-- TASK 4: Find Top 10 Customers with Highest Monthly Bills
-- -----------------------------------------------------

SELECT
    customerID,
    MonthlyCharges
FROM telecom_churn
ORDER BY MonthlyCharges DESC
LIMIT 10;


-- -----------------------------------------------------
-- TASK 5: Analyze Churn by Contract Type
-- -----------------------------------------------------

SELECT
    Contract,
    Churn,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY Contract, Churn
ORDER BY Contract;


-- -----------------------------------------------------
-- TASK 6: Analyze Customer Count by Internet Service
-- -----------------------------------------------------

SELECT
    InternetService,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY InternetService
ORDER BY Total_Customers DESC;


-- -----------------------------------------------------
-- TASK 7: Analyze Payment Method Distribution
-- -----------------------------------------------------

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY PaymentMethod
ORDER BY Total_Customers DESC;


-- -----------------------------------------------------
-- TASK 8: Rank Customers Based on Monthly Charges
-- -----------------------------------------------------

SELECT
    customerID,
    MonthlyCharges,
    RANK() OVER (
        ORDER BY MonthlyCharges DESC
    ) AS Customer_Rank
FROM telecom_churn;


-- -----------------------------------------------------
-- TASK 9: Perform Tenure-wise Churn Analysis
-- -----------------------------------------------------

SELECT
    tenure,
    Churn,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY tenure, Churn
ORDER BY tenure;


-- -----------------------------------------------------
-- TASK 10: Calculate Average Tenure by Contract Type
-- -----------------------------------------------------

SELECT
    Contract,
    ROUND(AVG(tenure), 2) AS Average_Tenure
FROM telecom_churn
GROUP BY Contract
ORDER BY Average_Tenure DESC;

-- -----------------------------------------------------
-- TASK 2: Calculate Overall Churn Rate
-- -----------------------------------------------------

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Churn_Rate_Percentage
FROM telecom_churn;


-- -----------------------------------------------------
-- TASK 3: Calculate Average Monthly Charges
-- -----------------------------------------------------

SELECT
    ROUND(AVG(MonthlyCharges), 2)
    AS Average_Monthly_Charges
FROM telecom_churn;


-- -----------------------------------------------------
-- TASK 4: Find Top 10 Customers with Highest Monthly Bills
-- -----------------------------------------------------

SELECT
    customerID,
    MonthlyCharges
FROM telecom_churn
ORDER BY MonthlyCharges DESC
LIMIT 10;


-- -----------------------------------------------------
-- TASK 5: Analyze Churn by Contract Type
-- -----------------------------------------------------

SELECT
    Contract,
    Churn,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY Contract, Churn
ORDER BY Contract;


-- -----------------------------------------------------
-- TASK 6: Analyze Customer Count by Internet Service
-- -----------------------------------------------------

SELECT
    InternetService,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY InternetService
ORDER BY Total_Customers DESC;


-- -----------------------------------------------------
-- TASK 7: Analyze Payment Method Distribution
-- -----------------------------------------------------

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY PaymentMethod
ORDER BY Total_Customers DESC;


-- -----------------------------------------------------
-- TASK 8: Rank Customers Based on Monthly Charges
-- -----------------------------------------------------

SELECT
    customerID,
    MonthlyCharges,
    RANK() OVER (
        ORDER BY MonthlyCharges DESC
    ) AS Customer_Rank
FROM telecom_churn;


-- -----------------------------------------------------
-- TASK 9: Perform Tenure-wise Churn Analysis
-- -----------------------------------------------------

SELECT
    tenure,
    Churn,
    COUNT(*) AS Total_Customers
FROM telecom_churn
GROUP BY tenure, Churn
ORDER BY tenure;


-- -----------------------------------------------------
-- TASK 10: Calculate Average Tenure by Contract Type
-- -----------------------------------------------------

SELECT
    Contract,
    ROUND(AVG(tenure), 2) AS Average_Tenure
FROM telecom_churn
GROUP BY Contract
ORDER BY Average_Tenure DESC;
