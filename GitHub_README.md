# 📊 CCH Wolters Kluwer → Power BI Analytics Platform

> Transforming accounting & tax practice data from CCH SQL databases into actionable Power BI dashboards — built for accountants, by data professionals.

---

## 🧭 Project Overview

This project connects **CCH Wolters Kluwer** (a leading practice management and tax software suite) to **Microsoft Power BI**, enabling accounting firms to unlock the data sitting inside their CCH SQL databases and visualise it as real-time, interactive dashboards.

Whether you're tracking client WIP, staff utilisation, billing performance, or tax return progress — this project gives your firm the visibility it needs to make better decisions, faster.

---

## 🎯 Business Goals

- Replace manual spreadsheet reporting with live, automated dashboards
- Give partners and managers a single source of truth for practice performance
- Surface KPIs across billing, WIP, debtors, compliance deadlines, and staff productivity
- Enable data-driven conversations with clients using clear, visual reporting

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Source System | CCH Wolters Kluwer (iFirm / Central) |
| Database | Microsoft SQL Server |
| Data Extraction | T-SQL queries / Stored Procedures |
| Data Modelling | Power BI Desktop (DAX, Power Query / M) |
| Visualisation | Microsoft Power BI Service |
| Version Control | Git / GitHub |
| Documentation | Markdown, draw.io |

---

## 📁 Repository Structure

```
cch-powerbi-analytics/
│
├── sql/
│   ├── queries/               # T-SQL extraction queries
│   │   ├── wip_extract.sql
│   │   ├── billing_summary.sql
│   │   ├── debtor_aging.sql
│   │   ├── staff_utilisation.sql
│   │   └── compliance_tracker.sql
│   └── stored_procedures/    # Reusable SP definitions
│
├── powerbi/
│   ├── data_model/           # Power Query / M transforms
│   ├── dax_measures/         # Reusable DAX measure library
│   │   ├── billing_measures.dax
│   │   ├── wip_measures.dax
│   │   └── utilisation_measures.dax
│   └── templates/            # .pbit template files
│
├── docs/
│   ├── architecture.md       # Data flow diagrams
│   ├── data_dictionary.md    # CCH table/field reference
│   ├── dashboard_specs/      # Per-dashboard requirements
│   └── setup_guide.md        # Installation & connection guide
│
└── README.md
```

---

## 📈 Dashboard Modules

### 1. 💰 Billing & Revenue Dashboard
- Monthly/YTD billing by partner, department, and client
- Billing vs budget variance
- Invoice ageing and collection rates
- Top 20 clients by revenue

### 2. 🔄 WIP (Work in Progress) Dashboard
- Live WIP value by staff member and client
- WIP ageing — identifying stale/at-risk work
- Write-up / write-down analysis
- Recovery rates by job type

### 3. 📅 Compliance & Deadlines Tracker
- Statutory deadlines by entity and tax type
- Jobs in progress vs completed
- Late filing risk alerts
- Partner sign-off pipeline

### 4. 👥 Staff Utilisation Dashboard
- Chargeable vs non-chargeable hours
- Utilisation % by individual and team
- Capacity planning view
- Overtime and leave impact

### 5. 🏦 Debtors & Cash Flow Dashboard
- Outstanding debtors by age band (30/60/90/120+ days)
- Cash collected vs billed
- Client payment behaviour trends
- Statements outstanding

---

## ⚙️ Getting Started

### Prerequisites
- Access to your CCH SQL Server database (read permissions required)
- Power BI Desktop installed (free from Microsoft)
- Power BI Pro licence for sharing/publishing

### Connection Setup

```sql
-- Example: SQL Server connection string format
Server=YOUR_CCH_SQL_SERVER;
Database=CCH_DATABASE_NAME;
Trusted_Connection=True;
```

> ⚠️ **Important**: Always use a **read-only SQL user** for Power BI connections. Never connect with admin credentials.

### Basic Data Extraction Example

```sql
-- WIP Summary by Staff Member
SELECT
    s.StaffCode,
    s.StaffName,
    c.ClientName,
    j.JobDescription,
    SUM(w.Hours) AS TotalHours,
    SUM(w.Value) AS WIPValue,
    MIN(w.WorkDate) AS OldestEntry,
    MAX(w.WorkDate) AS LatestEntry
FROM WIPTransactions w
    INNER JOIN Staff s ON w.StaffID = s.StaffID
    INNER JOIN Clients c ON w.ClientID = c.ClientID
    INNER JOIN Jobs j ON w.JobID = j.JobID
WHERE w.BilledFlag = 0
GROUP BY
    s.StaffCode, s.StaffName,
    c.ClientName, j.JobDescription
ORDER BY WIPValue DESC;
```

---

## 📐 Data Model Design

The Power BI data model follows a **star schema** pattern:

```
               ┌─────────────┐
               │  dim_Staff  │
               └──────┬──────┘
                      │
┌─────────────┐  ┌────┴──────────┐  ┌──────────────┐
│ dim_Clients ├──┤  fact_WIP /   ├──┤   dim_Jobs   │
└─────────────┘  │  fact_Billing │  └──────────────┘
                 └────┬──────────┘
                      │
               ┌──────┴──────┐
               │  dim_Date   │
               └─────────────┘
```

---

## 🤝 Contributing / Collaboration

This project is actively seeking collaboration! If you are:

- A **Power BI developer** with experience in professional services or accounting firm data
- A **SQL developer** familiar with CCH Wolters Kluwer or similar practice management systems
- An **accountant or practice manager** who wants to shape what the dashboards deliver

Please reach out. Collaboration opportunities include:

- Building and testing dashboard modules
- Documenting CCH database schemas and table relationships
- Developing DAX measure libraries
- Client-facing dashboard design and delivery

**To discuss working together:** Open an issue, or connect via LinkedIn (link in profile).

---

## 📜 Disclaimer

This project is independent and not affiliated with or endorsed by Wolters Kluwer. All SQL queries and data models are based on publicly available knowledge and direct system access by licensed CCH users. Always ensure you have appropriate authorisation before accessing your firm's database.

---

## 📄 Licence

MIT — free to use, adapt, and share with attribution.

---

*Built for the accounting profession. Questions? Open an issue or connect on LinkedIn.*
