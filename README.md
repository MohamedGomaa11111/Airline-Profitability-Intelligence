<!-- Animated Wave Header -->
<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:070C1F,52:0F1D42,100:0077B6&height=265§ion=header&text=Airline%20Profitability%20Intelligence&fontSize=38&fontColor=FFFFFF&fontAlignY=30&desc=End-to-End%20Aviation%20Data%20Warehouse%20%7C%20Python%20ETL%20%7C%20SQL%20Server%20%7C%20Power%20BI&descAlignY=47&descSize=15&animation=twinkling" width="100%" />
</p>

<!-- Executive Highlights Strip -->
<p align="center">
  <b>✈️ 1.5M+ Flights Analyzed</b>  • 
  <b>💰 $115.56B Revenue</b>  • 
  <b>💸 $1.28B Disruption Leakage</b>  • 
  <b>🗄️ Galaxy Schema DW</b>  • 
  <b>📊 Power BI Command Center</b>
</p>

<!-- Tech Stack Badges -->
<p align="center">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/T--SQL-0F1D42?style=for-the-badge&logo=databricks&logoColor=00E5FF" />
  <img src="https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=070C1F" />
  <img src="https://img.shields.io/badge/DAX-00B4D8?style=for-the-badge&logo=chartdotjs&logoColor=070C1F" />
</p>

<!-- Quick Action Buttons -->
<p align="center">
  <a href="Airline_Profitability_Executive_Report.pdf">
    <img src="https://img.shields.io/badge/📄_Executive_Case_Study_(PDF)-0F1D42?style=for-the-badge" />
  </a>
  <a href="Airline_Profitability_Dashboard.pbix">
    <img src="https://img.shields.io/badge/📊_Download_Power_BI_(.pbix)-F59E0B?style=for-the-badge" />
  </a>
  <a href="07_SQL_Insights/airline_executive_insights.sql">
    <img src="https://img.shields.io/badge/🗄️_Explore_SQL_Queries-00B4D8?style=for-the-badge" />
  </a>
  <a href="build_galaxy_dw.ipynb">
    <img src="https://img.shields.io/badge/🐍_Python_ETL_Notebook-10B981?style=for-the-badge" />
  </a>
</p>

<!-- Quick Section Navigation -->
<p align="center">
  <a href="#executive-overview">Overview</a>  | 
  <a href="#headline-kpis">KPI Scoreboard</a>  | 
  <a href="#architecture">Architecture & Schema</a>  | 
  <a href="#powerbi-dashboard">Power BI Dashboards</a>  | 
  <a href="#sql-insights">SQL Deep-Dive</a>  | 
  <a href="#recommendations">Recommendations</a>  | 
  <a href="#repo-structure">Repository Map</a>
</p>

---

<a id="executive-overview"></a>
## ✈️ Executive Overview

> [!IMPORTANT]
> **The Business Challenge:** Airlines typically monitor flight delays in operational silos and route profitability in financial silos—hiding how hub bottlenecks, afternoon cascading delays, and controllable turnaround inefficiencies directly erode net operating margins.

**Airline Profitability Intelligence** is an end-to-end **Data Engineering, SQL Warehousing, and Executive Business Intelligence** platform covering **1.5M+ U.S. domestic flights**. By uniting **BTS On-Time Performance**, **T-100 Segment Traffic**, and **Airline Operating Cost** datasets inside a **Galaxy Schema Data Warehouse (`Airline_Profitability_DW`)**, this solution quantifies **$1.28B in direct disruption cost leakage** and translates flight telemetry into concrete margin-recovery actions.

---

<a id="headline-kpis"></a>
## 📊 Headline Financial & Operational KPIs

<p align="center">
  <img src="https://img.shields.io/badge/TOTAL_REVENUE-$115.56B-00E5FF?style=for-the-badge&labelColor=0F1D42" />
  <img src="https://img.shields.io/badge/EST._OPERATING_MARGIN-$68.94B_(59.7%25)-10B981?style=for-the-badge&labelColor=0F1D42" />
  <img src="https://img.shields.io/badge/DISRUPTION_COST-$1.28B_(1.9%25_Erosion)-F59E0B?style=for-the-badge&labelColor=0F1D42" />
  <br/>
  <img src="https://img.shields.io/badge/NET_ADJUSTED_MARGIN-$67.66B_(58.5%25)-38BDF8?style=for-the-badge&labelColor=0F1D42" />
  <img src="https://img.shields.io/badge/ON--TIME_PERFORMANCE-78.5%25-00E5FF?style=for-the-badge&labelColor=0F1D42" />
  <img src="https://img.shields.io/badge/AVG_LOAD_FACTOR-79.1%25-10B981?style=for-the-badge&labelColor=0F1D42" />
</p>

| Metric | Value | Executive & Operational Context |
| :--- | :---: | :--- |
| **Total Revenue** | **$115.56B** | RASM: **$0.118** per Available Seat Mile (ASM) |
| **Est. Operating Margin** | **$68.94B (59.7%)** | Pre-disruption baseline (Fuel Cost: **$46.63B**) |
| **Total Disruption Cost** | **$1.28B** | Direct financial leakage causing **1.9%** operating margin erosion |
| **Net Adjusted Margin** | **$67.66B (58.5%)** | True operating profitability after delay & cancellation costs |
| **On-Time Performance (OTP)** | **78.5%** | Delayed (15m+): **19.3%** \| Cancelled: **2.3%** \| Avg Delay: **14.6 min** |
| **Avg Load Factor** | **79.1%** | **-0.9 pts** vs. 80.0% network utilization target |

---

<a id="architecture"></a>
## 🏗️ End-to-End Architecture & Galaxy Schema

```mermaid
flowchart LR
    A["📂 Raw Aviation Data<br/>BTS On-Time • T-100 • Costs"] --> B["🐍 Python ETL Pipeline<br/>build_galaxy_dw.ipynb"]
    B --> C[("🗄️ SQL Server DW<br/>Airline_Profitability_DW<br/>Galaxy Schema")]
    C --> D["⚡ T-SQL Analytics<br/>Multi-CTEs & Window Functions"]
    C --> E["📊 Power BI Command Center<br/>DAX Cost Modeling & Telemetry"]
    D --> F["📄 Executive Case Study<br/>Strategic Recommendations"]
    E --> F

    style A fill:#0F1D42,stroke:#00E5FF,stroke-width:2px,color:#FFFFFF
    style B fill:#0F1D42,stroke:#38BDF8,stroke-width:2px,color:#FFFFFF
    style C fill:#1E293B,stroke:#F59E0B,stroke-width:2px,color:#FFFFFF
    style D fill:#0F1D42,stroke:#00E5FF,stroke-width:2px,color:#FFFFFF
    style E fill:#0F1D42,stroke:#10B981,stroke-width:2px,color:#FFFFFF
    style F fill:#070C1F,stroke:#F59E0B,stroke-width:2px,color:#FFFFFF
