/* ============================================================================
   SQL Server Query Challenges
   File: 03-aggregation-grouping-and-having.sql
   Focus: COUNT, SUM, MIN, MAX, AVG, GROUP BY, HAVING, aggregate filtering
   ============================================================================ */

/* Challenge 03 - Count vehicles manufactured between 1950 and 2000. */
SELECT COUNT(*) AS NumberOfVehicles
FROM VehicleDetails
WHERE Year BETWEEN 1950 AND 2000;


/* Challenge 04 - Count 1950-2000 vehicles per make, highest count first. */
SELECT Makes.Make, COUNT(*) AS NumberOfVehicles
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
ORDER BY NumberOfVehicles DESC;


/* Challenge 05 - Get makes with more than 12,000 vehicles from 1950-2000.
   Method 1: HAVING. */
SELECT Makes.Make, COUNT(*) AS NumberOfVehicles
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
HAVING COUNT(*) > 12000
ORDER BY NumberOfVehicles DESC;

/* Challenge 05 - Method 2: derived table followed by WHERE. */
SELECT *
FROM (
    SELECT Makes.Make, COUNT(*) AS NumberOfVehicles
    FROM VehicleDetails
    INNER JOIN Makes
        ON VehicleDetails.MakeID = Makes.MakeID
    WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
    GROUP BY Makes.Make
) AS R1
WHERE NumberOfVehicles > 12000;


/* Challenge 06 - Count 1950-2000 vehicles per make and add total vehicle count. */
SELECT
    Makes.Make,
    COUNT(*) AS NumberOfVehicles,
    (SELECT COUNT(*) FROM VehicleDetails) AS TotalVehicles
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
ORDER BY NumberOfVehicles DESC;


/* Challenge 08 - Count vehicles per fuel type per make for 1950-2000. */
SELECT
    Makes.Make,
    FuelTypes.FuelTypeName,
    COUNT(*) AS NumberOfVehicles
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
INNER JOIN FuelTypes
    ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make, FuelTypes.FuelTypeName
ORDER BY Makes.Make;


/* Challenge 11 - Count the distinct makes that have GAS vehicles. */
SELECT COUNT(*) AS TotalMakesRunsOnGas
FROM (
    SELECT DISTINCT Makes.Make, FuelTypes.FuelTypeName
    FROM Makes
    INNER JOIN VehicleDetails
        ON Makes.MakeID = VehicleDetails.MakeID
    INNER JOIN FuelTypes
        ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
    WHERE FuelTypes.FuelTypeName = N'GAS'
) AS R1;


/* Challenge 12 - Count vehicles by make, highest count first. */
SELECT Makes.Make, COUNT(*) AS NumberOfVehicles
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
ORDER BY NumberOfVehicles DESC;


/* Challenge 13 - Get makes that manufacture more than 20,000 vehicles. */
SELECT Makes.Make, COUNT(*) AS NumberOfVehicles
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
HAVING COUNT(*) > 20000
ORDER BY NumberOfVehicles DESC;


/* Challenge 17 - Count makes that manufacture FWD vehicles. */
SELECT COUNT(*) AS MakeWithFWD
FROM (
    SELECT DISTINCT Makes.Make, DriveTypes.DriveTypeName
    FROM DriveTypes
    INNER JOIN VehicleDetails
        ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
    INNER JOIN Makes
        ON VehicleDetails.MakeID = Makes.MakeID
    WHERE DriveTypes.DriveTypeName = 'FWD'
) AS R1;


/* Challenge 18 - Count vehicles per drive type per make.
   Sort make ascending, then total descending. */
SELECT
    Makes.Make,
    DriveTypes.DriveTypeName,
    COUNT(*) AS Total
FROM DriveTypes
INNER JOIN VehicleDetails
    ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make, DriveTypes.DriveTypeName
ORDER BY Makes.Make ASC, Total DESC;


/* Challenge 19 - Same grouping as Challenge 18, but keep totals above 10,000. */
SELECT
    Makes.Make,
    DriveTypes.DriveTypeName,
    COUNT(*) AS Total
FROM DriveTypes
INNER JOIN VehicleDetails
    ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make, DriveTypes.DriveTypeName
HAVING COUNT(*) > 10000
ORDER BY Makes.Make ASC, Total DESC;


/* Challenge 21 - Count vehicles whose number of doors is not specified. */
SELECT COUNT(*) AS TotalWithNoSpecifiedDoors
FROM VehicleDetails
WHERE NumDoors IS NULL;


/* Challenge 22 - Calculate the share of vehicles with no specified door count.
   Source-style solution: this returns a ratio between 0 and 1. */
SELECT
    CAST(
        (SELECT COUNT(*) FROM VehicleDetails WHERE NumDoors IS NULL)
        AS FLOAT
    )
    /
    CAST(
        (SELECT COUNT(*) FROM VehicleDetails)
        AS FLOAT
    ) AS PercOfNoSpecifiedDoors;

/* Portfolio enhancement: express the same share as a true percentage (0-100). */
SELECT
    100.0 * (SELECT COUNT(*) FROM VehicleDetails WHERE NumDoors IS NULL)
    / (SELECT COUNT(*) FROM VehicleDetails) AS PercentageWithNoSpecifiedDoors;


/* Challenge 33 - Get minimum, maximum, and average engine displacement. */
SELECT
    MIN(Engine_CC) AS MinimumEngineCC,
    MAX(Engine_CC) AS MaximumEngineCC,
    AVG(Engine_CC) AS AverageEngineCC
FROM VehicleDetails;


/* Challenge 43 - Sum the total number of doors manufactured per make. */
SELECT Makes.Make, SUM(VehicleDetails.NumDoors) AS TotalNumberOfDoors
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
ORDER BY TotalNumberOfDoors DESC;


/* Challenge 44 - Sum the total number of doors for Ford vehicles. */
SELECT Makes.Make, SUM(VehicleDetails.NumDoors) AS TotalNumberOfDoors
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
HAVING Makes.Make = 'Ford';


/* Challenge 45 - Count the number of models per make. */
SELECT Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes
INNER JOIN MakeModels
    ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
ORDER BY NumberOfModels DESC;


/* Challenge 46 - Get the top 3 makes by number of models. */
SELECT TOP 3 Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes
INNER JOIN MakeModels
    ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
ORDER BY NumberOfModels DESC;
