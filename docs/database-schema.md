# Database Schema

## Vehicle Dataset

The vehicle challenges use the following relational structure:

![Vehicle database schema](../assets/vehicle-schema.png)

### Main tables

| Table | Columns used in the exercises |
|---|---|
| `VehicleDetails` | `ID`, `MakeID`, `ModelID`, `SubModelID`, `BodyID`, `Vehicle_Display_Name`, `Year`, `DriveTypeID`, `Engine`, `Engine_CC`, `Engine_Cylinders`, `Engine_Liter_Display`, `FuelTypeID`, `NumDoors` |
| `Makes` | `MakeID`, `Make` |
| `MakeModels` | `ModelID`, `MakeID`, `ModelName` |
| `SubModels` | `SubModelID`, `ModelID`, `SubModelName` |
| `Bodies` | `BodyID`, `BodyName` |
| `DriveTypes` | `DriveTypeID`, `DriveTypeName` |
| `FuelTypes` | `FuelTypeID`, `FuelTypeName` |

### Relationships used by the queries

- `VehicleDetails.MakeID` -> `Makes.MakeID`
- `VehicleDetails.ModelID` -> `MakeModels.ModelID`
- `VehicleDetails.SubModelID` -> `SubModels.SubModelID`
- `VehicleDetails.BodyID` -> `Bodies.BodyID`
- `VehicleDetails.DriveTypeID` -> `DriveTypes.DriveTypeID`
- `VehicleDetails.FuelTypeID` -> `FuelTypes.FuelTypeID`
- `MakeModels.MakeID` -> `Makes.MakeID`
- `SubModels.ModelID` -> `MakeModels.ModelID`

## Employee Dataset

![Employees sample table](../assets/employees-table.png)

The `Employees` table contains:

- `EmployeeID`
- `Name`
- `ManagerID`
- `Salary`

`ManagerID` references another row's `EmployeeID`, which makes the table suitable for practicing self joins.
