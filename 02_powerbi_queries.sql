-- =============================================================
-- CCH Wolters Kluwer Analytics Platform
-- Power BI Extraction Queries
-- =============================================================

-- ── 1. WIP Summary by Staff & Client ────────────────────────
-- Used by: WIP Dashboard
SELECT
    s.StaffID,
    s.[Name]            AS StaffName,
    s.Role,
    s.Department,
    c.ClientID,
    c.ClientName,
    j.JobType,
    j.JobDescription,
    j.[Year]            AS JobYear,
    SUM(w.Hours)        AS TotalHours,
    SUM(w.Value)        AS WIPValue,
    MIN(w.WorkDate)     AS OldestEntry,
    MAX(w.WorkDate)     AS LatestEntry,
    DATEDIFF(DAY, MIN(w.WorkDate), GETDATE()) AS WIPAgeDays
FROM fact_WIP w
    INNER JOIN dim_Staff   s ON w.StaffID   = s.StaffID
    INNER JOIN dim_Clients c ON w.ClientID  = c.ClientID
    INNER JOIN dim_Jobs    j ON w.JobID     = j.JobID
WHERE w.BilledFlag = 0
GROUP BY
    s.StaffID, s.[Name], s.Role, s.Department,
    c.ClientID, c.ClientName,
    j.JobType, j.JobDescription, j.[Year]
ORDER BY WIPValue DESC;


-- ── 2. Billing Performance by Partner & Month ────────────────
-- Used by: Billing & Revenue Dashboard
SELECT
    p.[Name]                                    AS PartnerName,
    d.[Year],
    d.Month,
    d.MonthName,
    d.Quarter,
    c.Region,
    COUNT(b.InvoiceID)                          AS InvoiceCount,
    SUM(b.InvoiceAmount)                        AS TotalBilled,
    SUM(b.PaidAmount)                           AS TotalCollected,
    SUM(b.Outstanding)                          AS TotalOutstanding,
    AVG(CAST(b.DaysToPay AS FLOAT))            AS AvgDaysToPay,
    SUM(b.InvoiceAmount) - SUM(c2.AnnualFeeTarget / 12.0) AS VsMonthlyBudget
FROM fact_Billing b
    INNER JOIN dim_Clients c  ON b.ClientID  = c.ClientID
    INNER JOIN dim_Staff   p  ON b.PartnerID = p.StaffID
    INNER JOIN dim_Date    d  ON b.InvoiceDate = d.[Date]
    CROSS APPLY (SELECT AnnualFeeTarget FROM dim_Clients WHERE ClientID = b.ClientID) c2
GROUP BY
    p.[Name], d.[Year], d.Month, d.MonthName, d.Quarter, c.Region
ORDER BY d.[Year], d.Month;


-- ── 3. Debtor Ageing ─────────────────────────────────────────
-- Used by: Debtors & Cash Flow Dashboard
SELECT
    c.ClientID,
    c.ClientName,
    c.Region,
    p.[Name]                AS PartnerName,
    b.InvoiceID,
    b.InvoiceDate,
    b.InvoiceAmount,
    b.Outstanding,
    DATEDIFF(DAY, b.InvoiceDate, GETDATE()) AS AgeDays,
    CASE
        WHEN DATEDIFF(DAY, b.InvoiceDate, GETDATE()) <= 30  THEN '0-30 Days'
        WHEN DATEDIFF(DAY, b.InvoiceDate, GETDATE()) <= 60  THEN '31-60 Days'
        WHEN DATEDIFF(DAY, b.InvoiceDate, GETDATE()) <= 90  THEN '61-90 Days'
        WHEN DATEDIFF(DAY, b.InvoiceDate, GETDATE()) <= 120 THEN '91-120 Days'
        ELSE '120+ Days'
    END                     AS AgeBand
FROM fact_Billing b
    INNER JOIN dim_Clients c ON b.ClientID  = c.ClientID
    INNER JOIN dim_Staff   p ON b.PartnerID = p.StaffID
WHERE b.Outstanding > 0
ORDER BY AgeDays DESC;


-- ── 4. Staff Utilisation ─────────────────────────────────────
-- Used by: Staff Utilisation Dashboard
SELECT
    s.StaffID,
    s.[Name]                AS StaffName,
    s.Role,
    s.Department,
    s.Target_Utilisation_Pct,
    s.Annual_Chargeable_Hours_Target,
    t.[Year],
    t.Month,
    d.MonthName,
    SUM(t.ChargeableHours)      AS ChargeableHours,
    SUM(t.NonChargeableHours)   AS NonChargeableHours,
    SUM(t.TotalHours)           AS TotalHours,
    CASE
        WHEN SUM(t.TotalHours) > 0
        THEN ROUND(SUM(t.ChargeableHours) / SUM(t.TotalHours) * 100, 1)
        ELSE 0
    END                         AS UtilisationPct,
    s.Target_Utilisation_Pct -
        CASE WHEN SUM(t.TotalHours) > 0
             THEN ROUND(SUM(t.ChargeableHours) / SUM(t.TotalHours) * 100, 1)
             ELSE 0 END         AS UtilisationGap
FROM fact_Timesheets t
    INNER JOIN dim_Staff s ON t.StaffID   = s.StaffID
    INNER JOIN dim_Date  d ON t.WorkDate  = d.[Date]
GROUP BY
    s.StaffID, s.[Name], s.Role, s.Department,
    s.Target_Utilisation_Pct, s.Annual_Chargeable_Hours_Target,
    t.[Year], t.Month, d.MonthName
ORDER BY t.[Year], t.Month, s.[Name];


-- ── 5. Compliance Deadline Pipeline ─────────────────────────
-- Used by: Compliance & Deadlines Tracker
SELECT
    c.ClientID,
    c.ClientName,
    c.EntityType,
    p.[Name]                    AS PartnerName,
    s.[Name]                    AS AssignedStaff,
    f.DeadlineType,
    f.[Year],
    f.DeadlineDate,
    f.CompletedDate,
    f.[Status],
    f.IsLate,
    f.DaysEarlyLate,
    DATEDIFF(DAY, GETDATE(), f.DeadlineDate) AS DaysUntilDeadline,
    CASE
        WHEN f.[Status] = 'Complete' AND f.IsLate = 0 THEN 'Green'
        WHEN f.[Status] = 'Complete' AND f.IsLate = 1 THEN 'Amber'
        WHEN DATEDIFF(DAY, GETDATE(), f.DeadlineDate) < 14 THEN 'Red'
        WHEN DATEDIFF(DAY, GETDATE(), f.DeadlineDate) < 30 THEN 'Amber'
        ELSE 'Green'
    END                         AS RAGStatus
FROM fact_Compliance f
    INNER JOIN dim_Clients c ON f.ClientID        = c.ClientID
    INNER JOIN dim_Staff   s ON f.AssignedStaffID = s.StaffID
    INNER JOIN dim_Staff   p ON c.PartnerID       = p.StaffID
ORDER BY f.DeadlineDate;


-- ── 6. Write-Up / Write-Down Analysis ───────────────────────
-- Used by: WIP Dashboard
SELECT
    j.JobType,
    s.Department,
    p.[Name]                        AS PartnerName,
    d.[Year],
    d.Quarter,
    COUNT(w.WIPID)                  AS Transactions,
    SUM(w.Value)                    AS GrossValue,
    SUM(w.WriteAdjustment)          AS TotalWriteAdj,
    SUM(w.NetBilled)                AS NetBilled,
    ROUND(
        SUM(w.NetBilled) / NULLIF(SUM(w.Value), 0) * 100
    , 1)                            AS RecoveryRate_Pct
FROM fact_WIP w
    INNER JOIN dim_Jobs    j ON w.JobID     = j.JobID
    INNER JOIN dim_Staff   s ON w.StaffID   = s.StaffID
    INNER JOIN dim_Staff   p ON j.PartnerID = p.StaffID
    INNER JOIN dim_Date    d ON w.WorkDate  = d.[Date]
WHERE w.BilledFlag = 1
GROUP BY j.JobType, s.Department, p.[Name], d.[Year], d.Quarter
ORDER BY d.[Year], d.Quarter;
