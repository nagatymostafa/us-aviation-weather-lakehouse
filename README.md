# US Aviation Delays & Weather Lakehouse

End-to-end Data Engineering graduation project analyzing US domestic flight delays (BTS On-Time Performance) enriched with hourly airport weather (Open-Meteo API) using Medallion Architecture, Delta Lake, SQL Server, and dbt.

## Business Questions
1. **Weather vs. Operational Delays:** What is the share of `WeatherDelay` versus `CarrierDelay` across major US hub airports, and how do precipitation, snowfall, and wind speed impact average delay minutes?
2. **Worst Routes & Seasons:** Which routes (`Origin -> Dest`) and airlines experience the highest cancellation and delay rates across winter and spring months?
3. **Domino Effect (Late Aircraft):** How does `LateAircraftDelay` accumulate across hours of the day from early morning to midnight?

## Star Schema ERD (Gold Layer — SQL Server)
```mermaid
erDiagram
    FACT_FLIGHTS ||--o{ DIM_DATE : "flight_date_key"
    FACT_FLIGHTS ||--o{ DIM_AIRPORT : "origin_airport_key"
    FACT_FLIGHTS ||--o{ DIM_AIRPORT : "dest_airport_key"
    FACT_FLIGHTS ||--o{ DIM_CARRIER : "carrier_key"
    FACT_FLIGHTS ||--o{ DIM_WEATHER_HOURLY : "origin_weather_key"
    FACT_FLIGHTS ||--o{ DIM_CANCELLATION_REASON : "cancellation_code"

    FACT_FLIGHTS {
        varchar flight_sk PK
        int flight_date_key FK
        varchar origin_airport_key FK
        varchar dest_airport_key FK
        varchar carrier_key FK
        varchar origin_weather_key FK
        varchar cancellation_code FK
        int dep_delay_min
        int arr_delay_min
        int carrier_delay_min
        int weather_delay_min
        int nas_delay_min
        int late_aircraft_delay_min
        int air_time_min
        int distance_miles
        bit is_cancelled
        bit is_diverted
    }
    DIM_DATE {
        int date_key PK
        date full_date
        int year
        int month
        int day_of_week
        varchar season
        bit is_weekend
    }
    DIM_AIRPORT {
        varchar airport_key PK
        varchar iata_code
        nvarchar airport_name
        nvarchar city
        varchar state_code
        float latitude
        float longitude
        bit is_major_hub
    }
    DIM_CARRIER {
        varchar carrier_key PK
        varchar carrier_code
        nvarchar carrier_name
    }
    DIM_WEATHER_HOURLY {
        varchar weather_key PK
        varchar iata_code
        datetime2 weather_hour_utc
        float temperature_2m
        float precipitation_mm
        float snowfall_cm
        float wind_speed_10m
        varchar weather_condition
    }
    DIM_CANCELLATION_REASON {
        varchar cancellation_code PK
        nvarchar description
    }
```

## Quick Start (Phase 0)
```bash
cp .env.example .env
docker compose up -d
```
