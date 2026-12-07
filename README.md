# What Drives Air Pollution in Indian Cities?

An analysis of daily air quality across 26 Indian cities (2015–2020), looking at
which cities are most polluted, how pollution changes by season, and how events
like Diwali, stubble burning and the 2020 COVID lockdown affect it.

## Questions
1. Which cities have the worst air quality, and how has it changed over time?
2. How strong is seasonality, and how does North India compare with the rest?
3. How much do events (Diwali, stubble burning, the 2020 lockdown) change pollution?
4. Which pollutant dominates in each city?
5. How do wind, rain and temperature relate to pollution levels?

## Data
- [Air Quality Data in India (2015–2020)](https://www.kaggle.com/datasets/rohanrao/air-quality-data-in-india) – daily pollutant readings and AQI
- [Open-Meteo Historical Weather API](https://open-meteo.com/) – daily temperature, rainfall and wind speed

## Tools
Python (pandas, matplotlib, seaborn) · MySQL · Power BI

## Project structure
| Folder | Contents |
|---|---|
| `notebooks/` | Data exploration, cleaning, weather collection, MySQL loading, analysis |
| `sql/` | Analysis queries |
| `dashboard/` | Power BI dashboard and screenshots |

## Key findings
*(coming soon)*

## Dashboard
*(coming soon)*

## How to run
1. Download `city_day.csv` from the Kaggle link above into `data/raw/`
2. Create a `.env` file with `MYSQL_PASSWORD=your_password`
3. Run the notebooks in order (`01` → `04`)
