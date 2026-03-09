-- =============================================================
-- CCH Wolters Kluwer Analytics Platform
-- Schema: Table Definitions for Power BI Data Model
-- Database: CCH_Analytics
-- =============================================================

USE CCH_Analytics;
GO

-- ── Dimension: Clients ────────────────────────────────────────
CREATE TABLE dim_Clients (
    ClientID        INT             PRIMARY KEY,
    ClientName      NVARCHAR(150)   NOT NULL,
    EntityType      NVARCHAR(50),
    PartnerID       INT,
    ManagerID       INT,
    AnnualFeeTarget DECIMAL(10,2),
    Region          NVARCHAR(50),
    Active          BIT             DEFAULT 1,
    ClientSince     DATE
);

-- ── Dimension: Staff ─────────────────────────────────────────
CREATE TABLE dim_Staff (
    StaffID                         INT             PRIMARY KEY,
    [Name]                          NVARCHAR(100)   NOT NULL,
    Role                            NVARCHAR(50),
    Department                      NVARCHAR(50),
    Hourly_Rate                     DECIMAL(8,2),
    Target_Utilisation_Pct          DECIMAL(5,2),
    Annual_Chargeable_Hours_Target  INT
);

-- ── Dimension: Jobs ──────────────────────────────────────────
CREATE TABLE dim_Jobs (
    JobID           INT             PRIMARY KEY,
    ClientID        INT             REFERENCES dim_Clients(ClientID),
    JobType         NVARCHAR(100),
    JobDescription  NVARCHAR(200),
    AssignedStaffID INT             REFERENCES dim_Staff(StaffID),
    PartnerID       INT             REFERENCES dim_Staff(StaffID),
    StartDate       DATE,
    DueDate         DATE,
    CompletedDate   DATE,
    Status          NVARCHAR(50),
    FeeQuoted       DECIMAL(10,2),
    [Year]          INT
);

-- ── Dimension: Date ──────────────────────────────────────────
CREATE TABLE dim_Date (
    [Date]      DATE            PRIMARY KEY,
    Day         INT,
    Month       INT,
    MonthName   NVARCHAR(20),
    Quarter     INT,
    [Year]      INT,
    WeekNumber  INT,
    DayOfWeek   NVARCHAR(15),
    IsWeekend   BIT,
    MonthYear   NVARCHAR(10),
    YearMonth   NVARCHAR(7)
);

-- ── Fact: WIP Transactions ───────────────────────────────────
CREATE TABLE fact_WIP (
    WIPID           INT             PRIMARY KEY,
    JobID           INT             REFERENCES dim_Jobs(JobID),
    ClientID        INT             REFERENCES dim_Clients(ClientID),
    StaffID         INT             REFERENCES dim_Staff(StaffID),
    WorkDate        DATE            REFERENCES dim_Date([Date]),
    Hours           DECIMAL(6,2),
    Rate            DECIMAL(8,2),
    Value           DECIMAL(10,2),
    BilledFlag      BIT             DEFAULT 0,
    WriteAdjustment DECIMAL(10,2)   DEFAULT 0,
    NetBilled       DECIMAL(10,2)   DEFAULT 0
);

-- ── Fact: Billing / Invoices ─────────────────────────────────
CREATE TABLE fact_Billing (
    InvoiceID       INT             PRIMARY KEY,
    JobID           INT             REFERENCES dim_Jobs(JobID),
    ClientID        INT             REFERENCES dim_Clients(ClientID),
    InvoiceDate     DATE,
    InvoiceAmount   DECIMAL(10,2),
    PaidDate        DATE,
    PaidAmount      DECIMAL(10,2)   DEFAULT 0,
    Outstanding     DECIMAL(10,2)   DEFAULT 0,
    DaysToPay       INT,
    PartnerID       INT             REFERENCES dim_Staff(StaffID)
);

-- ── Fact: Timesheets ─────────────────────────────────────────
CREATE TABLE fact_Timesheets (
    TimesheetID         INT         PRIMARY KEY,
    StaffID             INT         REFERENCES dim_Staff(StaffID),
    WorkDate            DATE        REFERENCES dim_Date([Date]),
    ChargeableHours     DECIMAL(6,2),
    NonChargeableHours  DECIMAL(6,2),
    TotalHours          DECIMAL(6,2),
    Week                DATE,
    Month               INT,
    [Year]              INT
);

-- ── Fact: Compliance Deadlines ───────────────────────────────
CREATE TABLE fact_Compliance (
    ComplianceID        INT         PRIMARY KEY,
    ClientID            INT         REFERENCES dim_Clients(ClientID),
    DeadlineType        NVARCHAR(100),
    [Year]              INT,
    DeadlineDate        DATE,
    CompletedDate       DATE,
    IsLate              BIT,
    DaysEarlyLate       INT,
    [Status]            NVARCHAR(50),
    AssignedStaffID     INT         REFERENCES dim_Staff(StaffID)
);
GO
