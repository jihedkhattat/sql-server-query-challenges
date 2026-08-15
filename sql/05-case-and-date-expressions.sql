/* ============================================================================
   SQL Server Query Challenges
   File: 05-case-and-date-expressions.sql
   Focus: CASE, calculated columns, YEAR(), GETDATE()
   ============================================================================ */

/* Challenge 30 - Convert numeric door counts into readable descriptions.
   Minor presentation correction from the source: "Tow Doors" -> "Two Doors". */
SELECT
    VehicleDetails.Vehicle_Display_Name,
    NumDoors,
    CASE
        WHEN NumDoors = 0 THEN 'Zero Doors'
        WHEN NumDoors = 2 THEN 'Two Doors'
        WHEN NumDoors = 3 THEN 'Three Doors'
        WHEN NumDoors = 4 THEN 'Four Doors'
        WHEN NumDoors = 5 THEN 'Five Doors'
        WHEN NumDoors = 6 THEN 'Six Doors'
        WHEN NumDoors = 8 THEN 'Eight Doors'
        WHEN NumDoors IS NULL THEN 'Not Set'
        ELSE 'Unknown'
    END AS DoorDescription
FROM VehicleDetails;


/* Challenge 31 - Calculate vehicle age and sort from oldest to newest. */
SELECT
    VehicleDetails.Vehicle_Display_Name,
    Year,
    YEAR(GETDATE()) - VehicleDetails.Year AS Age
FROM VehicleDetails
ORDER BY Age DESC;


/* Challenge 42 - Assign a tax value to each unique Engine_CC range. */
SELECT
    Engine_CC,
    CASE
        WHEN Engine_CC BETWEEN 0 AND 1000 THEN 100
        WHEN Engine_CC BETWEEN 1001 AND 2000 THEN 200
        WHEN Engine_CC BETWEEN 2001 AND 4000 THEN 300
        WHEN Engine_CC BETWEEN 4001 AND 6000 THEN 400
        WHEN Engine_CC BETWEEN 6001 AND 8000 THEN 500
        WHEN Engine_CC > 8000 THEN 600
        ELSE 0
    END AS Tax
FROM (
    SELECT DISTINCT Engine_CC
    FROM VehicleDetails
) AS R1
ORDER BY Engine_CC;
