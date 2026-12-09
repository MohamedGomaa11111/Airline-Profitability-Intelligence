<!-- Animated Wave Header -->
<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:070C1F,55:0F1D42,100:00B4D8&height=230§ion=header&text=Airline%20Profitability%20Intelligence&fontSize=36&fontColor=FFFFFF&fontAlignY=38&desc=End-to-End%20Aviation%20Data%20Warehouse%20%7C%20SQL%20Server%20%7C%20Power%20BI&descAlignY=58&descSize=16&animation=fadeIn" width="100%" />
</p>

<!-- Live Typing Animation -->
<p align="center">
  <a href="https://github.com/MohamedGomaa11111/Airline-Profitability-Intelligence">
    <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=19&duration=3200&pause=1000&color=00E5FF¢er=true&vCenter=true&width=780&lines=%24115.56B+Total+Revenue+%7C+%241.28B+Disruption+Cost+Erosion;Galaxy+Schema+Data+Warehouse+in+Python+%2B+SQL+Server;T-SQL+Multi-CTEs+%2B+Window+Functions+%2B+DAX+Cost+Modeling;78.5%25+On-Time+Performance+%7C+83.29%25+Weather-Driven+Cancellations" alt="Typing SVG" />
  </a>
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

<!-- Quick Action Links -->
<p align="center">
  <a href="Airline_Profitability_Executive_Report.pdf">
    <img src="https://img.shields.io/badge/📄_Read_Executive_Case_Study_(PDF)-0F1D42?style=for-the-badge&logoColor=white" />
  </a>
  <a href="Airline_Profitability_Dashboard.pbix">
    <img src="https://img.shields.io/badge/📊_Download_Power_BI_(.pbix)-F59E0B?style=for-the-badge&logoColor=070C1F" />
  </a>
  <a href="07_SQL_Insights/airline_executive_insights.sql">
    <img src="https://img.shields.io/badge/🗄️_View_SQL_Scripts-00B4D8?style=for-the-badge&logoColor=070C1F" />
  </a>
</p>

---

## ✈️ Executive Overview

An end-to-end **Data Engineering, SQL Warehousing, and Business Intelligence** platform engineered to bridge the gap between flight operations and financial profitability across U.S. domestic aviation networks. By integrating **BTS On-Time Performance**, **T-100 Segment Traffic**, and **Airline Operating Cost** datasets into a **Galaxy Schema Data Warehouse**, this solution quantifies how operational delays and cancellations erode airline operating margins down to the carrier, hub, and route level.

---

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

| Metric | Value | Executive Context |
| :--- | :---: | :--- |
| **Total Revenue** | **$115.56B** | RASM: **$0.118** per Available Seat Mile (ASM) |
| **Est. Operating Margin** | **$68.94B (59.7%)** | Pre-disruption margin (Fuel Cost: **$46.63B**) |
| **Total Disruption Cost** | **$1.28B** | Direct financial leakage causing **1.9%** margin erosion |
| **Net Adjusted Margin** | **$67.66B (58.5%)** | True operating profitability after delay & cancellation costs |
| **On-Time Performance (OTP)** | **78.5%** | Delayed (15m+): **19.3%** \| Cancelled: **2.3%** \| Avg Delay: **14.6 min** |
| **Avg Load Factor** | **79.1%** | **-0.9 pts** vs. 80.0% network utilization target |

---

## 🏗️ End-to-End Architecture Pipeline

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
