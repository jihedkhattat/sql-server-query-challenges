# 🏎️ SQL Server Query Challenges

> A challenge-driven T-SQL practice repository demonstrating hands-on proficiency across **54 structured problems** — from multi-table views and filtering to nested subqueries, aggregation, conditional logic, and recursive self-joins.

![SQL Server](https://img.shields.io/badge/Microsoft%20SQL%20Server-T--SQL-CC2927?style=flat&logo=microsoft-sql-server&logoColor=white)
![Challenges](https://img.shields.io/badge/54%20Challenges-Solved-28a745?style=flat)


---

## 📌 Overview

This repository contains solutions to **54 progressively challenging SQL problems** across two real-world datasets: a normalized **vehicle database** (50 challenges) and a hierarchical **employee database** (4 challenges).

Challenges are organized by concept — each file isolates a specific SQL skill set, progressing from views and basic filtering through aggregation pipelines, nested subqueries, and recursive self-joins. Every query is annotated to explain intent, and several challenges include an enhanced solution that goes beyond the original prompt.

---

## 🧠 Skills Demonstrated

| Category | Techniques |
|---|---|
| **Views & Joins** | `CREATE VIEW`, 6-table `INNER JOIN`, multi-level foreign key traversal |
| **Filtering & Sorting** | `WHERE`, `BETWEEN`, `LIKE`, `IN`, `IS NULL`, `DISTINCT`, `ORDER BY`, `NEWID()` |
| **Aggregation** | `COUNT`, `SUM`, `MIN`, `MAX`, `AVG`, `GROUP BY`, `HAVING` |
| **Subqueries** | Derived tables, scalar subqueries, `EXISTS`, `IN`, nested aggregates, `TOP` |
| **Conditional Logic** | `CASE` expressions for categorization, label generation, and tax banding |
| **Date Functions** | `YEAR()`, `GETDATE()` for calculated age columns and time-range filtering |
| **Self Joins** | `INNER JOIN` and `LEFT JOIN` on a self-referencing manager–employee hierarchy |

---

## 📂 Project Structure

```
sql-server-query-challenges/
├── sql/
│   ├── 01-vehicle-master-view.sql            # Challenge 01   — CREATE VIEW across 6 joined tables
│   ├── 02-filtering-search-and-sorting.sql   # Challenges 02–50 — WHERE, LIKE, IN, IS NULL, ORDER BY
│   ├── 03-aggregation-grouping-and-having.sql # Challenges 03–46 — COUNT, SUM, AVG, GROUP BY, HAVING
│   ├── 04-subqueries-exists-and-top.sql      # Challenges 07–49 — Derived tables, EXISTS, TOP, nested aggregates
│   ├── 05-case-and-date-expressions.sql      # Challenges 30–42 — CASE, YEAR(), GETDATE()
│   └── 06-employee-self-joins.sql            # Challenges E01–E04 — Self joins, manager hierarchies
├── docs/
│   ├── challenge-index.md                    # Full index mapping all 54 challenges to their files
│   └── database-schema.md                    # Schema reference with table relationships
└── assets/
    ├── vehicle-schema.png                    # ER diagram of the vehicle database
    ├── employees-table.png                   # Employee table sample
    └── vehicle-master-view-preview.png       # Sample output of the master view
```

---

## 🗄️ Datasets

### 🚗 Vehicle Database — 50 Challenges

A normalized relational database spanning **7 tables** covering manufacturers, models, submodels, body styles, drivetrains, fuel types, and engine specifications.

![Vehicle Schema](assets/vehicle-schema.png)

| Table | Role |
|---|---|
| `VehicleDetails` | Core fact table — holds all foreign keys and vehicle specs |
| `Makes` | Manufacturer names |
| `MakeModels` | Model variants per manufacturer |
| `SubModels` | Submodel trims per model |
| `Bodies` | Body style classifications (Sedan, Coupe, SUV…) |
| `DriveTypes` | Drivetrain classifications (FWD, RWD, AWD…) |
| `FuelTypes` | Fuel type classifications (GAS, DIESEL, ELECTRIC…) |

### 👥 Employee Database — 4 Challenges

A self-referencing `Employees` table where `ManagerID` points back to `EmployeeID` in the same table — used to practice inner, outer, and conditional self-join patterns.

![Employees Table](assets/employees-table.png)

---

## 🔑 Selected Query Highlights

### 1 — 6-Table Master View
Joins every lookup dimension onto the core fact table to produce a single reusable view for downstream queries.

```sql
CREATE VIEW VehicleMasterDetails AS
SELECT
    VehicleDetails.ID,
    Makes.Make,
    MakeModels.ModelName,
    SubModels.SubModelName,
    Bodies.BodyName,
    DriveTypes.DriveTypeName,
    FuelTypes.FuelTypeName,
    VehicleDetails.Year,
    VehicleDetails.Engine_CC,
    VehicleDetails.NumDoors
FROM VehicleDetails
INNER JOIN Makes      ON VehicleDetails.MakeID      = Makes.MakeID
INNER JOIN MakeModels ON VehicleDetails.ModelID     = MakeModels.ModelID
INNER JOIN SubModels  ON VehicleDetails.SubModelID  = SubModels.SubModelID
INNER JOIN Bodies     ON VehicleDetails.BodyID      = Bodies.BodyID
INNER JOIN DriveTypes ON VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
INNER JOIN FuelTypes  ON VehicleDetails.FuelTypeID  = FuelTypes.FuelTypeID;
```

---

### 2 — Market Share with Nested Scalar Subquery
Calculates each make's percentage share of the total fleet using a correlated scalar subquery embedded inside a derived table.

```sql
SELECT
    Make,
    NumberOfVehicles,
    TotalVehicles,
    100.0 * NumberOfVehicles / TotalVehicles AS PercentageOfAllVehicles
FROM (
    SELECT
        Makes.Make,
        COUNT(*)                                AS NumberOfVehicles,
        (SELECT COUNT(*) FROM VehicleDetails)   AS TotalVehicles
    FROM VehicleDetails
    INNER JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID
    WHERE VehicleDetails.Year BETWEEN 1950 AND 2000
    GROUP BY Makes.Make
) AS R1
ORDER BY NumberOfVehicles DESC;
```

---

### 3 — Tied Leaders via Doubly Nested Aggregate
Identifies every make tied for the highest model count without hard-coding any value — adapts automatically as the dataset grows.

```sql
SELECT Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes
INNER JOIN MakeModels ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
HAVING COUNT(*) = (
    SELECT MAX(NumberOfModels)
    FROM (
        SELECT MakeID, COUNT(*) AS NumberOfModels
        FROM MakeModels
        GROUP BY MakeID
    ) AS R1
);
```

---

### 4 — CASE-Based Tax Band Classification
Maps continuous engine displacement values to discrete tax brackets using a `CASE` expression over a deduplicated derived table.

```sql
SELECT
    Engine_CC,
    CASE
        WHEN Engine_CC BETWEEN    0 AND 1000 THEN 100
        WHEN Engine_CC BETWEEN 1001 AND 2000 THEN 200
        WHEN Engine_CC BETWEEN 2001 AND 4000 THEN 300
        WHEN Engine_CC BETWEEN 4001 AND 6000 THEN 400
        WHEN Engine_CC BETWEEN 6001 AND 8000 THEN 500
        WHEN Engine_CC > 8000                THEN 600
        ELSE 0
    END AS Tax
FROM (SELECT DISTINCT Engine_CC FROM VehicleDetails) AS R1
ORDER BY Engine_CC;
```

---

### 5 — Self-Join with Fallback CASE for Top-Level Managers
Uses a `LEFT JOIN` on the same table and a `CASE` expression to gracefully handle employees with no manager by substituting their own name.

```sql
SELECT
    Employees.Name,
    Employees.Salary,
    CASE
        WHEN Managers.Name IS NULL THEN Employees.Name
        ELSE Managers.Name
    END AS ManagerName
FROM Employees
LEFT JOIN Employees AS Managers
    ON Employees.ManagerID = Managers.EmployeeID;
```

---

## 📋 Challenge Index

The complete mapping of all 54 challenges to their SQL files is in [`docs/challenge-index.md`](docs/challenge-index.md).

| File | Focus | # Solved |
|---|---|:---:|
| `01-vehicle-master-view.sql` | `CREATE VIEW` + 6-table join | 1 |
| `02-filtering-search-and-sorting.sql` | `WHERE`, `LIKE`, `IN`, `IS NULL`, `ORDER BY` | 15 |
| `03-aggregation-grouping-and-having.sql` | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING` | 18 |
| `04-subqueries-exists-and-top.sql` | Derived tables, `EXISTS`, `TOP`, nested aggregates | 13 |
| `05-case-and-date-expressions.sql` | `CASE`, `YEAR()`, `GETDATE()` | 3 |
| `06-employee-self-joins.sql` | Self-joins, manager hierarchy | 4 |
| **Total** | | **54** |
