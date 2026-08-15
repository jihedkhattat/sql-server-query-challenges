/* ============================================================================
   SQL Server Query Challenges
   File: 02-filtering-search-and-sorting.sql
   Focus: WHERE, BETWEEN, LIKE, IN, IS NULL, DISTINCT, JOIN, ORDER BY, NEWID()
   ============================================================================ */

/* Challenge 02 - Get all vehicles manufactured between 1950 and 2000. */
SELECT *
FROM VehicleDetails
WHERE Year BETWEEN 1950 AND 2000;


/* Challenge 09 - Get all vehicles that use GAS fuel. */
SELECT VehicleDetails.*, FuelTypes.FuelTypeName
FROM VehicleDetails
INNER JOIN FuelTypes
    ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
WHERE FuelTypes.FuelTypeName = N'GAS';


/* Challenge 10 - Get all makes that have vehicles using GAS fuel. */
SELECT DISTINCT Makes.Make, FuelTypes.FuelTypeName
FROM VehicleDetails
INNER JOIN FuelTypes
    ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE FuelTypes.FuelTypeName = N'GAS';


/* Challenge 14 - Get all makes whose name starts with B. */
SELECT Makes.Make
FROM Makes
WHERE Makes.Make LIKE 'B%';


/* Challenge 15 - Get all makes whose name ends with W. */
SELECT Makes.Make
FROM Makes
WHERE Makes.Make LIKE '%W';


/* Challenge 16 - Get all makes that manufacture FWD vehicles. */
SELECT DISTINCT Makes.Make, DriveTypes.DriveTypeName
FROM DriveTypes
INNER JOIN VehicleDetails
    ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE DriveTypes.DriveTypeName = 'FWD';


/* Challenge 20 - Get vehicles whose number of doors is not specified. */
SELECT *
FROM VehicleDetails
WHERE NumDoors IS NULL;


/* Challenge 23 - Get MakeID, Make, and SubModelName for Elite vehicles. */
SELECT DISTINCT
    VehicleDetails.MakeID,
    Makes.Make,
    SubModels.SubModelName
FROM VehicleDetails
INNER JOIN SubModels
    ON VehicleDetails.SubModelID = SubModels.SubModelID
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE SubModels.SubModelName = 'Elite';


/* Challenge 24 - Get vehicles with engines over 3 liters and exactly 2 doors. */
SELECT *
FROM VehicleDetails
WHERE Engine_Liter_Display > 3
  AND NumDoors = 2;


/* Challenge 25 - Get vehicles whose engine description contains OHV and has 4 cylinders. */
SELECT Makes.Make, VehicleDetails.*
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
WHERE VehicleDetails.Engine LIKE '%OHV%'
  AND VehicleDetails.Engine_Cylinders = 4;


/* Challenge 26 - Get Sport Utility vehicles manufactured after 2020. */
SELECT Bodies.BodyName, VehicleDetails.*
FROM VehicleDetails
INNER JOIN Bodies
    ON VehicleDetails.BodyID = Bodies.BodyID
WHERE Bodies.BodyName = 'Sport Utility'
  AND VehicleDetails.Year > 2020;


/* Challenge 27 - Get vehicles with Coupe, Hatchback, or Sedan body types. */
SELECT Bodies.BodyName, VehicleDetails.*
FROM VehicleDetails
INNER JOIN Bodies
    ON VehicleDetails.BodyID = Bodies.BodyID
WHERE Bodies.BodyName IN ('Coupe', 'Hatchback', 'Sedan');


/* Challenge 28 - Filter selected body types to model years 2008, 2020, or 2021. */
SELECT Bodies.BodyName, VehicleDetails.*
FROM VehicleDetails
INNER JOIN Bodies
    ON VehicleDetails.BodyID = Bodies.BodyID
WHERE Bodies.BodyName IN ('Coupe', 'Hatchback', 'Sedan')
  AND VehicleDetails.Year IN (2008, 2020, 2021);


/* Challenge 38 - Get unique engine displacement values and sort descending. */
SELECT DISTINCT Engine_CC
FROM VehicleDetails
ORDER BY Engine_CC DESC;


/* Challenge 50 - Return fuel types in a random order on each execution. */
SELECT *
FROM FuelTypes
ORDER BY NEWID();
