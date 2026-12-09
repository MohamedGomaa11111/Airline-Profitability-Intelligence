<div align="center">

<img src="./assets/hero_banner.svg" alt="Airline Profitability & Operational Disruption Intelligence Banner" width="100%" />

<br/>

[![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20NumPy-3776AB?style=for-the-badge&logo=python&logoColor=white)](./build_galaxy_dw.ipynb)
[![SQL Server](https://img.shields.io/badge/SQL%20Server%2017-T--SQL%20%7C%20Window%20Functions-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](./07_SQL_Insights/airline_executive_insights.sql)
[![Power BI](https://img.shields.io/badge/Power%20BI-PBIP%20%7C%20DAX%20%7C%20HTML%2FSVG-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](./Airline_Profitability_Dashboard.pbix)
[![Galaxy Schema](https://img.shields.io/badge/Architecture-Galaxy%20Schema-00F5D4?style=for-the-badge&labelColor=0B132B)](./04_Processed_DW)
[![Executive PDF](https://img.shields.io/badge/Case%20Study-8--Page%20PDF%20Report-10B981?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](./Airline_Profitability_Executive_Report.pdf)

<p>
  <a href="#-live-executive-telemetry">Telemetry</a> •
  <a href="#-command-center-live-preview">Dashboard Reel</a> •
  <a href="#-analytical-deep-dive--hypotheses">Deep-Dive Insights</a> •
  <a href="#%EF%B8%8F-phase-1-python-etl--galaxy-schema">Python &amp; Schema</a> •
  <a href="#%EF%B8%8F-phase-2-sql-server-diagnostics">SQL Diagnostics</a> •
  <a href="#-phase-3-power-bi-semantic-model--visuals">Power BI &amp; DAX</a> •
  <a href="#-strategic-recommendations">Recommendations</a>
</p>

</div>

---

An end-to-end **Data Analytics & Business Intelligence Case Study** quantifying how flight delays and cancellations erode airline network profitability across the U.S. domestic aviation market.

By integrating **U.S. Bureau of Transportation Statistics (BTS)** cost/fuel schedules (`Form 41`), T-100 capacity segments, airport geospatial metadata, and flight-level on-time telemetry into a conformed **Galaxy Data Warehouse**, this project links **route unit economics** (`220,598` segments) directly to **flight-level disruption diagnostics** (`1,044,631` scheduled flights).

> 📄 **Read the Full 8-Page Executive Case Study:** [**`Airline_Profitability_Executive_Report.pdf`**](./Airline_Profitability_Executive_Report.pdf)

---

## 📡 Live Executive Telemetry

<div align="center">
  <img src="./assets/kpi_telemetry.svg" alt="Animated Executive KPI Telemetry & Airspace Radar" width="100%" />
</div>

<br/>

<div align="center">
  <img src="./assets/pipeline_flow.svg" alt="Animated End-to-End Analytics Pipeline Flow" width="100%" />
</div>

---

## 🎬 Command Center Live Preview

<div align="center">
  <img src="./assets/dashboard_showcase.gif" alt="Power BI Executive Command Center Animated Showcase" width="100%" />
  <br/>
  <sub><i>Interactive Power BI Command Center cycling between <b>Page 1: Executive Overview</b> and <b>Page 2: Operational Disruption Profile</b></i></sub>
</div>

---

## 🔍 Analytical Deep-Dive & Hypotheses

Traditional airline reporting evaluates route revenue separately from flight-level delays, masking margin leakage. This project tests three core business hypotheses:

| Hypothesis | Analytical Question | Quantitative Verdict |
| :--- | :--- | :--- |
| **H1 • Spatial Pareto** | Are network delays concentrated in specific hubs? | **Validated:** Top 10 airports drive **36.76%** of delays; **DCA** is a severity outlier at **21.75 min** avg delay (**$2,279/flight** vs. `$1,211` at `DEN`). |
| **H2 • Diurnal Cascade** | Do early delays snowball across daily rotations? | **Validated:** Using `LAG()`, delay rates escalate monotonically from **12.01%** (`05:00`) to **22.78%** (`16:00`), peaking **Thursday & Sunday** (`21.8%`). |
| **H3 • Controllability** | Is the `$1.28B` loss mainly weather or controllable? | **Validated:** **70.85%** of delay minutes (**$905.65M**) are internally controllable (`Late Aircraft + Carrier`), while **83.29%** of cancellations are weather-driven. |

<br/>

<div align="center">
  <img src="./assets/insights_animated.svg" alt="Animated Delay Cost Attribution and Haul Vulnerability" width="100%" />
</div>

### 1. Haul-Category Unit Economics vs. Disruption Drag
| Haul Segment | Est. Revenue | Op Margin % | Load Factor | Flights | OTP % | Avg Delay | Disruption Cost | Cost / Rev % |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Short-Haul (<500 mi)** | `$10.83B` | `56.3%` | **`74.5%`** | `353,078` | `78.4%` | `14.7m` | `$454.5M` | **`4.20%`** |
| **Medium-Haul (500–1,500 mi)** | **`$60.47B`** | `59.1%` | `79.9%` | `557,671` | **`78.0%`** | `14.8m` | `$684.6M` | `1.13%` |
| **Long-Haul (>1,500 mi)** | `$44.26B` | **`61.3%`** | **`84.8%`** | `133,882` | **`80.5%`** | **`13.7m`** | `$139.1M` | **`0.31%`** |

> 💡 **Analyst Insight:** Short-haul routes suffer a **13.5x heavier disruption-to-revenue drag (`4.20%`)** than long-haul routes (`0.31%`) while operating at `10.3 pts` lower load factor.

### 2. Top 8 Carriers Integrated Profitability & Controllability Matrix
| Carrier | Est. Revenue | Op Margin % | Disruption $ | Erosion % | Net Margin % | OTP % | Load Factor | Controllable Delay % |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **DL** • Delta Air Lines | `$20.53B` | `60.6%` | `$179.0M` | `1.44%` | **`59.8%`** | `79.1%` | **`82.7%`** | `71.0%` |
| **AA** • American Airlines | `$20.03B` | `60.7%` | **`$198.5M`** | `1.63%` | `59.7%` | `78.1%` | `81.5%` | **`76.1%`** |
| **WN** • Southwest Airlines | `$19.56B` | `57.5%` | `$160.3M` | `1.43%` | `56.6%` | **`82.7%`** | `74.3%` | `75.0%` |
| **UA** • United Airlines | `$19.19B` | `60.4%` | `$116.4M` | **`1.00%`** | **`59.8%`** | **`80.9%`** | `81.5%` | `65.7%` |
| **AS** • Alaska Airlines | `$6.94B` | `60.4%` | **`$30.3M`** | **`0.72%`** | **`60.0%`** | `79.4%` | `80.2%` | `64.2%` |
| **B6** • JetBlue Airways | `$5.25B` | `60.3%` | `$55.0M` | `1.74%` | `59.3%` | `72.0%` | `80.8%` | `70.4%` |
| **F9** • Frontier Airlines | `$4.26B` | `58.4%` | `$51.3M` | **`2.06%`** | `57.2%` | `73.0%` | `77.9%` | **`77.6%`** |
| **NK** • Spirit Airlines | `$4.00B` | `58.4%` | `$35.7M` | `1.53%` | `57.5%` | `79.8%` | `77.5%` | `49.5%` |

---

## ⚙️ Phase 1: Python ETL & Galaxy Schema

Implemented in [`build_galaxy_dw.ipynb`](./build_galaxy_dw.ipynb) using **Pandas**, **NumPy**, and **ZipFile** to consolidate raw BTS datasets (`01_Raw_Costs`, `02_Raw_T100`, `03_Raw_OnTime`) into 6 cleansed DW tables (`04_Processed_DW/`).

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

<details>
<summary><b>🔬 Click to expand Financial Modeling Equations & Data Quality Audit Log (0 Nulls Verified)</b></summary>

### Financial & Disruption Engineering Formulas
```python
FUEL_PRICE_PER_GAL       = TDOLLARS / TGALLONS  # fallback $2.65/gal when unreported
ASM                      = SEATS * DISTANCE
RPM                      = PASSENGERS * DISTANCE
LOAD_FACTOR              = PASSENGERS / SEATS
EST_REVENUE_USD          = RPM * 0.145
EST_FUEL_COST_USD        = ASM * 0.018 * FUEL_PRICE_PER_GAL
EST_OPERATING_MARGIN_USD = EST_REVENUE_USD - EST_FUEL_COST_USD
EST_DISRUPTION_COST_USD  = np.where(IS_DELAYED_15 == 1, ARR_DELAY_NEW * 75.0, 0) + np.where(CANCELLED == 1, 8500.0, 0)
```

### Final DW Cleansing & Audit Summary
| Output Table | Rows | Cols | Quality & Standardization Applied |
| :--- | :---: | :---: | :--- |
| `Dim_Airlines.csv` | `103` | `3` | Standardized `CarrierCode`, imputed 95 missing `AnnualDirectOpCost_K` to `0.00`, `0` duplicates |
| `Dim_Airports.csv` | `2,036` | `7` | Filtered US IATA airports with valid coordinates, stripped `US-` prefix |
| `Dim_Routes.csv` | `30,398` | `5` | Purged `470` zero-distance anomalies, bucketed `HaulCategory` |
| `Dim_Date.csv` | `59` | `7` | Continuous calendar `2025-01-01` to `2025-02-28` with `IsWeekend` flags |
| `Fact_Network_Economics.csv` | `220,598` | `16` | Removed **`31,842`** zero-seat/zero-distance anomalies, bounded `LOAD_FACTOR` to `[0, 1.0]` |
| `Fact_Flight_Operations.csv` | `1,044,631` | `25` | Engineered `DEP_HOUR` (`0–23`), normalized `CANCELLATION_CODE`, verified FK integrity (**0 Nulls**) |

</details>

---

## 🗄️ Phase 2: SQL Server Diagnostics

Executed on **SQL Server 17 (`Airline_Profitability_DW`)** via [`07_SQL_Insights/airline_executive_insights.sql`](./07_SQL_Insights/airline_executive_insights.sql).

<div align="center">
  <img src="./assets/sql_showcase.gif" alt="SQL Server SSMS Diagnostics Animated Reel" width="96%" />
  <br/>
  <sub><i>Animated walkthrough of all 4 diagnostic T-SQL queries executed in SSMS</i></sub>
</div>

<br/>

### SSMS Query Outputs Gallery

<table>
  <tr>
    <td width="50%" align="center">
      <b>01 • Top 10 Disrupted Airports (36.76% Share)</b><br/>
      <sub><code>CTE</code> + <code>DENSE_RANK()</code> + Running <code>SUM() OVER()</code></sub><br/><br/>
      <img src="./08_SQL%20Imge/1.png" alt="SQL Query 1 - Top 10 Disrupted Airports" width="100%"/>
    </td>
    <td width="50%" align="center">
      <b>02 • Hourly Delay Escalation (12.01% → 22.78%)</b><br/>
      <sub><code>CTE</code> + <code>LAG() OVER (ORDER BY DEP_HOUR)</code></sub><br/><br/>
      <img src="./08_SQL%20Imge/2.png" alt="SQL Query 2 - Hourly Delay Escalation Trend" width="100%"/>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <b>03 • Carrier Controllable Delay Mix (70.85% Internal)</b><br/>
      <sub><code>ISNULL()</code> + <code>NULLIF()</code> Ratio Decomposition</sub><br/><br/>
      <img src="./08_SQL%20Imge/3.png" alt="SQL Query 3 - Carrier Controllable Delay Mix" width="100%"/>
    </td>
    <td width="50%" align="center">
      <b>04 • Cancellation Root Causes (83.29% Weather)</b><br/>
      <sub><code>CASE</code> Decoding + Window Share <code>%</code></sub><br/><br/>
      <img src="./08_SQL%20Imge/5.png" alt="SQL Query 4 - Flight Cancellation Root Causes" width="100%"/>
    </td>
  </tr>
</table>

<details>
<summary><b>💻 Click to view full T-SQL Queries (<code>airline_executive_insights.sql</code>)</b></summary>

```sql
-- 1. Top Ten Disrupted Airports
WITH AirportDisruption AS (
    SELECT a.AirportCode, a.City, COUNT(*) AS TotalFlights,
           SUM(CASE WHEN f.ARR_DELAY_NEW >= 15 THEN 1 ELSE 0 END) AS DelayedFlights,
           SUM(f.CANCELLED) AS CancelledFlights,
           ROUND(AVG(CAST(f.ARR_DELAY_NEW AS FLOAT)), 2) AS AvgArrivalDelayMin
    FROM Fact_Flight_Operations f
    JOIN Dim_Routes r ON f.RouteKey = r.RouteKey
    JOIN Dim_Airports a ON r.OriginCode = a.AirportCode
    GROUP BY a.AirportCode, a.City
),
RankedAirports AS (
    SELECT *, DENSE_RANK() OVER (ORDER BY DelayedFlights DESC) AS DisruptionRank,
           CAST(100.0 * DelayedFlights / SUM(DelayedFlights) OVER () AS DECIMAL(5,2)) AS PctOfTotalDelays,
           CAST(100.0 * SUM(DelayedFlights) OVER (ORDER BY DelayedFlights DESC) / SUM(DelayedFlights) OVER () AS DECIMAL(5,2)) AS CumulativeDelayPct
    FROM AirportDisruption
)
SELECT TOP 10 * FROM RankedAirports ORDER BY DisruptionRank;

-- 2. Hourly Delay Escalation Trend
WITH HourlyMetrics AS (
    SELECT DEP_HOUR, COUNT(*) AS TotalFlights,
           CAST(100.0 * SUM(CASE WHEN ARR_DELAY_NEW >= 15 THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS DelayRatePct,
           ROUND(AVG(CAST(ARR_DELAY_NEW AS FLOAT)), 2) AS AvgDelayMin
    FROM Fact_Flight_Operations WHERE DEP_HOUR IS NOT NULL GROUP BY DEP_HOUR
)
SELECT DEP_HOUR, TotalFlights, DelayRatePct, AvgDelayMin,
       CAST(DelayRatePct - LAG(DelayRatePct) OVER (ORDER BY DEP_HOUR) AS DECIMAL(5,2)) AS HoH_DelayRateChange
FROM HourlyMetrics ORDER BY DEP_HOUR;

-- 3. Carrier Controllable Delay Mix
SELECT TOP 10 f.CarrierCode, COUNT(*) AS TotalFlights,
       SUM(ISNULL(f.CARRIER_DELAY, 0)) AS CarrierDelayMins,
       SUM(ISNULL(f.LATE_AIRCRAFT_DELAY, 0)) AS LateAircraftMins,
       SUM(ISNULL(f.NAS_DELAY, 0)) AS NasDelayMins,
       SUM(ISNULL(f.WEATHER_DELAY, 0)) AS WeatherDelayMins,
       CAST(100.0 * (SUM(ISNULL(f.CARRIER_DELAY, 0)) + SUM(ISNULL(f.LATE_AIRCRAFT_DELAY, 0))) /
       NULLIF(SUM(ISNULL(f.CARRIER_DELAY, 0) + ISNULL(f.LATE_AIRCRAFT_DELAY, 0) + ISNULL(f.NAS_DELAY, 0) + ISNULL(f.WEATHER_DELAY, 0) + ISNULL(f.SECURITY_DELAY, 0)), 0)
       AS DECIMAL(5,2)) AS ControllableDelayPct
FROM Fact_Flight_Operations f
GROUP BY f.CarrierCode
ORDER BY (SUM(ISNULL(f.CARRIER_DELAY, 0)) + SUM(ISNULL(f.LATE_AIRCRAFT_DELAY, 0))) DESC;

-- 4. Flight Cancellation Root Causes
SELECT CASE CANCELLATION_CODE
           WHEN 'A' THEN 'Carrier' WHEN 'B' THEN 'Weather'
           WHEN 'C' THEN 'NAS (National Air System)' WHEN 'D' THEN 'Security' ELSE 'Other'
       END AS CancellationReason,
       COUNT(*) AS CancelledFlights,
       CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS SharePct
FROM Fact_Flight_Operations WHERE CANCELLED = 1
GROUP BY CANCELLATION_CODE ORDER BY CancelledFlights DESC;
```

</details>

---

## 📈 Phase 3: Power BI Semantic Model & Visuals

Engineered as a source-controlled **Power BI Project (`PBIP`)** in [`05_PowerBI/`](./05_PowerBI/) and packaged as [`Airline_Profitability_Dashboard.pbix`](./Airline_Profitability_Dashboard.pbix), featuring custom dark theming ([`Airline_Executive_Theme.json`](./05_PowerBI/Airline_Executive_Theme.json)) and 40+ DAX measures in [`_Measures.tmdl`](./05_PowerBI/Airline_Profitability_Dashboard.SemanticModel/definition/tables/_Measures.tmdl).

### Semantic & Custom Visual Highlights
- **Role-Playing Geospatial Joins:** Uses `USERELATIONSHIP(Dim_Airports[AirportCode], Dim_Routes[DestCode])` to evaluate both origin and destination disruption costs.
- **Dynamic Root-Cause Allocation:** Disconnected `_DelayCauses` parameter table + `SWITCH()` attributes `$1.28B` disruption cost across all 5 delay categories.
- **Custom HTML5/CSS3/SVG Visuals in DAX:**
  - `HTML Executive KPI Strip` — Responsive 6-card CSS Grid with dynamic billion/million formatting & target variance bars.
  - `HTML_OTP_Pulse_Clock` — Animated CSS/SVG airspace radar rotating aircraft heading by `_OTP * 360°` and scaling radar blips by average delay.
  - `SVG_Margin_Bar` — Inline `data:image/svg+xml;utf8` pill progress bars inside the Route Profitability matrix.

<details>
<summary><b>⚡ Click to inspect Key DAX Measures (<code>_Measures.tmdl</code>)</b></summary>

```dax
Net Adjusted Margin = [Operating Margin] - [Total Disruption Cost]

Margin Erosion % = DIVIDE([Total Disruption Cost], [Operating Margin], 0)

On-Time Performance % =
    DIVIDE([Total Scheduled Flights] - [Delayed Flights (15m+)] - [Cancelled Flights], [Total Scheduled Flights], 0)

Dest Airport Disruption Cost =
    CALCULATE([Total Disruption Cost], USERELATIONSHIP(Dim_Airports[AirportCode], Dim_Routes[DestCode]))

Delay Cause Est Cost =
    VAR _TotalCauseMin = [Carrier Delay Min] + [Late Aircraft Delay Min] + [Weather Delay Min] + [NAS Delay Min] + [Security Delay Min]
    RETURN DIVIDE([Delay Cause Minutes], _TotalCauseMin, 0) * [Total Disruption Cost]
```

</details>

### Full-Resolution Power BI Command Center Pages

#### Page 1 — Executive Overview (`01_executive_overview.png`)
![Power BI Executive Overview](./06_Dashboard_Images/01_executive_overview.png)

#### Page 2 — Operational Disruption Profile (`02_operational_disruption.png`)
![Power BI Operational Disruption](./06_Dashboard_Images/02_operational_disruption.png)

---

## 💡 Strategic Recommendations

1. **Break Afternoon Rotation Cascades (`$458.2M` Late Aircraft Pool):** Add `10–15 min` turnaround buffers on `13:00–19:00` rotations at `DEN`, `DFW`, `ATL`, and `ORD`; a `15%` reduction in Late Aircraft delay minutes recovers **~$68.7M** per 2-month winter window.
2. **Targeted Carrier Maintenance & Turnaround Audits (`$447.4M` Carrier Pool):** Prioritize departure-readiness programs at `AA` (`76.1%` controllable / `$198.5M` loss), `WN` (`75.0%`), and `OH`/`F9` (`>77.5%` controllable).
3. **Winter Hub De-Icing & Slot Contingency (`83.29%` Weather Cancellations):** Pre-stage spare aircraft and de-icing crews at `DFW` (`1,915` cancels) and `DCA` (`1,908` cancels / `$2,279` cost per flight) ahead of **Thursday & Sunday** peak demand waves.
4. **Short-Haul Schedule & Yield Rebalancing:** Reassess Short-Haul (`<500 mi`) frequencies where disruption consumes **`4.20%`** of revenue (`13.5x` Long-Haul) and Load Factor sits at `74.5%`.

---

## 🗂️ Repository Structure & Local Reproduction

<details>
<summary><b>📁 Click to expand Full Project Tree & Setup Guide</b></summary>

```text
Airline_Profitability_Project/
├── assets/                                    # Animated SVGs & GIF showcases for README
├── 01_Raw_Costs/                              # BTS Form 41 Fuel (P-12a) & Operating Cost (P-5.1)
├── 02_Raw_T100/                               # BTS T-100 Domestic Segment & airports.csv
├── 03_Raw_OnTime/                             # BTS On-Time Performance Jan–Feb 2025 ZIPs
├── 04_Processed_DW/                           # Cleansed Galaxy Schema CSVs (0 Nulls)
├── 05_PowerBI/                                # Power BI Project (PBIP, TMDL, Custom Theme)
├── 06_Dashboard_Images/                       # High-res Dashboard PNG/JPEG exports
├── 07_SQL_Insights/                           # T-SQL diagnostic script
├── 08_SQL Imge/                               # SSMS execution screenshots
├── Airline_Profitability_Dashboard.pbix       # Packaged Power BI workbook
├── Airline_Profitability_Executive_Report.pdf # 8-page Executive Case Study PDF
├── build_galaxy_dw.ipynb                      # Python ETL & Galaxy Schema notebook
└── README.md
```

1. **Python ETL:** Execute [`build_galaxy_dw.ipynb`](./build_galaxy_dw.ipynb) to generate the 6 cleansed CSVs in `04_Processed_DW/`.
2. **SQL Server:** Load `04_Processed_DW/*.csv` into `Airline_Profitability_DW` and run [`07_SQL_Insights/airline_executive_insights.sql`](./07_SQL_Insights/airline_executive_insights.sql).
3. **Power BI:** Open [`Airline_Profitability_Dashboard.pbix`](./Airline_Profitability_Dashboard.pbix) or [`05_PowerBI/Airline_Profitability_Dashboard.pbip`](./05_PowerBI/Airline_Profitability_Dashboard.pbip) in Power BI Desktop.

</details>
