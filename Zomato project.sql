-- DATABASE SETUP

-- create database
CREATE DATABASE Zomato_Project;

-- use database
USE Zomato_Project;

-- create a raw table   
CREATE TABLE zomato_raw (
    ID VARCHAR(50),
    Delivery_person_ID VARCHAR(100),
    Delivery_person_Age VARCHAR(50),
    Delivery_person_Ratings VARCHAR(50),
    Restaurant_latitude VARCHAR(50),
    Restaurant_longitude VARCHAR(50),
    Delivery_location_latitude VARCHAR(50),
    Delivery_location_longitude VARCHAR(50),
    Order_Date VARCHAR(50),
    Time_Orderd VARCHAR(50),
    Time_Order_picked VARCHAR(50),
    Weather_conditions VARCHAR(100),
    Road_traffic_density VARCHAR(100),
    Vehicle_condition VARCHAR(50),
    Type_of_order VARCHAR(100),
    Type_of_vehicle VARCHAR(100),
    multiple_deliveries VARCHAR(50),
    Festival VARCHAR(50),
    City VARCHAR(100),
   `Time_taken (min)` VARCHAR(50)
);

-- Import the data  
LOAD DATA LOCAL INFILE
'C:/Users/nathu/Downloads/Zomato Dataset.csv'

INTO TABLE zomato_raw
 
FIELDS TERMINATED BY ','
ENCLOSED BY '"'

LINES TERMINATED BY '\r\n'

IGNORE 1 ROWS;

-- check import dataset
select *from zomato_raw
LIMIT 10;

-- Total records CHECK 
SELECT COUNT(*) AS total_records
FROM zomato_raw;

-- DATA EXPLORATION (EDA)

-- Total orders
SELECT COUNT(*) AS total_orders
FROM zomato_raw;

-- Unique Delivery Partners
SELECT COUNT(DISTINCT Delivery_person_ID)
AS total_delivery_partners
FROM zomato_raw;

-- Orders by City
SELECT
    City,
    COUNT(*) AS total_orders
FROM zomato_raw
GROUP BY City
ORDER BY total_orders DESC;

-- Orders by Vehicle Type
SELECT
    Type_of_vehicle,
    COUNT(*) AS total_orders
FROM zomato_raw
GROUP BY Type_of_vehicle
ORDER BY total_orders DESC;

-- Orders by Weather
SELECT
    Weather_conditions,
    COUNT(*) AS total_orders
FROM zomato_raw
GROUP BY Weather_conditions
ORDER BY total_orders DESC;

-- Orders by Traffic Density
SELECT
    Road_traffic_density,
    COUNT(*) AS total_orders
FROM zomato_raw
GROUP BY Road_traffic_density
ORDER BY total_orders DESC;

-- Orders by Food Type
SELECT
    Type_of_order,
    COUNT(*) AS total_orders
FROM zomato_raw
GROUP BY Type_of_order
ORDER BY total_orders DESC;

-- Festival vs Non-Festival Orders
SELECT
    Festival,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM zomato_raw),
        2
    ) AS order_percentage
FROM zomato_raw
GROUP BY Festival;

-- DATA CLEANING

-- Check Missing Values
SELECT
    SUM(Delivery_person_Age IS NULL OR
        TRIM(Delivery_person_Age) = '') AS missing_age,

    SUM(Delivery_person_Ratings IS NULL OR
        TRIM(Delivery_person_Ratings) = '') AS missing_ratings,

    SUM(Weather_conditions IS NULL OR
        TRIM(Weather_conditions) = '') AS missing_weather,

    SUM(Road_traffic_density IS NULL OR
        TRIM(Road_traffic_density) = '') AS missing_traffic,

    SUM(City IS NULL OR
        TRIM(City) = '') AS missing_city,

    SUM(Festival IS NULL OR
        TRIM(Festival) = '') AS missing_festival

FROM zomato_raw;

-- Check Duplicate Records
SELECT
    ID,
    COUNT(*) AS duplicate_count
FROM zomato_raw
GROUP BY ID
HAVING COUNT(*) > 1;

-- Check Invalid Ratings
SELECT *
FROM zomato_raw
WHERE Delivery_person_Ratings IS NOT NULL
AND (
    CAST(Delivery_person_Ratings AS DECIMAL(4,2)) < 1
    OR CAST(Delivery_person_Ratings AS DECIMAL(4,2)) > 5
);

-- Check Invalid Age
SELECT *
FROM zomato_raw
WHERE Delivery_person_Age IS NOT NULL
AND (
    CAST(Delivery_person_Age AS DECIMAL(5,2)) < 18
    OR CAST(Delivery_person_Age AS DECIMAL(5,2)) > 60
);

-- Advanced SQL Business Analysis

-- Average Delivery Time
SELECT
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_raw;

-- Average Delivery Time by City
SELECT
    City,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_raw
WHERE City IS NOT NULL
GROUP BY City
ORDER BY avg_delivery_time DESC;

-- Weather Impact on Delivery Time
SELECT
    Weather_conditions,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_raw
WHERE Weather_conditions IS NOT NULL
GROUP BY Weather_conditions
ORDER BY avg_delivery_time DESC;

-- Traffic Impact on Delivery Time
SELECT
    Road_traffic_density,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_raw
WHERE Road_traffic_density IS NOT NULL
GROUP BY Road_traffic_density
ORDER BY avg_delivery_time DESC;

-- Festival Impact on Delivery Time
SELECT
    Festival,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_raw
GROUP BY Festival;

-- Vehicle Condition vs Delivery Time
SELECT
    Vehicle_condition,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_raw
GROUP BY Vehicle_condition
ORDER BY Vehicle_condition;

-- Delivery Partner Ratings Analysis
SELECT
    CASE
        WHEN Delivery_person_Ratings >= 4.5
            THEN 'Excellent'
        WHEN Delivery_person_Ratings >= 4.0
            THEN 'Good'
        WHEN Delivery_person_Ratings >= 3.5
            THEN 'Average'
        ELSE 'Poor'
    END AS rating_category,

    COUNT(*) AS total_orders,

    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time

FROM zomato_raw
WHERE Delivery_person_Ratings BETWEEN 1 AND 5
GROUP BY rating_category
ORDER BY avg_delivery_time DESC;

-- Delivery Time by Vehicle Type
SELECT
    Type_of_vehicle,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_raw
GROUP BY Type_of_vehicle
ORDER BY avg_delivery_time;

-- Multiple Deliveries Impact
SELECT
    multiple_deliveries,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_clean
WHERE multiple_deliveries IS NOT NULL
GROUP BY multiple_deliveries
ORDER BY multiple_deliveries;

-- Food Type vs Delivery Time
SELECT
    Type_of_order,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time
FROM zomato_clean
GROUP BY Type_of_order
ORDER BY avg_delivery_time DESC;

-- Delivery Partner Performance
SELECT
    Delivery_person_ID,
    COUNT(*) AS total_deliveries,

    ROUND(
        AVG(Delivery_person_Ratings), 2
    ) AS avg_rating,

    ROUND(
        AVG(`Time_taken (min)`), 2
    ) AS avg_delivery_time

FROM zomato_raw

GROUP BY Delivery_person_ID

HAVING COUNT(*) >= 10

ORDER BY avg_rating DESC;

-- Top 10 Fastest Delivery Partners
SELECT
    Delivery_person_ID,
    COUNT(*) AS total_deliveries,

    ROUND(
        AVG(`Time_taken (min)`), 2
    ) AS avg_delivery_time

FROM zomato_raw

GROUP BY Delivery_person_ID

HAVING COUNT(*) >= 10

ORDER BY avg_delivery_time ASC

LIMIT 10;

-- Top 10 Slowest Delivery Partners
SELECT
    Delivery_person_ID,
    COUNT(*) AS total_deliveries,

    ROUND(
        AVG(`Time_taken (min)`), 2
    ) AS avg_delivery_time

FROM zomato_raw

GROUP BY Delivery_person_ID

HAVING COUNT(*) >= 10

ORDER BY avg_delivery_time DESC

LIMIT 10;

-- Order Time Analysis
SELECT
    CASE
        WHEN HOUR(Time_Orderd) BETWEEN 6 AND 11
            THEN 'Morning'

        WHEN HOUR(Time_Orderd) BETWEEN 12 AND 16
            THEN 'Afternoon'

        WHEN HOUR(Time_Orderd) BETWEEN 17 AND 20
            THEN 'Evening'

        ELSE 'Night'
    END AS order_period,

    COUNT(*) AS total_orders,

    ROUND(AVG(`Time_taken (min)`), 2)
    AS avg_delivery_time

FROM zomato_raw

WHERE Time_Orderd IS NOT NULL

GROUP BY order_period

ORDER BY total_orders DESC;

-- Restaurant Preparation Time
SELECT
    ROUND(
        AVG(
            TIME_TO_SEC(
                TIMEDIFF(
                    Time_Order_picked,
                    Time_Orderd
                )
            ) / 60
        ), 2
    ) AS avg_preparation_wait_minutes

FROM zomato_raw

WHERE Time_Orderd IS NOT NULL
AND Time_Order_picked IS NOT NULL
AND Time_Order_picked >= Time_Orderd;

-- Daily Order Trend
SELECT
    DATE(Order_Date) AS order_date,
    COUNT(*) AS total_orders,

    ROUND(
        AVG(`Time_taken (min)`), 2
    ) AS avg_delivery_time

FROM zomato_raw

WHERE Order_Date IS NOT NULL

GROUP BY DATE(Order_Date)

ORDER BY order_date;

-- Monthly Order Trend
SELECT
    MONTH(Order_Date) AS order_month,

    MONTHNAME(Order_Date) AS month_name,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(`Time_taken (min)`), 2
    ) AS avg_delivery_time

FROM zomato_raw

WHERE Order_Date IS NOT NULL

GROUP BY
    MONTH(Order_Date),
    MONTHNAME(Order_Date)

ORDER BY order_month;

-- Delivery Distance Analysis
SELECT
    ID,

    ROUND(
        6371 * 2 * ASIN(
            SQRT(
                POWER(
                    SIN(
                        RADIANS(
                            Delivery_location_latitude
                            - Restaurant_latitude
                        ) / 2
                    ), 2
                )
                +
                COS(RADIANS(Restaurant_latitude))
                *
                COS(RADIANS(Delivery_location_latitude))
                *
                POWER(
                    SIN(
                        RADIANS(
                            Delivery_location_longitude
                            - Restaurant_longitude
                        ) / 2
                    ), 2
                )
            )
        ), 2
    ) AS delivery_distance_km,

    `Time_taken (min)`

FROM zomato_raw;

-- Distance vs Delivery Time
WITH distance_data AS (
    SELECT
        `Time_taken (min)` AS delivery_time,

        6371 * 2 * ASIN(
            SQRT(
                POWER(
                    SIN(
                        RADIANS(
                            Delivery_location_latitude
                            - Restaurant_latitude
                        ) / 2
                    ), 2
                )
                +
                COS(RADIANS(Restaurant_latitude))
                * COS(RADIANS(Delivery_location_latitude))
                * POWER(
                    SIN(
                        RADIANS(
                            Delivery_location_longitude
                            - Restaurant_longitude
                        ) / 2
                    ), 2
                )
            )
        ) AS distance_km

    FROM zomato_raw
)

SELECT
    CASE
        WHEN distance_km < 2 THEN '0-2 KM'
        WHEN distance_km < 5 THEN '2-5 KM'
        WHEN distance_km < 10 THEN '5-10 KM'
        ELSE '10+ KM'
    END AS distance_category,

    COUNT(*) AS total_orders,

    ROUND(AVG(delivery_time), 2)
    AS avg_delivery_time

FROM distance_data

GROUP BY distance_category;

-- Delivery Performance Category
SELECT
    CASE
        WHEN `Time_taken (min)` <= 20
            THEN 'Fast Delivery'

        WHEN `Time_taken (min)` <= 35
            THEN 'Average Delivery'

        ELSE 'Slow Delivery'
    END AS delivery_category,

    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM zomato_raw),
        2
    ) AS percentage

FROM zomato_raw

GROUP BY delivery_category;

-- 