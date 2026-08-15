/* ============================================================================
   SQL Server Query Challenges
   File: 01-vehicle-master-view.sql
   Focus: CREATE VIEW + multi-table INNER JOIN
   ============================================================================ */

/* -----------------------------------------------------------------------------
   Challenge 01 - Create a master vehicle view

   Combine VehicleDetails with the related lookup tables so commonly used
   vehicle attributes can be queried from one reusable view.
   ----------------------------------------------------------------------------- */
CREATE VIEW VehicleMasterDetails AS
SELECT
    VehicleDetails.ID,
    VehicleDetails.MakeID,
    Makes.Make,
    VehicleDetails.ModelID,
    MakeModels.ModelName,
    VehicleDetails.SubModelID,
    SubModels.SubModelName,
    VehicleDetails.BodyID,
    Bodies.BodyName,
    VehicleDetails.Vehicle_Display_Name,
    VehicleDetails.Year,
    VehicleDetails.DriveTypeID,
    DriveTypes.DriveTypeName,
    VehicleDetails.Engine,
    VehicleDetails.Engine_CC,
    VehicleDetails.Engine_Cylinders,
    VehicleDetails.Engine_Liter_Display,
    VehicleDetails.FuelTypeID,
    FuelTypes.FuelTypeName,
    VehicleDetails.NumDoors
FROM VehicleDetails
INNER JOIN Makes
    ON VehicleDetails.MakeID = Makes.MakeID
INNER JOIN MakeModels
    ON VehicleDetails.ModelID = MakeModels.ModelID
INNER JOIN SubModels
    ON VehicleDetails.SubModelID = SubModels.SubModelID
INNER JOIN Bodies
    ON VehicleDetails.BodyID = Bodies.BodyID
INNER JOIN DriveTypes
    ON VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
INNER JOIN FuelTypes
    ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID;
GO
