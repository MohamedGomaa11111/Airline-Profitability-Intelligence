# ✈️ Airline Profitability & Operational Disruption Intelligence

![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20NumPy-3776AB?style=for-the-badge&logo=python&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server%2017-T--SQL%20%7C%20Window%20Functions-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-PBIP%20%7C%20DAX%20%7C%20HTML%2FSVG-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Data Modeling](https://img.shields.io/badge/Architecture-Galaxy%20Schema-00F5D4?style=for-the-badge)

An end-to-end **Data Analytics & Business Intelligence case study** quantifying how operational flight delays and cancellations erode airline network profitability across the U.S. domestic aviation market.

By integrating **U.S. Bureau of Transportation Statistics (BTS)** financial schedules, T-100 capacity segments, airport geospatial metadata, and flight-level on-time telemetry into a conformed **Galaxy Data Warehouse**, this project bridges the gap between **route unit economics** (`220,598` route-carrier-month segments) and **operational disruption diagnostics** (`1,044,631` scheduled flights).

> 📄 **Full Executive Case Study PDF:** [Airline_Profitability_Executive_Report.pdf](./Airline_Profitability_Executive_Report.pdf) — an 8-page executive report covering methodology, quantitative segmentation, SQL diagnostics, Power BI architecture, and strategic recommendations.

---

## 📊 Executive KPI Snapshot

| Metric | Verified Value | Analytical Context |
| :--- | :---: | :--- |
| **Total Est. Revenue** | **$115.56B** | `$0.118` RASM across `797.0B` RPM (`2025` T-100 network) |
| **Est. Fuel Cost** | **$46.63B** | `$0.048` Fuel CASM derived from Form 41 P-12a monthly fuel prices |
| **Est. Operating Margin** | **$68.94B (59.7%)** | Gross network margin before operational disruption deductions |
| **Total Disruption Cost** | **$1.28B** | `$1,278.2M` delay & cancellation loss (**1.85%** margin erosion) |
| **Net Adjusted Margin** | **$67.66B (58.5%)** | `Operating Margin - Total Disruption Cost` |
| **On-Time Performance (OTP)** | **78.5%** | `819,682` on-time \| `19.3%` delayed (`201,232`) \| `2.3%` cancelled (`23,717`) |
| **Avg Load Factor** | **79.1%** | `848.4M` passengers / `1.07B` seats (`-0.9 pts` vs. `80.0%` target) |

---

## 🎯 Analytical Problem Framing & Hypotheses Tested

Traditional airline reporting analyzes route profitability separately from flight-level delay telemetry, hiding how operational bottlenecks compress net margins. This analysis tests three core hypotheses:

1. **Hypothesis 1 — Spatial Pareto Concentration:** *Are network delays concentrated in a small cluster of congested hubs?*
   - **Validated:** Top 10 origin airports account for **36.76%** of all delayed flights nationwide (`DEN`, `ATL`, `DFW`, `ORD`, `CLT` lead volume), while `DCA` emerges as a severity outlier at **21.75 min** avg delay and **$2,279 disruption cost/flight** (vs. `$1,211` at `DEN`).
2. **Hypothesis 2 — Diurnal Rotation Cascade:** *Do early-morning operational slips compound across daily aircraft rotations?*
   - **Validated:** Using SQL `LAG()` hour-over-hour tracking, arrival delay rates climb monotonically from **12.01%–12.22%** (`05:00–06:00`) to **20.02%** (`13:00`) and **22.78%** (`16:00`), peaking on **Thursday (`21.82%`)** and **Sunday (`21.81%`)**.
3. **Hypothesis 3 — Controllability vs. Exogenous Shocks:** *Is the `$1.28B` disruption loss primarily weather-driven or operationally controllable?*
   - **Validated:** **70.85%** of all delay minutes (`10.17M` mins / **~$905.65M**) stem from internally controllable causes (`Late Aircraft` + `Carrier Delay`), whereas **83.29%** of flight cancellations (`19,753` of `23,717`) are weather-driven.

---

## 🗂️ Repository Structure

```text
Airline_Profitability_Project/
├── 01_Raw_Costs/                              # BTS Form 41 Fuel (P-12a) & Operating Cost (P-5.1) CSVs
├── 02_Raw_T100/                               # BTS T-100 Domestic Segment capacity data & airports.csv
├── 03_Raw_OnTime/                             # BTS On-Time Performance Jan–Feb 2025 ZIP archives
├── 04_Processed_DW/                           # Cleansed Galaxy Schema CSVs (0 Nulls, 0 Duplicates)
│   ├── Dim_Airlines.csv                       # 103 carriers + Form 41 direct operating costs
│   ├── Dim_Airports.csv                       # 2,036 US airports with IATA codes & coordinates
│   ├── Dim_Date.csv                           # 59 calendar days (2025-01-01 to 2025-02-28)
│   ├── Dim_Routes.csv                         # 30,398 routes bucketed into Short/Med/Long haul
│   ├── Fact_Network_Economics.csv             # 220,598 monthly route-carrier economic records
│   └── Fact_Flight_Operations.csv             # 1,044,631 flight-level delay & disruption records
├── 05_PowerBI/                                # Power BI Project (PBIP) source-controlled artifacts
│   ├── Airline_Profitability_Dashboard.pbip
│   ├── Airline_Executive_Theme.json           # Custom Dark Command-Center theme
│   ├── Airline_Profitability_Dashboard.Report/
│   └── Airline_Profitability_Dashboard.SemanticModel/
│       └── definition/tables/_Measures.tmdl   # 40+ DAX measures including HTML5 & SVG visuals
├── 06_Dashboard_Images/                       # Final Power BI dashboard exports
│   ├── 01_executive_overview.png
│   └── 02_operational_disruption.png
├── 07_SQL_Insights/
│   └── airline_executive_insights.sql         # Analytical T-SQL queries (CTEs & Window Functions)
├── 08_SQL Imge/                               # SSMS query & execution result screenshots
│   ├── 1.png                                  # Top 10 Disrupted Airports
│   ├── 2.png                                  # Hourly Delay Escalation Trend
│   ├── 3.png                                  # Carrier Controllable Delay Mix
│   └── 5.png                                  # Flight Cancellation Root Causes
├── Airline_Profitability_Dashboard.pbix       # Packaged Power BI workbook
├── Airline_Profitability_Executive_Report.pdf # 8-page Executive Case Study PDF
└── build_galaxy_dw.ipynb                      # Python ETL, feature engineering & DW audit notebook
```

---

## ⚙️ Phase 1: Python ETL, Unit Economics & Galaxy Schema

Implemented in [`build_galaxy_dw.ipynb`](./build_galaxy_dw.ipynb) using **Pandas**, **NumPy**, and **ZipFile**.

### Financial & Disruption Modeling Equations
- **Carrier Fuel Rate:** `FUEL_PRICE_PER_GAL = TDOLLARS / TGALLONS` (fallback `$2.65/gal` when missing)
- **Capacity & Traffic:** `ASM = SEATS * DISTANCE`, `RPM = PASSENGERS * DISTANCE`, `LOAD_FACTOR = PASSENGERS / SEATS`
- **Network Economics:**
  - `EST_REVENUE_USD = RPM * 0.145` (`$0.145` yield per RPM)
  - `EST_FUEL_COST_USD = ASM * 0.018 * FUEL_PRICE_PER_GAL`
  - `EST_OPERATING_MARGIN_USD = EST_REVENUE_USD - EST_FUEL_COST_USD`
- **Flight Disruption Penalty:**
  - `EST_DISRUPTION_COST_USD = (ARR_DELAY_NEW * $75 if Delayed >= 15m) + ($8,500 if Cancelled)`

### Galaxy Schema Architecture

```mermaid
erDiagram
    Dim_Airlines ||--o{ Fact_Network_Economics : "CarrierCode"
    Dim_Airlines ||--o{ Fact_Flight_Operations : "CarrierCode"
    Dim_Routes ||--o{ Fact_Network_Economics : "RouteKey"
    Dim_Routes ||--o{ Fact_Flight_Operations : "RouteKey"
    Dim_Date ||--o{ Fact_Flight_Operations : "DateKey"
    Dim_Airports ||--o{ Dim_Routes : "OriginCode (Active)"
    Dim_Airports ||..o{ Dim_Routes : "DestCode (Inactive / USERELATIONSHIP)"

    Fact_Network_Economics {
        int YEAR
        int MONTH
        string CarrierCode
        string RouteKey
        float SEATS
        float PASSENGERS
        float LOAD_FACTOR
        float ASM
        float RPM
        float EST_REVENUE_USD
        float EST_FUEL_COST_USD
        float EST_OPERATING_MARGIN_USD
    }
    Fact_Flight_Operations {
        int DateKey
        int DEP_HOUR
        string CarrierCode
        string RouteKey
        float ARR_DELAY_NEW
        int IS_DELAYED_15
        float CANCELLED
        string CANCELLATION_CODE
        float EST_DISRUPTION_COST_USD
    }
    Dim_Airlines {
        string CarrierCode PK
        string CarrierName
        float AnnualDirectOpCost_K
    }
    Dim_Routes {
        string RouteKey PK
        string OriginCode
        string DestCode
        int DistanceMiles
        string HaulCategory
    }
    Dim_Airports {
        string AirportCode PK
        string AirportName
        string City
        string StateCode
    }
    Dim_Date {
        int DateKey PK
        date FullDate
        string DayOfWeek
        int IsWeekend
    }
```

### Data Quality Audit Summary
- **Anomaly Filtering:** Removed **31,842** invalid `Fact_Network_Economics` records (`SEATS <= 0`, `DISTANCE <= 0`, or `DEPARTURES_PERFORMED <= 0`) and **470** zero-distance routes.
- **Standardization & Integrity:** Engineered `DEP_HOUR` (`0–23`), bounded `LOAD_FACTOR` to `[0, 1.0]`, normalized null `CANCELLATION_CODE` values to `Not Cancelled`, verified foreign-key alignment across all dimensions, and confirmed **0 remaining nulls** and **0 duplicate keys**.

---

## 🔍 Quantitative Segmentation & Carrier Benchmarking

### 1. Haul-Category Economics vs. Disruption Drag
| Haul Segment | Est. Revenue | Op Margin % | Load Factor | Flights | OTP % | Avg Delay | Disruption Cost | Cost / Rev % |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Short-Haul (<500 mi)** | $10.83B | 56.3% | **74.5%** | 353,078 | 78.4% | 14.7m | $454.5M | **4.20%** |
| **Medium-Haul (500–1,500 mi)** | **$60.47B** | 59.1% | 79.9% | 557,671 | **78.0%** | 14.8m | $684.6M | 1.13% |
| **Long-Haul (>1,500 mi)** | $44.26B | **61.3%** | **84.8%** | 133,882 | **80.5%** | **13.7m** | $139.1M | **0.31%** |

> **Key Finding:** Short-haul routes experience a **13.5x heavier disruption-to-revenue drag (`4.20%`)** than long-haul routes (`0.31%`) while running at `10.3 pts` lower load factor.

### 2. Top 8 Carriers Integrated Scorecard
| Carrier | Est. Revenue | Op Margin % | Disruption $ | Erosion % | Net Margin % | OTP % | Load Factor | Controllable Delay % |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **DL** • Delta Air Lines | $20.53B | 60.6% | $179.0M | 1.44% | **59.8%** | 79.1% | **82.7%** | 71.0% |
| **AA** • American Airlines | $20.03B | 60.7% | **$198.5M** | 1.63% | 59.7% | 78.1% | 81.5% | **76.1%** |
| **WN** • Southwest Airlines | $19.56B | 57.5% | $160.3M | 1.43% | 56.6% | **82.7%** | 74.3% | 75.0% |
| **UA** • United Airlines | $19.19B | 60.4% | $116.4M | **1.00%** | **59.8%** | **80.9%** | 81.5% | 65.7% |
| **AS** • Alaska Airlines | $6.94B | 60.4% | **$30.3M** | **0.72%** | **60.0%** | 79.4% | 80.2% | 64.2% |
| **B6** • JetBlue Airways | $5.25B | 60.3% | $55.0M | 1.74% | 59.3% | 72.0% | 80.8% | 70.4% |
| **F9** • Frontier Airlines | $4.26B | 58.4% | $51.3M | **2.06%** | 57.2% | 73.0% | 77.9% | **77.6%** |
| **NK** • Spirit Airlines | $4.00B | 58.4% | $35.7M | 1.53% | 57.5% | 79.8% | 77.5% | 49.5% |

---

## 🗄️ Phase 2: SQL Server Diagnostics (`Airline_Profitability_DW`)

All diagnostic queries are stored in [`07_SQL_Insights/airline_executive_insights.sql`](./07_SQL_Insights/airline_executive_insights.sql) and executed in SQL Server Management Studio (SSMS).

### 1. Top Ten Disrupted Airports (`CTE` + `DENSE_RANK()` + Cumulative `SUM() OVER()`)
Top 10 hubs (`DEN`, `ATL`, `DFW`, `ORD`, `CLT`, `DCA`, `BOS`, `MCO`, `LAS`, `DTW`) drive **36.76%** of all delayed flights; `DCA` logs the highest average arrival delay (**21.75 min**).

![SQL Query 1 - Top Ten Disrupted Airports](08_SQL%20Imge/1.png)

### 2. Hourly Delay Escalation Trend (`CTE` + `LAG() OVER (ORDER BY DEP_HOUR)`)
Tracks Hour-over-Hour (`HoH_DelayRateChange`) propagation from **12.01%** at `05:00` to **20.02%** at `13:00` and **22.78%** by `16:00` due to compounding aircraft turnarounds.

![SQL Query 2 - Hourly Delay Escalation Trend](08_SQL%20Imge/2.png)

### 3. Carrier Controllable Delay Mix (`ISNULL()` + `NULLIF()`)
Quantifies internal delay share `(CARRIER_DELAY + LATE_AIRCRAFT_DELAY) / Total Delay Mins`: `AA` (`76.13%`), `WN` (`75.02%`), `OH` (`77.90%`), and `F9` (`77.57%`) carry high internally addressable delay proportions.

![SQL Query 3 - Carrier Controllable Delay Mix](08_SQL%20Imge/3.png)

### 4. Flight Cancellation Root Causes (`CASE` + Window Share `%`)
Decomposes all `23,717` cancelled flights: **Weather (`B`) 83.29%** (`19,753`), **Carrier (`A`) 13.49%** (`3,200`), **NAS (`C`) 3.19%** (`756`), and **Security (`D`) 0.03%** (`8`).

![SQL Query 4 - Flight Cancellation Root Causes](08_SQL%20Imge/5.png)

---

## 📈 Phase 3: Power BI Semantic Model & Executive Command Center

Built as a PBIP project ([`05_PowerBI/`](./05_PowerBI/)) and packaged workbook ([`Airline_Profitability_Dashboard.pbix`](./Airline_Profitability_Dashboard.pbix)) with 40+ DAX measures in [`_Measures.tmdl`](./05_PowerBI/Airline_Profitability_Dashboard.SemanticModel/definition/tables/_Measures.tmdl).

### Advanced DAX & Custom Visual Engineering
- **Role-Playing Airport Relationship:** Uses `USERELATIONSHIP(Dim_Airports[AirportCode], Dim_Routes[DestCode])` to toggle between origin and destination disruption profiling.
- **Dynamic Cost Attribution:** Disconnected `_DelayCauses` table + `SWITCH()` measure (`Delay Cause Est Cost`) maps total disruption dollars proportionally across all 5 delay causes.
- **Custom HTML5/SVG Rich Visuals in DAX:**
  - `HTML Executive KPI Strip`: Responsive 6-card CSS Grid with dynamic billion/million formatting and target variance indicators.
  - `HTML_OTP_Pulse_Clock`: Animated SVG airspace telemetry radar whose aircraft heading rotates by `_OTP * 360°` and whose traffic blips scale with average arrival delay.
  - `SVG_Margin_Bar`: Inline `data:image/svg+xml;utf8` (`ImageUrl`) pill progress bars inside the Route Profitability matrix.

### Page 1 — Executive Overview
![Power BI Executive Overview](06_Dashboard_Images/01_executive_overview.png)

### Page 2 — Operational Disruption Profile
![Power BI Operational Disruption](06_Dashboard_Images/02_operational_disruption.png)

---

## 💡 Strategic Recommendations

1. **Break Afternoon Rotation Cascades (`$458.2M` Late Aircraft Pool):** Add 10–15 minute turnaround buffers on 13:00–19:00 rotations at `DEN`, `DFW`, `ATL`, and `ORD`; a 15% reduction in Late Aircraft delay minutes recovers **~$68.7M** per 2-month winter window.
2. **Targeted Carrier Turnaround & Maintenance Audits (`$447.4M` Carrier Pool):** Prioritize internal departure-readiness improvements at `AA` (`76.1%` controllable / `$198.5M` loss), `WN` (`75.0%`), and `OH`/`F9` (`>77.5%` controllable).
3. **Winter Hub De-Icing & Slot Contingency (`83.29%` Weather Cancellations):** Pre-stage spare aircraft and de-icing crews at `DFW` (`1,915` cancels) and `DCA` (`1,908` cancels / `$2,279` cost per flight) ahead of Thursday/Sunday peak demand waves.
4. **Short-Haul Yield & Frequency Rebalancing:** Reassess Short-Haul (`<500 mi`) schedules where disruption consumes `4.20%` of revenue (`13.5x` Long-Haul) and Load Factor averages `74.5%`.

---

## 🚀 How to Reproduce Locally

1. **Run Python ETL:** Open and execute [`build_galaxy_dw.ipynb`](./build_galaxy_dw.ipynb) to process raw BTS files into `04_Processed_DW/`.
2. **Load SQL Server DW:** Import the 6 CSVs from `04_Processed_DW/` into a SQL Server database named `Airline_Profitability_DW`, then run [`07_SQL_Insights/airline_executive_insights.sql`](./07_SQL_Insights/airline_executive_insights.sql).
3. **Open Power BI Dashboard:** Open [`Airline_Profitability_Dashboard.pbix`](./Airline_Profitability_Dashboard.pbix) or [`05_PowerBI/Airline_Profitability_Dashboard.pbip`](./05_PowerBI/Airline_Profitability_Dashboard.pbip) in Power BI Desktop (Developer Mode enabled for PBIP).
