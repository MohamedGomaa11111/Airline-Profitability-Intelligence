-- Top Ten Disrupted Airports
WITH AirportDisruption AS (
    SELECT 
        a.AirportCode,
        a.City,
        COUNT(*) AS TotalFlights,
        SUM(CASE WHEN f.ARR_DELAY_NEW >= 15 THEN 1 ELSE 0 END) AS DelayedFlights,
        SUM(f.CANCELLED) AS CancelledFlights,
        ROUND(AVG(CAST(f.ARR_DELAY_NEW AS FLOAT)), 2) AS AvgArrivalDelayMin
    FROM Fact_Flight_Operations f
    JOIN Dim_Routes r ON f.RouteKey = r.RouteKey
    JOIN Dim_Airports a ON r.OriginCode = a.AirportCode
    GROUP BY a.AirportCode, a.City
),
RankedAirports AS (
    SELECT 
        *,
        DENSE_RANK() OVER (ORDER BY DelayedFlights DESC) AS DisruptionRank,
        CAST(100.0 * DelayedFlights / SUM(DelayedFlights) OVER () AS DECIMAL(5,2)) AS PctOfTotalDelays,
        CAST(100.0 * SUM(DelayedFlights) OVER (ORDER BY DelayedFlights DESC) / SUM(DelayedFlights) OVER () AS DECIMAL(5,2)) AS CumulativeDelayPct
    FROM AirportDisruption
)
SELECT TOP 10 *
FROM RankedAirports
ORDER BY DisruptionRank;


-- Hourly Delay Escalation Trend
WITH HourlyMetrics AS (
    SELECT 
        DEP_HOUR,
        COUNT(*) AS TotalFlights,
        CAST(100.0 * SUM(CASE WHEN ARR_DELAY_NEW >= 15 THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS DelayRatePct,
        ROUND(AVG(CAST(ARR_DELAY_NEW AS FLOAT)), 2) AS AvgDelayMin
    FROM Fact_Flight_Operations
    WHERE DEP_HOUR IS NOT NULL
    GROUP BY DEP_HOUR
)
SELECT 
    DEP_HOUR,
    TotalFlights,
    DelayRatePct,
    AvgDelayMin,
    CAST(DelayRatePct - LAG(DelayRatePct) OVER (ORDER BY DEP_HOUR) AS DECIMAL(5,2)) AS HoH_DelayRateChange
FROM HourlyMetrics
ORDER BY DEP_HOUR;


-- Carrier Controllable Delay Mix
SELECT TOP 10
    f.CarrierCode,
    COUNT(*) AS TotalFlights,
    SUM(ISNULL(f.CARRIER_DELAY, 0)) AS CarrierDelayMins,
    SUM(ISNULL(f.LATE_AIRCRAFT_DELAY, 0)) AS LateAircraftMins,
    SUM(ISNULL(f.NAS_DELAY, 0)) AS NasDelayMins,
    SUM(ISNULL(f.WEATHER_DELAY, 0)) AS WeatherDelayMins,
    CAST(
        100.0 * (SUM(ISNULL(f.CARRIER_DELAY, 0)) + SUM(ISNULL(f.LATE_AIRCRAFT_DELAY, 0))) /
        NULLIF(SUM(ISNULL(f.CARRIER_DELAY, 0) + ISNULL(f.LATE_AIRCRAFT_DELAY, 0) + ISNULL(f.NAS_DELAY, 0) + ISNULL(f.WEATHER_DELAY, 0) + ISNULL(f.SECURITY_DELAY, 0)), 0)
    AS DECIMAL(5,2)) AS ControllableDelayPct
FROM Fact_Flight_Operations f
GROUP BY f.CarrierCode
ORDER BY (SUM(ISNULL(f.CARRIER_DELAY, 0)) + SUM(ISNULL(f.LATE_AIRCRAFT_DELAY, 0))) DESC;



--- Flight Cancellation Root Causes
SELECT 
    CASE CANCELLATION_CODE
        WHEN 'A' THEN 'Carrier'
        WHEN 'B' THEN 'Weather'
        WHEN 'C' THEN 'NAS (National Air System)'
        WHEN 'D' THEN 'Security'
        ELSE 'Other'
    END AS CancellationReason,
    COUNT(*) AS CancelledFlights,
    CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS SharePct
FROM Fact_Flight_Operations
WHERE CANCELLED = 1
GROUP BY CANCELLATION_CODE
ORDER BY CancelledFlights DESC;