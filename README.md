# 📊 CCH Wolters Kluwer → Power BI Analytics Platform

> A full-stack data analytics project connecting CCH practice management SQL data to Power BI dashboards and advanced predictive modelling — built for accounting firms.

[![Python](https://img.shields.io/badge/Python-3.10+-blue?logo=python)](https://python.org)
[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?logo=powerbi)](https://powerbi.microsoft.com)
[![SQL Server](https://img.shields.io/badge/SQL-Server-red?logo=microsoftsqlserver)](https://microsoft.com/sql-server)
[![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle)](https://kaggle.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 🧭 Project Overview

Accounting firms using **CCH Wolters Kluwer** hold a goldmine of data — billing records, work in progress, staff time, compliance deadlines, and debtors — all stored in SQL Server. Yet most practices still report from spreadsheets.

This project provides a **complete, end-to-end analytics solution**:

| Layer | What's Included |
|---|---|
| 🗄️ **Data** | Synthetic CCH dataset (8 tables, 9,000+ rows) |
| 🛢️ **SQL** | Schema DDL + 6 Power BI extraction queries |
| 📊 **Power BI** | DAX measure library + data model guide |
| 🐍 **Python / Kaggle** | Advanced EDA + 3 ML models (classification, scoring, forecasting) |
| 📁 **Docs** | Setup guide, data dictionary, dashboard specs |

---

## 📁 Repository Structure

```
cch-powerbi-analytics/
├── data/
│   ├── dim_clients.csv          # 100 client records
│   ├── dim_staff.csv            # 10 staff members
│   ├── dim_jobs.csv             # 295 jobs across clients
│   ├── dim_date.csv             # Date dimension (2023-2024)
│   ├── fact_wip.csv             # 2,394 WIP transactions
│   ├── fact_billing.csv         # 293 invoices
│   ├── fact_timesheets.csv      # 5,200 timesheet entries
│   └── fact_compliance.csv      # 744 compliance deadlines
├── sql/
│   ├── 01_schema.sql            # Full database schema (DDL)
│   └── 02_powerbi_queries.sql   # 6 extraction queries for Power BI
├── powerbi/
│   └── dax_measures.dax         # Complete DAX measure library
├── notebooks/
│   └── cch_analytics_advanced.ipynb   # Kaggle/Jupyter notebook
├── docs/
│   ├── setup_guide.md
│   └── data_dictionary.md
└── README.md
```

---

## 📈 Dashboard Modules

### 1. Billing & Revenue
Monthly/YTD billing by partner and client · Budget variance · Invoice ageing · Collection rates · YoY growth

### 2. WIP (Work in Progress)
Live WIP by staff and client · Ageing analysis (60/90+ day flags) · Write-up/write-down · Recovery rate by job type

### 3. Compliance & Deadlines Tracker
Statutory deadlines by entity · Live pipeline with RAG status · Late filing risk alerts · Partner sign-off view

### 4. Staff Utilisation
Chargeable vs non-chargeable hours · Utilisation % vs target · Capacity planning · Department breakdowns

### 5. Debtors & Cash Flow
Ageing by band (30/60/90/120+ days) · Debtor days KPI · Payment behaviour trends · Outstanding by partner

---

## Predictive Models (Kaggle Notebook)

| Model | Task | Algorithm | Metric |
|---|---|---|---|
| Late Payment Predictor | Will this invoice be paid late? | Gradient Boosting + RF + LR ensemble | ROC-AUC |
| WIP Conversion Scorer | Will this WIP be billed or written off? | Random Forest | ROC-AUC |
| Utilisation Forecaster | Forecast monthly chargeable hours | Random Forest Regressor with lag features | MAE / R2 |
| Client Risk Scorer | Churn / disengagement risk scoring | Feature-engineered risk model | Risk Band |

---

## Quick Start

### Run the notebook locally
```bash
git clone https://github.com/yourusername/cch-powerbi-analytics.git
cd cch-powerbi-analytics
pip install pandas numpy scikit-learn matplotlib seaborn
jupyter notebook notebooks/cch_analytics_advanced.ipynb
```

### Connect Power BI to SQL Server
```
Server:   YOUR_CCH_SQL_SERVER
Database: CCH_Analytics
Auth:     Windows / SQL (read-only user recommended)
```
Import queries from `sql/02_powerbi_queries.sql`, paste measures from `powerbi/dax_measures.dax`.

---

## Tech Stack

SQL Server · Python 3.10 · pandas · scikit-learn · matplotlib/seaborn · Power BI Desktop · DAX · Power Query (M)

---

## Collaboration

Actively seeking Power BI developers, SQL specialists, and practice technology consultants for client delivery engagements. Open an issue or connect via LinkedIn to discuss.

---

Disclaimer: Independent project, not affiliated with Wolters Kluwer. All data is synthetic.
MIT Licence.
