/* ============================================================================
   SQL Server Query Challenges
   File: 04-subqueries-exists-and-top.sql
   Focus: derived tables, scalar subqueries, EXISTS, IN, TOP, nested aggregates
   ============================================================================ */

/* Challenge 07 - Count 1950-2000 vehicles per make and expose total vehicles.
   Source-style solution shown in the course material. */
SELECT *
FROM (
    SELECT
        Makes.Make,
        COUNT(*) AS NumberOfVehicles,
        (SELECT COUNT(*) FROM VehicleDetails) AS TotalVehicles
    FROM VehicleDetails
    INNER JOIN Makes
        ON VehicleDetails.MakeID = Makes.MakeID
    WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
    GROUP BY Makes.Make
) AS R1
ORDER BY NumberOfVehicles DESC;

/* Portfolio enhancement: the prompt also asks for a percentage, which the
   displayed source query does not calculate. This version completes that step
   using the same TotalVehicles denominator used by the source query. */
SELECT
    Make,
    NumberOfVehicles,
    TotalVehicles,
    100.0 * NumberOfVehicles / TotalVehicles AS PercentageOfAllVehicles
FROM (
    SELECT
        Makes.Make,
        COUNT(*) AS NumberOfVehicles,
        (SELECT COUNT(*) FROM VehicleDetails) AS TotalVehicles
    FROM VehicleDetails
    INNER JOIN Makes
        ON VehicleDetails.MakeID = Makes.MakeID
    WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
    GROUP BY Makes.Make
) AS R1
ORDER BY NumberOfVehicles DESC;


/* Challenge 29 - Return Found = 1 if any vehicle was manufactured in 1950. */
SELECT Found = 1
WHERE EXISTS (
    SELECT TOP 1 *
    FROM VehicleDetails
    WHERE Year = 1950
);


/* Challenge 32 - Get vehicles whose calculated age is between 15 and 25 years. */
SELECT *
FROM (
    SELECT
        VehicleDetails.Vehicle_Display_Name,
        Year,
        YEAR(GETDATE()) - VehicleDetails.Year AS Age
    FROM VehicleDetails
) AS R1
WHERE Age BETWEEN 15 AND 25;


/* Challenge 34 - Get vehicles with the minimum Engine_CC. */
SELECT VehicleDetails.Vehicle_Display_Name
FROM VehicleDetails
WHERE Engine_CC = (
    SELECT MIN(Engine_CC)
    FROM VehicleDetails
);


/* Challenge 35 - Get vehicles with the maximum Engine_CC. */
SELECT VehicleDetails.Vehicle_Display_Name
FROM VehicleDetails
WHERE Engine_CC = (
    SELECT MAX(Engine_CC)
    FROM VehicleDetails
);


/* Challenge 36 - Get vehicles with Engine_CC below the overall average. */
SELECT VehicleDetails.Vehicle_Display_Name
FROM VehicleDetails
WHERE Engine_CC < (
    SELECT AVG(Engine_CC)
    FROM VehicleDetails
);


/* Challenge 37 - Count vehicles with Engine_CC above the overall average. */
SELECT COUNT(*) AS NumberOfVehiclesAboveAverageEngineCC
FROM (
    SELECT ID, VehicleDetails.Vehicle_Display_Name
    FROM VehicleDetails
    WHERE Engine_CC > (
        SELECT AVG(Engine_CC)
        FROM VehicleDetails
    )
) AS R1;


/* Challenge 39 - Get the top 3 unique Engine_CC values. */
SELECT DISTINCT TOP 3 Engine_CC
FROM VehicleDetails
ORDER BY Engine_CC DESC;


/* Challenge 40 - Get vehicles that use one of the top 3 Engine_CC values. */
SELECT Vehicle_Display_Name
FROM VehicleDetails
WHERE Engine_CC IN (
    SELECT DISTINCT TOP 3 Engine_CC
    FROM VehicleDetails
    ORDER BY Engine_CC DESC
);


/* Challenge 41 - Get makes that manufacture vehicles with a top-3 Engine_CC. */
SELECT DISTINCT Makes.Make
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE VehicleDetails.Engine_CC IN (
    SELECT DISTINCT TOP 3 Engine_CC
    FROM VehicleDetails
    ORDER BY Engine_CC DESC
)
ORDER BY Makes.Make;


/* Challenge 47 - Get the highest model count produced by any make. */
SELECT MAX(NumberOfModels) AS MaxNumberOfModels
FROM (
    SELECT Makes.Make, COUNT(*) AS NumberOfModels
    FROM Makes
    INNER JOIN MakeModels
        ON Makes.MakeID = MakeModels.MakeID
    GROUP BY Makes.Make
) AS R1;


/* Challenge 48 - Get every make tied for the highest number of models. */
SELECT Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes
INNER JOIN MakeModels
    ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
HAVING COUNT(*) = (
    SELECT MAX(NumberOfModels)
    FROM (
        SELECT MakeID, COUNT(*) AS NumberOfModels
        FROM MakeModels
        GROUP BY MakeID
    ) AS R1
);


/* Challenge 49 - Get every make tied for the lowest number of models. */
SELECT Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes
INNER JOIN MakeModels
    ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
HAVING COUNT(*) = (
    SELECT MIN(NumberOfModels)
    FROM (
        SELECT MakeID, COUNT(*) AS NumberOfModels
        FROM MakeModels
        GROUP BY MakeID
    ) AS R1
);
