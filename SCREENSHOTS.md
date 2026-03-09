# 📸 Project Screenshots & Visual Walkthrough

> A full visual tour of the **CCH Wolters Kluwer → Power BI Analytics Platform** — covering dashboards, SQL architecture, machine learning models, and client risk analysis.

---

## Screenshot 1 — Executive Dashboard Overview

![Executive Dashboard](images/01_executive_dashboard.png)

The entry point to the entire analytics platform. This dashboard gives partners and practice managers a single-screen view of firm performance across every major dimension.

At the top, four KPI cards display the headline numbers at a glance — total billed revenue, open WIP value, collection rate, and average staff utilisation — each with a target or trend indicator so performance gaps are immediately visible.

Below the KPIs, the monthly billing vs collections chart tracks revenue recognition and cash collection side by side across the full two-year period, making it easy to spot seasonal patterns and collection lag. The revenue by partner bar chart breaks down individual contribution, supporting partner-level accountability conversations.

The bottom row delivers operational intelligence: a WIP ageing donut chart segments unbilled work into four age bands (0–30, 31–60, 61–90, and 90+ days), flagging the proportion at risk of write-off. Staff utilisation bars show each team member's chargeable percentage against target, colour-coded green, amber, or red. The compliance on-time rate chart tracks statutory deadline performance by filing type, and the debtor ageing bar chart shows how outstanding invoices are distributed across collection windows.

**Key technologies demonstrated:** Power BI visuals, DAX KPI measures, star schema data model, CCH SQL extraction queries.

---

## Screenshot 2 — SQL Queries & Star Schema Data Model

![SQL and Data Model](images/02_sql_datamodel.png)

This screenshot demonstrates the technical foundation that powers the entire platform — the SQL layer and the underlying data model.

On the left, a syntax-highlighted view of one of the six T-SQL extraction queries written for this project. This particular query pulls open WIP transactions from the CCH SQL Server database, joining across the staff, client, and job dimension tables to produce a clean, analysis-ready dataset. The query uses `DATEDIFF` to calculate WIP age in real time, ensuring that every time the Power BI report refreshes, the ageing figures are current. All six queries follow the same pattern: read-only, optimised for Power BI DirectQuery or scheduled import, and safe to run against a live CCH production database.

On the right, the star schema data model shows how all eight tables relate to one another. Four fact tables — WIP transactions, billing invoices, timesheets, and compliance deadlines — sit at the centre, each connected to the shared dimension tables for clients, staff, jobs, and dates. This design ensures that every dashboard, every DAX measure, and every cross-filter in Power BI operates on a consistent, well-structured foundation rather than raw, denormalised exports.

**Key technologies demonstrated:** T-SQL, SQL Server, Power BI data modelling, star schema design, foreign key relationships.

---

## Screenshot 3 — Machine Learning Models & Predictive Analytics

![ML Models](images/03_ml_models.png)

This screenshot presents the machine learning layer of the project, built in Python using scikit-learn and designed to turn historical CCH data into forward-looking predictions.

Three classification models — Logistic Regression, Random Forest, and Gradient Boosting — were trained and evaluated on the task of predicting whether an invoice will be paid late. The ROC curve panel on the top left plots all three models simultaneously, allowing direct comparison of their discrimination ability across all classification thresholds. The feature importance chart identifies which variables drive predictions most strongly, including invoice amount, client age, entity type, and billing month.

The model comparison bar chart in the top right shows 5-fold cross-validated AUC scores with standard deviation bands, providing a statistically honest comparison rather than a single train-test split. The bottom left panel shows the utilisation forecasting model — a Random Forest regressor trained on lagged monthly chargeable hours — with actual versus predicted values plotted over time. The bottom right panel shows the client churn risk score distribution, segmenting the entire client base into Low, Medium, High, and Critical risk bands based on billing decline, payment behaviour, and outstanding balances.

**Key technologies demonstrated:** Python, scikit-learn, RandomForestClassifier, GradientBoostingClassifier, ROC-AUC, cross-validation, time series forecasting, feature engineering.

---

## Screenshot 4 — Full Project Summary Card

![Project Summary](images/04_project_summary.png)

A structured overview of everything built across this project, designed to communicate the full scope at a glance — ideal for a portfolio, CV, or job application context.

The top half shows the complete dataset table, listing all eight synthetic CCH tables with their row counts, column counts, and a plain-English description of what each file represents. This makes it straightforward for anyone reviewing the project to understand the data without needing to open any files. Beside it, the GitHub repository folder tree shows how the project is organised — data, SQL, Power BI, notebooks, and documentation each in their own clean directory, following professional software project conventions.

The bottom row of eight stat cards captures the headline achievements: 9,757 total rows of synthetic data across the dataset, three machine learning models built and evaluated, five Power BI dashboard modules designed, six SQL extraction queries written, thirty-plus DAX measures in the KPI library, four client risk categories, twenty-three Jupyter notebook cells covering the full EDA and ML pipeline, and a complete GitHub-ready full-stack project spanning SQL, Power BI, Python, and Kaggle.

**Key technologies demonstrated:** Project architecture, GitHub repository structure, documentation standards, end-to-end data pipeline design.

---

## Screenshot 5 — WIP & Billing Deep-Dive Dashboard

![WIP and Billing Deep-Dive](images/05_wip_billing_deepdive.png)

A detailed analytical view focused specifically on work in progress and billing performance — the two metrics that most directly determine an accounting firm's financial health.

The stacked bar chart in the top left breaks open WIP by department (Tax, Accounts, Audit) and further segments each department's WIP into four age bands. This immediately reveals which departments are carrying the most aged, at-risk work. Beside it, the quarterly recovery rate trend line tracks the firm's realisation percentage over time, with a shaded area highlighting periods of write-down below 100% — a key indicator of pricing pressure or scope creep.

The billing pipeline waterfall in the middle left is one of the most insightful charts in the project. It follows the full journey of value from gross WIP through unbilled work, gross billing, write adjustments, net billed, amount collected, and remaining outstanding — making visible exactly where revenue is being lost at each stage. The invoice payment days histogram beside it shows the distribution of how long clients actually take to pay, with vertical reference lines at 30, 60, and 90 days and a mean indicator, giving a clear picture of payment culture across the client base.

The bottom row adds client-level granularity: the top 10 clients by open WIP value (colour-coded by whether their WIP exceeds the median risk threshold) and a heatmap showing billed revenue by job type and month, revealing which service lines are most active and whether revenue is evenly distributed across the year.

**Key technologies demonstrated:** Multi-layer bar charts, waterfall analysis, histogram analysis, heatmap visualisation, pandas GroupBy aggregations.

---

## Screenshot 6 — Power BI DAX Measures & KPI Visuals

![Power BI DAX](images/06_powerbi_dax.png)

A close-up view of the Power BI layer — showing the actual DAX code alongside the types of visuals it powers.

The left panel displays a portion of the DAX measure library, with syntax highlighting to distinguish measure names, DAX functions, and table references. Measures shown include `Total Billed`, `YTD Billing`, `Billing YoY Growth %`, `Total WIP Value`, `Recovery Rate %`, and `Utilisation %` — each written to work correctly with Power BI's filter context, time intelligence functions, and cross-report slicers. The full library contains over thirty measures covering every KPI across the five dashboard modules.

The two gauge-style visuals on the right demonstrate how key rates are presented in Power BI — a semi-circular dial showing collection rate against a 92% target, and a matching dial showing staff utilisation against an 85% target, both colour-coded to signal whether performance is on or off track. Below them, the cumulative YTD billing versus budget sparkline shows the firm's revenue trajectory against a straight-line budget pace — a simple but powerful visual for monthly partner reviews. The partner KPI scorecard table on the bottom right consolidates billed revenue, invoice count, collection rate, and average days to pay for each partner, with colour-coded cells making performance comparisons instant.

**Key technologies demonstrated:** DAX, Power BI Desktop, time intelligence functions, TOTALYTD, DIVIDE, CALCULATE, KPI gauge design, scorecard tables.

---

## Screenshot 7 — ML Confusion Matrices & Model Evaluation

![ML Confusion Matrices](images/07_ml_confusion.png)

A rigorous evaluation of the three late payment classification models, going beyond simple accuracy to present a thorough picture of each model's strengths and failure modes.

The top row shows a confusion matrix for each of the three models — Logistic Regression, Random Forest, and Gradient Boosting — displayed side by side for direct comparison. Each matrix shows the count of true positives, true negatives, false positives, and false negatives, with AUC, precision, recall, and F1 score displayed in the title. For a business use case like late payment prediction, the balance between false positives (flagging a good payer as risky) and false negatives (missing a genuinely late payer) is critical, and this view makes that trade-off transparent.

The bottom left precision-recall curve panel complements the ROC analysis by showing model performance across all classification thresholds — particularly useful when the dataset has class imbalance between on-time and late payers. The feature importance comparison chart beside it plots Random Forest and Gradient Boosting importances side by side, revealing whether both models agree on which features matter most. Finally, the performance summary table consolidates all evaluation metrics in one place, with a key insight callout noting that live CCH data would be expected to push AUC above 0.75 given richer feature signal.

**Key technologies demonstrated:** Confusion matrix analysis, precision-recall curves, average precision score, feature importance comparison, model evaluation best practices.

---

## Screenshot 8 — Client Risk & Debtor Analysis Dashboard

![Client Risk and Debtors](images/08_client_risk_debtor.png)

The most strategically valuable dashboard in the project — built to help practice managers identify which clients need attention before problems become serious.

The risk scatter matrix in the top left plots every active client by their average days to pay (x-axis) against their total outstanding balance (y-axis), colour-coded by risk band. Clients in the top-right quadrant — high outstanding and slow payment — are immediately visible as Critical or High risk. Beside it, the stacked bar chart breaks the risk distribution down by entity type, showing whether Limited Companies, Sole Traders, or Partnerships tend to carry higher risk profiles in this practice.

The debtor ageing waterfall in the middle left shows the full outstanding book segmented into five age bands, with both the monetary value and invoice count displayed above each bar — giving collectors both a financial priority and a workload estimate. The regional payment behaviour chart beside it compares average days to pay and outstanding percentage across all six regions, using a dual-axis design to show both metrics together without either dominating.

The bottom half delivers client-level actionability. The top eight at-risk clients table lists each client's name, risk band, score, outstanding balance, average days to pay, and revenue decline percentage — everything a partner needs to prioritise a client conversation. The risk score histogram at the bottom right shows the full distribution of risk scores across the client base, colour-coded by band, making it clear how concentrated or spread the risk is across the portfolio.

**Key technologies demonstrated:** Risk scoring methodology, scatter plot analysis, dual-axis charts, debtor ageing, client segmentation, pandas feature engineering.

---

## 🗂️ How These Screenshots Were Created

All eight screenshots were generated programmatically in Python using `matplotlib` and `seaborn`, driven by the synthetic CCH dataset built for this project. Every chart, table, gauge, and heatmap reflects real aggregations and model outputs from the underlying data — not mock-ups or static images.

The full code to reproduce every screenshot is included in the repository at `generate_screenshots.py` and `generate_screenshots2.py`.

| Screenshot | Theme | Charts / Panels |
|---|---|---|
| 01 Executive Dashboard | Light | 4 KPI cards, 6 charts |
| 02 SQL & Data Model | Dark | SQL code view, star schema diagram |
| 03 ML Models Overview | Dark | ROC curves, feature importance, forecasting |
| 04 Project Summary | Dark | Dataset table, repo tree, 8 stat cards |
| 05 WIP & Billing Deep-Dive | Light | 6 analytical charts |
| 06 Power BI DAX Visuals | Dark | DAX code, gauges, sparkline, scorecard |
| 07 ML Confusion Matrices | Dark | 3 confusion matrices, PR curves, comparison |
| 08 Client Risk & Debtors | Light | Risk scatter, ageing, regional, at-risk table |
