CREATE DATABASE Petrochemical_Maintenance_DB;
GO

USE Petrochemical_Maintenance_DB;
GO
CREATE TABLE Plant_Areas
(Area_ID INT PRIMARY KEY,Area_Name VARCHAR(100) NOT NULL,Plant_Name VARCHAR(100) NOT NULL);
GO
CREATE TABLE Equipment
(Equipment_ID INT PRIMARY KEY,Equipment_Tag VARCHAR(50) NOT NULL,
    Equipment_Name VARCHAR(100) NOT NULL,Equipment_Type VARCHAR(50) NOT NULL,
    Area_ID INT NOT NULL,Material VARCHAR(100),
    Installation_Year INT,Design_Pressure DECIMAL(10,2),
    Design_Temperature DECIMAL(10,2),Criticality VARCHAR(20), Equipment_Status VARCHAR(30),
FOREIGN KEY (Area_ID) REFERENCES Plant_Areas(Area_ID));
GO
CREATE TABLE Inspection_Types
(Inspection_Type_ID INT PRIMARY KEY,Inspection_Type_Name VARCHAR(50) NOT NULL);
GO
CREATE TABLE Employees
(Employee_ID INT PRIMARY KEY,Employee_Name VARCHAR(100) NOT NULL,Department VARCHAR(100),Job_Title VARCHAR(100));
GO
CREATE TABLE Inspections
(Inspection_ID INT PRIMARY KEY,Equipment_ID INT NOT NULL,
    Inspection_Type_ID INT NOT NULL,Employee_ID INT NOT NULL,
    Inspection_Date DATE NOT NULL,Inspection_Result VARCHAR(30),
    Thickness_Measured DECIMAL(10,2),Minimum_Required_Thickness DECIMAL(10,2),
    Corrosion_Rate DECIMAL(10,4),
    Inspection_Status VARCHAR(30),
    Findings VARCHAR(500),

FOREIGN KEY (Equipment_ID)       REFERENCES Equipment(Equipment_ID),
FOREIGN KEY (Inspection_Type_ID) REFERENCES Inspection_Types(Inspection_Type_ID),
FOREIGN KEY (Employee_ID)        REFERENCES Employees(Employee_ID));

CREATE TABLE Maintenance_Types
(Maintenance_Type_ID INT PRIMARY KEY,Maintenance_Type_Name VARCHAR(50) NOT NULL);
GO
CREATE TABLE Maintenance
(Maintenance_ID INT PRIMARY KEY,Equipment_ID INT NOT NULL,
Maintenance_Type_ID INT NOT NULL,Maintenance_Date DATE NOT NULL,Completion_Date DATE,
Maintenance_Status VARCHAR(30),Description VARCHAR(500),Downtime_Hours DECIMAL(10,2),

FOREIGN KEY (Equipment_ID)
REFERENCES Equipment(Equipment_ID),
FOREIGN KEY (Maintenance_Type_ID) REFERENCES Maintenance_Types(Maintenance_Type_ID));
GO

CREATE TABLE Failures
(Failure_ID INT PRIMARY KEY,Equipment_ID INT NOT NULL,Failure_Date DATE NOT NULL,
    Failure_Mode VARCHAR(100),Failure_Cause VARCHAR(200),
    Severity VARCHAR(30),Downtime_Hours DECIMAL(10,2),Failure_Status VARCHAR(30),

    FOREIGN KEY (Equipment_ID)
    REFERENCES Equipment(Equipment_ID));
GO
CREATE TABLE Costs
(Cost_ID INT PRIMARY KEY,Equipment_ID INT NOT NULL,
    Maintenance_ID INT NULL,Inspection_ID INT NULL,
    Cost_Date DATE NOT NULL,Inspection_Cost DECIMAL(15,2) DEFAULT 0,
    Maintenance_Cost DECIMAL(15,2) DEFAULT 0,Spare_Parts_Cost DECIMAL(15,2) DEFAULT 0, Labor_Cost DECIMAL(15,2) DEFAULT 0,
    Total_Cost AS
    (Inspection_Cost
    + Maintenance_Cost
    + Spare_Parts_Cost
    + Labor_Cost),
FOREIGN KEY (Equipment_ID)       REFERENCES Equipment(Equipment_ID),
FOREIGN KEY (Maintenance_ID)     REFERENCES Maintenance(Maintenance_ID),
FOREIGN KEY (Inspection_ID)      REFERENCES Inspections(Inspection_ID));
GO
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';




INSERT INTO Plant_Areas
(Area_ID, Area_Name, Plant_Name)
VALUES
(1, 'Ethylene', 'Ethylene Plant'),
(2, 'Utilities', 'Utilities Plant'),
(3, 'Polyethylene', 'Polyethylene Plant'),
(4, 'OSBL', 'OSBL'),
(5, 'Butadiene', 'Butadiene Plant'),
(6, 'Flare Area', 'Ethylene Plant'),
(7, 'Tank Farm', 'OSBL'),
(8, 'Water Treatment', 'Utilities Plant');
GO

INSERT INTO Inspection_Types
(Inspection_Type_ID, Inspection_Type_Name)
VALUES
(1, 'Visual Inspection'),
(2, 'UT Thickness'),
(3, 'Radiography'),
(4, 'Magnetic Particle'),
(5, 'Liquid Penetrant'),
(6, 'Eddy Current'),
(7, 'Pulsed Eddy Current'),
(8, 'Hardness Test'),
(9, 'Positive Material Identification'),
(10, 'Hydrostatic Test');
GO

INSERT INTO Employees
(Employee_ID, Employee_Name, Department, Job_Title)
VALUES
(1, 'Ahmed Hassan', 'Inspection', 'Inspection Engineer'),
(2, 'Mohamed Ali', 'Inspection', 'Mechanical Inspector'),
(3, 'Amr Salah', 'Inspection', 'Inspection Engineer'),
(4, 'Omar Khaled', 'Inspection', 'NDT Technician'),
(5, 'Mahmoud Samir', 'Inspection', 'Mechanical Inspector'),
(6, 'Hossam Adel', 'Maintenance', 'Maintenance Engineer'),
(7, 'Mostafa Ibrahim', 'Maintenance', 'Maintenance Engineer'),
(8, 'Karim Nabil', 'Maintenance', 'Maintenance Supervisor'),
(9, 'Yasser Mahmoud', 'Maintenance', 'Mechanical Technician'),
(10, 'Tarek Mohamed', 'Maintenance', 'Maintenance Technician'),
(11, 'Ahmed Youssef', 'Inspection', 'NDT Technician'),
(12, 'Sherif Hassan', 'Inspection', 'Inspection Engineer');
GO

INSERT INTO Maintenance_Types
(Maintenance_Type_ID, Maintenance_Type_Name)
VALUES
(1, 'Preventive'),
(2, 'Corrective'),
(3, 'Emergency'),
(4, 'Predictive'),
(5, 'Replacement'),
(6, 'Repair');
GO

INSERT INTO Equipment
(
    Equipment_ID,
    Equipment_Tag,
    Equipment_Name,
    Equipment_Type,
    Area_ID,
    Material,
    Installation_Year,
    Design_Pressure,
    Design_Temperature,
    Criticality,
    Equipment_Status
)
VALUES
(1, 'E-101', 'Quench Water Heat Exchanger', 'Heat Exchanger', 1, 'Carbon Steel', 2012, 12.5, 180, 'High', 'Operating'),

(2, 'E-102', 'Ethylene Feed Heat Exchanger', 'Heat Exchanger', 1, 'SS 304', 2014, 18.0, 220, 'High', 'Operating'),

(3, 'E-103', 'Hydrogen Heat Exchanger', 'Heat Exchanger', 1, 'Carbon Steel', 2015, 20.0, 250, 'High', 'Operating'),

(4, 'D-101', 'Quench Tower', 'Column', 1, 'Carbon Steel', 2010, 8.5, 190, 'Critical', 'Operating'),

(5, 'D-102', 'Ethylene Fractionator', 'Column', 1, 'SS 316L', 2011, 15.0, 210, 'Critical', 'Operating'),

(6, 'V-101', 'Separator Vessel', 'Pressure Vessel', 1, 'Carbon Steel', 2013, 25.0, 180, 'High', 'Operating'),

(7, 'V-102', 'Hydrogen Separator', 'Pressure Vessel', 1, 'Carbon Steel', 2016, 30.0, 220, 'High', 'Operating'),

(8, 'P-101', 'Quench Water Pump', 'Pump', 1, 'Carbon Steel', 2018, 10.0, 120, 'Medium', 'Operating'),

(9, 'P-102', 'Ethylene Transfer Pump', 'Pump', 1, 'SS 316', 2017, 16.0, 150, 'High', 'Operating'),

(10, 'T-101', 'Ethylene Storage Tank', 'Storage Tank', 1, 'Carbon Steel', 2008, 3.0, 80, 'Critical', 'Operating'),

(11, 'E-201', 'Steam Condenser', 'Heat Exchanger', 2, 'Carbon Steel', 2013, 10.0, 160, 'High', 'Operating'),

(12, 'P-201', 'Cooling Water Pump', 'Pump', 2, 'Carbon Steel', 2016, 8.0, 100, 'Medium', 'Operating'),

(13, 'V-201', 'Air Receiver', 'Pressure Vessel', 2, 'Carbon Steel', 2015, 12.0, 90, 'High', 'Operating'),

(14, 'T-201', 'Demineralized Water Tank', 'Storage Tank', 2, 'Carbon Steel', 2012, 2.5, 60, 'Medium', 'Operating'),

(15, 'E-301', 'Polymer Cooler', 'Heat Exchanger', 3, 'SS 316L', 2017, 14.0, 180, 'High', 'Operating'),

(16, 'P-301', 'Polymer Feed Pump', 'Pump', 3, 'SS 316', 2018, 20.0, 160, 'High', 'Operating'),

(17, 'V-301', 'Polymer Separator', 'Pressure Vessel', 3, 'Carbon Steel', 2014, 22.0, 190, 'Critical', 'Operating'),

(18, 'T-301', 'Polymer Storage Tank', 'Storage Tank', 3, 'Carbon Steel', 2011, 3.0, 80, 'High', 'Operating'),

(19, 'E-401', 'Butadiene Cooler', 'Heat Exchanger', 5, 'SS 304', 2015, 16.0, 170, 'High', 'Operating'),

(20, 'V-401', 'Butadiene Separator', 'Pressure Vessel', 5, 'Carbon Steel', 2014, 20.0, 180, 'Critical', 'Operating'),

(21, 'P-401', 'Butadiene Pump', 'Pump', 5, 'SS 316', 2019, 18.0, 140, 'High', 'Operating'),

(22, 'T-401', 'Butadiene Storage Tank', 'Storage Tank', 5, 'Carbon Steel', 2010, 3.0, 70, 'Critical', 'Operating'),

(23, 'V-501', 'Flare Knockout Drum', 'Pressure Vessel', 6, 'Carbon Steel', 2009, 8.0, 150, 'Critical', 'Operating'),

(24, 'P-501', 'Fire Water Pump', 'Pump', 6, 'Carbon Steel', 2013, 12.0, 100, 'Critical', 'Operating'),

(25, 'T-501', 'Fire Water Tank', 'Storage Tank', 6, 'Carbon Steel', 2007, 2.0, 60, 'Critical', 'Operating'),

(26, 'T-601', 'Hydrocarbon Storage Tank', 'Storage Tank', 7, 'Carbon Steel', 2006, 2.5, 70, 'Critical', 'Operating'),

(27, 'T-602', 'Chemical Storage Tank', 'Storage Tank', 7, 'Carbon Steel', 2012, 2.0, 60, 'High', 'Operating'),

(28, 'P-601', 'Transfer Pump', 'Pump', 7, 'SS 316', 2018, 15.0, 130, 'High', 'Operating'),

(29, 'E-701', 'Water Treatment Heat Exchanger', 'Heat Exchanger', 8, 'SS 316L', 2016, 10.0, 140, 'Medium', 'Operating'),

(30, 'P-701', 'Water Treatment Pump', 'Pump', 8, 'Carbon Steel', 2017, 8.0, 90, 'Medium', 'Operating');

USE Petrochemical_Maintenance_DB;
GO

;WITH NumberGenerator AS
(
    SELECT TOP (50000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Number
    FROM sys.all_objects AS A
    CROSS JOIN sys.all_objects AS B
)
INSERT INTO dbo.Inspections
(
    Inspection_ID,
    Equipment_ID,
    Inspection_Type_ID,
    Employee_ID,
    Inspection_Date,
    Inspection_Result,
    Thickness_Measured,
    Minimum_Required_Thickness,
    Corrosion_Rate,
    Inspection_Status,
    Findings
)
SELECT
    Number AS Inspection_ID,

    -- Equipment ID: 1 to 30
    ((Number - 1) % 30) + 1 AS Equipment_ID,

    -- Inspection Type ID: 1 to 10
    ((Number - 1) % 10) + 1 AS Inspection_Type_ID,

    -- Employee ID: 1 to 12
    ((Number - 1) % 12) + 1 AS Employee_ID,

    -- Inspection Date
    DATEADD(
        DAY,
        Number % 3650,
        CAST('2016-01-01' AS DATE)
    ) AS Inspection_Date,

    -- Inspection Result
    CASE
        WHEN Number % 20 = 0 THEN 'Failed'
        WHEN Number % 10 = 0 THEN 'Requires Repair'
        WHEN Number % 5 = 0 THEN 'Acceptable'
        ELSE 'Accepted'
    END AS Inspection_Result,

    -- Thickness only for UT inspections
    CASE
        WHEN ((Number - 1) % 10) + 1 = 2
        THEN CAST(
            3.0 + ((Number * 17) % 400) / 100.0
            AS DECIMAL(10,2)
        )
        ELSE NULL
    END AS Thickness_Measured,

    -- Minimum required thickness
    CASE
        WHEN ((Number - 1) % 10) + 1 = 2
        THEN CAST(
            3.5 + ((Number * 7) % 150) / 100.0
            AS DECIMAL(10,2)
        )
        ELSE NULL
    END AS Minimum_Required_Thickness,

    -- Corrosion rate
    CASE
        WHEN ((Number - 1) % 10) + 1 = 2
        THEN CAST(
            0.01 + ((Number * 13) % 100) / 1000.0
            AS DECIMAL(10,4)
        )
        ELSE NULL
    END AS Corrosion_Rate,

    -- Inspection Status
    CASE
        WHEN Number % 20 = 0 THEN 'Open'
        WHEN Number % 10 = 0 THEN 'Action Required'
        ELSE 'Closed'
    END AS Inspection_Status,

    -- Findings
    CASE
        WHEN Number % 20 = 0
            THEN 'Significant deterioration observed; further assessment required'

        WHEN Number % 10 = 0
            THEN 'Localized corrosion observed; maintenance recommended'

        WHEN Number % 7 = 0
            THEN 'Minor corrosion and surface deterioration observed'

        WHEN Number % 5 = 0
            THEN 'No significant deterioration observed'

        ELSE
            'Equipment condition acceptable'
    END AS Findings

FROM NumberGenerator;
GO

SELECT COUNT(*) AS Total_Inspections
FROM dbo.Inspections;

SELECT
    MIN(Equipment_ID) AS Minimum_Equipment_ID,
    MAX(Equipment_ID) AS Maximum_Equipment_ID,
    COUNT(DISTINCT Equipment_ID) AS Different_Equipment
FROM dbo.Inspections;

SELECT
    Inspection_Type_ID,
    COUNT(*) AS Number_of_Inspections
FROM dbo.Inspections
GROUP BY Inspection_Type_ID
ORDER BY Inspection_Type_ID;

SELECT
    COUNT(*) AS Total_UT_Inspections,
    MIN(Thickness_Measured) AS Minimum_Thickness,
    MAX(Thickness_Measured) AS Maximum_Thickness,
    AVG(Thickness_Measured) AS Average_Thickness
FROM dbo.Inspections
WHERE Inspection_Type_ID = 2;

SELECT COUNT(*) AS Below_Minimum_Thickness
FROM dbo.Inspections
WHERE Thickness_Measured < Minimum_Required_Thickness;

SELECT TOP 20
    Inspection_ID,
    Equipment_ID,
    Inspection_Date,
    Thickness_Measured,
    Minimum_Required_Thickness,
    Corrosion_Rate,
    Inspection_Status
FROM dbo.Inspections
WHERE Thickness_Measured < Minimum_Required_Thickness
ORDER BY Thickness_Measured;

USE Petrochemical_Maintenance_DB;
GO

;WITH NumberGenerator AS
(
    SELECT TOP (20000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Number
    FROM sys.all_objects AS A
    CROSS JOIN sys.all_objects AS B
)
INSERT INTO dbo.Maintenance
(
    Maintenance_ID,
    Equipment_ID,
    Maintenance_Type_ID,
    Maintenance_Date,
    Completion_Date,
    Maintenance_Status,
    Description,
    Downtime_Hours
)
SELECT
    Number AS Maintenance_ID,

    -- Equipment ID: 1 to 30
    ((Number - 1) % 30) + 1 AS Equipment_ID,

    -- Maintenance Type: 1 to 6
    ((Number - 1) % 6) + 1 AS Maintenance_Type_ID,

    -- Maintenance Date
    DATEADD(
        DAY,
        Number % 3650,
        CAST('2016-01-01' AS DATE)
    ) AS Maintenance_Date,

    -- Completion Date
    DATEADD(
        DAY,
        (Number % 3650) + (Number % 10),
        CAST('2016-01-01' AS DATE)
    ) AS Completion_Date,

    -- Maintenance Status
    CASE
        WHEN Number % 20 = 0 THEN 'Open'
        WHEN Number % 15 = 0 THEN 'In Progress'
        WHEN Number % 10 = 0 THEN 'Delayed'
        ELSE 'Completed'
    END AS Maintenance_Status,

    -- Description
    CASE
        WHEN Number % 20 = 0
            THEN 'Major maintenance intervention required'

        WHEN Number % 15 = 0
            THEN 'Equipment under maintenance and inspection'

        WHEN Number % 10 = 0
            THEN 'Maintenance delayed due to spare parts availability'

        WHEN Number % 7 = 0
            THEN 'Corrosion repair and surface preparation'

        WHEN Number % 5 = 0
            THEN 'Preventive maintenance activities completed'

        ELSE
            'Routine equipment maintenance completed'
    END AS Description,

    -- Downtime
    CAST(
        1 + ((Number * 13) % 100) / 4.0
        AS DECIMAL(10,2)
    ) AS Downtime_Hours

FROM NumberGenerator;
GO

SELECT COUNT(*) AS Total_Maintenance
FROM dbo.Maintenance;

SELECT
    Maintenance_Type_ID,
    COUNT(*) AS Number_of_Maintenance_Records
FROM dbo.Maintenance
GROUP BY Maintenance_Type_ID

SELECT
    Equipment_ID,
    COUNT(*) AS Maintenance_Count
FROM dbo.Maintenance
GROUP BY Equipment_ID
ORDER BY Equipment_ID;




SELECT COUNT(*) AS Total_Failures
FROM dbo.Failures;

USE Petrochemical_Maintenance_DB;
GO

;WITH NumberGenerator AS
(
    SELECT TOP (5000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Number
    FROM sys.all_objects AS A
    CROSS JOIN sys.all_objects AS B
)
INSERT INTO dbo.Failures
(
    Failure_ID,
    Equipment_ID,
    Failure_Date,
    Failure_Mode,
    Failure_Cause,
    Severity,
    Downtime_Hours,
    Failure_Status
)
SELECT
    Number AS Failure_ID,

    ((Number - 1) % 30) + 1 AS Equipment_ID,

    DATEADD(
        DAY,
        Number % 3650,
        CAST('2016-01-01' AS DATE)
    ) AS Failure_Date,

    CASE
        WHEN Number % 10 = 0 THEN 'Internal Corrosion'
        WHEN Number % 9 = 0 THEN 'External Corrosion'
        WHEN Number % 8 = 0 THEN 'Leakage'
        WHEN Number % 7 = 0 THEN 'Erosion'
        WHEN Number % 6 = 0 THEN 'Vibration'
        WHEN Number % 5 = 0 THEN 'Mechanical Failure'
        WHEN Number % 4 = 0 THEN 'Tube Failure'
        WHEN Number % 3 = 0 THEN 'Cracking'
        WHEN Number % 2 = 0 THEN 'Pinhole'
        ELSE 'Scaling'
    END AS Failure_Mode,

    CASE
        WHEN Number % 10 = 0 THEN 'Under-deposit corrosion'
        WHEN Number % 9 = 0 THEN 'Atmospheric corrosion'
        WHEN Number % 8 = 0 THEN 'Loss of containment'
        WHEN Number % 7 = 0 THEN 'High fluid velocity'
        WHEN Number % 6 = 0 THEN 'Rotating equipment imbalance'
        WHEN Number % 5 = 0 THEN 'Component deterioration'
        WHEN Number % 4 = 0 THEN 'Tube wall deterioration'
        WHEN Number % 3 = 0 THEN 'Stress concentration'
        WHEN Number % 2 = 0 THEN 'Localized corrosion'
        ELSE 'Deposit formation'
    END AS Failure_Cause,

    CASE
        WHEN Number % 20 = 0 THEN 'Critical'
        WHEN Number % 10 = 0 THEN 'High'
        WHEN Number % 5 = 0 THEN 'Medium'
        ELSE 'Low'
    END AS Severity,

    CAST(
        2 + ((Number * 17) % 300) / 10.0
        AS DECIMAL(10,2)
    ) AS Downtime_Hours,

    CASE
        WHEN Number % 20 = 0 THEN 'Under Investigation'
        WHEN Number % 10 = 0 THEN 'Open'
        ELSE 'Closed'
    END AS Failure_Status

FROM NumberGenerator;
GO
SELECT
    Failure_ID,
    COUNT(*) AS Number_of_Records
FROM dbo.Failures
GROUP BY Failure_ID
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS Existing_Costs
FROM dbo.Costs;

USE Petrochemical_Maintenance_DB;
GO

;WITH NumberGenerator AS
(
    SELECT TOP (50000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Number
    FROM sys.all_objects AS A
    CROSS JOIN sys.all_objects AS B
)
INSERT INTO dbo.Costs
(
    Cost_ID,
    Equipment_ID,
    Maintenance_ID,
    Inspection_ID,
    Cost_Date,
    Inspection_Cost,
    Maintenance_Cost,
    Spare_Parts_Cost,
    Labor_Cost
)
SELECT
    Number AS Cost_ID,

    -- Equipment: 1 to 30
    ((Number - 1) % 30) + 1 AS Equipment_ID,

    -- Maintenance: 1 to 20,000
    ((Number - 1) % 20000) + 1 AS Maintenance_ID,

    -- Inspection: 1 to 50,000
    ((Number - 1) % 50000) + 1 AS Inspection_ID,

    -- Cost Date
    DATEADD(
        DAY,
        Number % 3650,
        CAST('2016-01-01' AS DATE)
    ) AS Cost_Date,

    -- Inspection Cost
    CAST(
        500 + ((Number * 17) % 4500)
        AS DECIMAL(15,2)
    ) AS Inspection_Cost,

    -- Maintenance Cost
    CAST(
        1000 + ((Number * 23) % 19000)
        AS DECIMAL(15,2)
    ) AS Maintenance_Cost,

    -- Spare Parts Cost
    CAST(
        500 + ((Number * 31) % 14500)
        AS DECIMAL(15,2)
    ) AS Spare_Parts_Cost,

    -- Labor Cost
    CAST(
        300 + ((Number * 19) % 9700)
        AS DECIMAL(15,2)
    ) AS Labor_Cost

FROM NumberGenerator;
GO

Total_Cost AS
(
    Inspection_Cost
    + Maintenance_Cost
    + Spare_Parts_Cost
    + Labor_Cost)

    SELECT COUNT(*) AS Total_Cost_Records
FROM dbo.Costs;

SELECT TOP 10 *
FROM dbo.Costs
ORDER BY Cost_ID;

SELECT
    SUM(Inspection_Cost) AS Total_Inspection_Cost,
    SUM(Maintenance_Cost) AS Total_Maintenance_Cost,
    SUM(Spare_Parts_Cost) AS Total_Spare_Parts_Cost,
    SUM(Labor_Cost) AS Total_Labor_Cost,
    SUM(Total_Cost) AS Grand_Total_Cost
FROM dbo.Costs;



SELECT
    Plant_Areas.Plant_Name,
    SUM(Costs.Total_Cost) AS Total_Cost
FROM Costs
INNER JOIN Equipment
    ON Costs.Equipment_ID = Equipment.Equipment_ID
INNER JOIN Plant_Areas
    ON Equipment.Area_ID = Plant_Areas.Area_ID
GROUP BY Plant_Areas.Plant_Name
ORDER BY Total_Cost DESC;



SELECT
    Equipment.Equipment_Type,
    COUNT(Failures.Failure_ID) AS Failure_Count
FROM Failures
INNER JOIN Equipment
    ON Failures.Equipment_ID = Equipment.Equipment_ID
GROUP BY Equipment.Equipment_Type
ORDER BY Failure_Count DESC;



SELECT TOP 10
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    SUM(Costs.Total_Cost) AS Total_Cost
FROM Costs
INNER JOIN Equipment
    ON Costs.Equipment_ID = Equipment.Equipment_ID
GROUP BY
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name
ORDER BY Total_Cost DESC;



SELECT
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    COUNT(Inspections.Inspection_ID) AS Failed_Thickness_Readings
FROM Inspections
INNER JOIN Equipment
    ON Inspections.Equipment_ID = Equipment.Equipment_ID
WHERE
    Inspections.Inspection_Type_ID = 2
    AND Inspections.Thickness_Measured
        < Inspections.Minimum_Required_Thickness
GROUP BY
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name
ORDER BY Failed_Thickness_Readings DESC;


SELECT
    (SELECT COUNT(*) FROM dbo.Equipment) AS Total_Equipment,
    (SELECT COUNT(*) FROM dbo.Inspections) AS Total_Inspections,
    (SELECT COUNT(*) FROM dbo.Maintenance) AS Total_Maintenance,
    (SELECT COUNT(*) FROM dbo.Failures) AS Total_Failures,
    (SELECT COUNT(*) FROM dbo.Costs) AS Total_Cost_Records;



    SELECT
    Plant_Areas.Plant_Name,
    SUM(Costs.Total_Cost) AS Total_Maintenance_Cost
FROM dbo.Costs
INNER JOIN dbo.Equipment
    ON Costs.Equipment_ID = Equipment.Equipment_ID
INNER JOIN dbo.Plant_Areas
    ON Equipment.Area_ID = Plant_Areas.Area_ID
GROUP BY
    Plant_Areas.Plant_Name
ORDER BY
    Total_Maintenance_Cost DESC;


    SELECT
    Plant_Areas.Plant_Name,
    COUNT(Failures.Failure_ID) AS Total_Failures
FROM dbo.Failures
INNER JOIN dbo.Equipment
    ON Failures.Equipment_ID = Equipment.Equipment_ID
INNER JOIN dbo.Plant_Areas
    ON Equipment.Area_ID = Plant_Areas.Area_ID
GROUP BY
    Plant_Areas.Plant_Name
ORDER BY
    Total_Failures DESC;


    SELECT
    Failure_Mode,
    COUNT(*) AS Failure_Count
FROM dbo.Failures
GROUP BY
    Failure_Mode
ORDER BY
    Failure_Count DESC;



    SELECT
    COUNT(*) AS Critical_Failures
FROM dbo.Failures
WHERE Severity = 'Critical';


SELECT
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    COUNT(Failures.Failure_ID) AS Critical_Failures
FROM dbo.Failures
INNER JOIN dbo.Equipment
    ON Failures.Equipment_ID = Equipment.Equipment_ID
WHERE Failures.Severity = 'Critical'
GROUP BY
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name
ORDER BY
    Critical_Failures DESC;


    SELECT TOP 10
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    Equipment.Equipment_Type,
    SUM(Costs.Total_Cost) AS Total_Cost
FROM dbo.Costs
INNER JOIN dbo.Equipment
    ON Costs.Equipment_ID = Equipment.Equipment_ID
GROUP BY
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    Equipment.Equipment_Type
ORDER BY
    Total_Cost DESC;



    SELECT TOP 10
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    Equipment.Equipment_Type,
    COUNT(Failures.Failure_ID) AS Failure_Count
FROM dbo.Failures
INNER JOIN dbo.Equipment
    ON Failures.Equipment_ID = Equipment.Equipment_ID
GROUP BY
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    Equipment.Equipment_Type
ORDER BY
    Failure_Count DESC;



    SELECT
    COUNT(*) AS Total_UT_Readings,
    MIN(Thickness_Measured) AS Minimum_Thickness,
    MAX(Thickness_Measured) AS Maximum_Thickness,
    AVG(Thickness_Measured) AS Average_Thickness,
    MIN(Corrosion_Rate) AS Minimum_Corrosion_Rate,
    MAX(Corrosion_Rate) AS Maximum_Corrosion_Rate,
    AVG(Corrosion_Rate) AS Average_Corrosion_Rate
FROM dbo.Inspections
WHERE Inspection_Type_ID = 2;



SELECT
    COUNT(*) AS Below_Minimum_Thickness
FROM dbo.Inspections
WHERE Inspection_Type_ID = 2
AND Thickness_Measured < Minimum_Required_Thickness;



SELECT
    COUNT(*) AS Total_UT_Readings,

    SUM(
        CASE
            WHEN Thickness_Measured < Minimum_Required_Thickness
            THEN 1
            ELSE 0
        END
    ) AS Below_Minimum,

    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Thickness_Measured < Minimum_Required_Thickness
                THEN 1
                ELSE 0
            END
        )
        / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Below_Minimum_Percentage

FROM dbo.Inspections
WHERE Inspection_Type_ID = 2;






SELECT
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    Equipment.Equipment_Type,
    Equipment.Criticality,

    COUNT(DISTINCT Failures.Failure_ID) AS Failure_Count,

    COUNT(
        DISTINCT
        CASE
            WHEN Inspections.Thickness_Measured
                 < Inspections.Minimum_Required_Thickness
            THEN Inspections.Inspection_ID
        END
    ) AS Below_Minimum_Thickness_Count,

    SUM(DISTINCT Costs.Total_Cost) AS Total_Cost

FROM dbo.Equipment

LEFT JOIN dbo.Failures
    ON Equipment.Equipment_ID = Failures.Equipment_ID

LEFT JOIN dbo.Inspections
    ON Equipment.Equipment_ID = Inspections.Equipment_ID
    AND Inspections.Inspection_Type_ID = 2

LEFT JOIN dbo.Costs
    ON Equipment.Equipment_ID = Costs.Equipment_ID

GROUP BY
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    Equipment.Equipment_Type,
    Equipment.Criticality

ORDER BY
    Failure_Count DESC;







    WITH FailureSummary AS
(
    SELECT
        Equipment_ID,
        COUNT(*) AS Failure_Count
    FROM dbo.Failures
    GROUP BY Equipment_ID
),

ThicknessSummary AS
(
    SELECT
        Equipment_ID,
        COUNT(*) AS Below_Minimum_Thickness_Count
    FROM dbo.Inspections
    WHERE Inspection_Type_ID = 2
      AND Thickness_Measured < Minimum_Required_Thickness
    GROUP BY Equipment_ID
),

CostSummary AS
(
    SELECT
        Equipment_ID,
        SUM(Total_Cost) AS Total_Cost
    FROM dbo.Costs
    GROUP BY Equipment_ID
)

SELECT
    Equipment.Equipment_ID,
    Equipment.Equipment_Tag,
    Equipment.Equipment_Name,
    Equipment.Equipment_Type,
    Equipment.Criticality,

    ISNULL(FailureSummary.Failure_Count, 0)
        AS Failure_Count,

    ISNULL(ThicknessSummary.Below_Minimum_Thickness_Count, 0)
        AS Below_Minimum_Thickness_Count,

    ISNULL(CostSummary.Total_Cost, 0)
        AS Total_Cost

FROM dbo.Equipment

LEFT JOIN FailureSummary
    ON Equipment.Equipment_ID = FailureSummary.Equipment_ID

LEFT JOIN ThicknessSummary
    ON Equipment.Equipment_ID = ThicknessSummary.Equipment_ID

LEFT JOIN CostSummary
    ON Equipment.Equipment_ID = CostSummary.Equipment_ID

ORDER BY
    Failure_Count DESC;


    SELECT *
FROM dbo.Equipment;


SELECT *
FROM dbo.Inspections;


SELECT *
FROM dbo.Maintenance;

SELECT *
FROM dbo.Failures;


SELECT *
FROM dbo.Costs;


















