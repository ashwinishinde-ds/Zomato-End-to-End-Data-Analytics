-- ------------------------------- CREATE DATABASE ZOMATO ---------------------------------
CREATE DATABASE IF NOT EXISTS zomato;
USE zomato;

-- ----------------------------  Q1. Build a Country Mapping Table ----------------------------

SELECT * FROM country;

-- Join Data and Country Tables

SELECT d.RestaurantName, d.City, c.CountryName
FROM data d
JOIN country c
ON d.CountryCode = c.CountryID;

-- --------------------------- Q2. Build a Calendar Table using Datekey -----------------------------------------------

CREATE TABLE calendar AS
SELECT DISTINCT DATE(Datekey_Opening) AS Datekey
FROM data
WHERE Datekey_Opening IS NOT NULL;

-- Add Required Calendar Columns

ALTER TABLE calendar
ADD Year INT,
ADD Monthno INT,
ADD Monthfullname VARCHAR(20),
ADD Quarter VARCHAR(5),
ADD YearMonth VARCHAR(20),
ADD Weekdayno INT,
ADD Weekdayname VARCHAR(20),
ADD FinancialMonth VARCHAR(5),
ADD FinancialQuarter VARCHAR(5);

-- Calculate Calendar Column Values

SET SQL_SAFE_UPDATES = 0;

UPDATE calendar
SET Year = YEAR(Datekey),
    Monthno = MONTH(Datekey),
    Monthfullname = MONTHNAME(Datekey),
    Quarter = CONCAT('Q', QUARTER(Datekey)),
    YearMonth = DATE_FORMAT(Datekey, '%Y-%b'),
    Weekdayno = WEEKDAY(Datekey) + 1,
    Weekdayname = DAYNAME(Datekey),
    FinancialMonth = CONCAT('FM', MOD(MONTH(Datekey)+8,12)+1),
    FinancialQuarter = CONCAT('FQ', CEIL((MOD(MONTH(Datekey)+8,12)+1)/3));

-- Display Calendar Table
SET SQL_SAFE_UPDATES = 1;

SELECT * FROM calendar;

-- ------------------------- Q3. Find the Number of Restaurants Based on City and Country --------------------------------

SELECT c.CountryName, d.City,
COUNT(*) AS TotalRestaurants
FROM data d
JOIN country c
ON d.CountryCode = c.CountryID
GROUP BY c.CountryName, d.City
ORDER BY TotalRestaurants DESC;

-- ------------------------- Q4. Number of Restaurants Opening Based on Year, Quarter and Month ------------------------------------

-- A. Year-wise Restaurant Openings

SELECT YEAR(Datekey_Opening) AS Year,
COUNT(*) AS TotalRestaurants
FROM data
GROUP BY Year
ORDER BY Year;

-- B. Quarter-wise Restaurant Openings

SELECT QUARTER(Datekey_Opening) AS Quarter,
COUNT(*) AS TotalRestaurants
FROM data
GROUP BY Quarter
ORDER BY Quarter;

-- C. Month-wise Restaurant Openings

SELECT MONTH(Datekey_Opening) AS MonthNo,
MONTHNAME(Datekey_Opening) AS MonthName,
COUNT(*) AS TotalRestaurants
FROM data
GROUP BY MonthNo, MonthName
ORDER BY MonthNo;

-- ------------------- Q5. Count of Restaurants Based on Average Ratings --------------------------------------------

SELECT Rating, COUNT(*) AS TotalRestaurants
FROM data
GROUP BY Rating
ORDER BY Rating;

-- Restaurant Count Based on Rating Category

SELECT `Rating Category`,
COUNT(*) AS TotalRestaurants
FROM data
GROUP BY `Rating Category`
ORDER BY TotalRestaurants DESC;

--  ------------------------------------ Q6. Create Price Buckets and Find Restaurant Count -------------------------------------

SELECT
CASE
    WHEN Average_Cost_for_two <= 500 THEN 'Budget'
    WHEN Average_Cost_for_two <= 1000 THEN 'Affordable'
    WHEN Average_Cost_for_two <= 1500 THEN 'Moderate'
    WHEN Average_Cost_for_two <= 2000 THEN 'Premium'
    WHEN Average_Cost_for_two <= 3000 THEN 'Expensive'
    ELSE 'Luxury'
END AS PriceCategory,
COUNT(*) AS TotalRestaurants
FROM data
WHERE Average_Cost_for_two IS NOT NULL
GROUP BY PriceCategory
ORDER BY TotalRestaurants DESC;

-- ----------------------- Q7. Percentage of Restaurants Based on Table Booking --------------------------------

SELECT Has_Table_booking,
COUNT(*) AS TotalRestaurants,
ROUND(COUNT(*) * 100.0 /
(SELECT COUNT(*) FROM data), 2) AS Percentage
FROM data
GROUP BY Has_Table_booking;

--  ----------------------------- Q8. Percentage of Restaurants Based on Online Delivery ---------------------------------

SELECT Has_Online_delivery,
COUNT(*) AS TotalRestaurants,
ROUND(COUNT(*) * 100.0 /
(SELECT COUNT(*) FROM data), 2) AS Percentage
FROM data
GROUP BY Has_Online_delivery;

-- -------------------------- Q9. Analysis Based on Cuisines, City and Ratings ----------------------------------------------

-- A. Top 10 Popular Cuisines

SELECT Cuisines, COUNT(*) AS TotalRestaurants
FROM data
GROUP BY Cuisines
ORDER BY TotalRestaurants DESC
LIMIT 10;


-- B. Top 10 Cities by Restaurant Count

SELECT City, COUNT(*) AS TotalRestaurants
FROM data
GROUP BY City
ORDER BY TotalRestaurants DESC
LIMIT 10;


-- C. Top 10 Highest Rated Cities

SELECT City, ROUND(AVG(Rating), 2) AS AverageRating
FROM data
WHERE Rating > 0
GROUP BY City
ORDER BY AverageRating DESC
LIMIT 10;
