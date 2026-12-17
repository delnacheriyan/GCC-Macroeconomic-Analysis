# GCC Macroeconomic Analysis (2015–2024): End-to-End Data Analytics Portfolio

An end-to-end data analytics project analyzing 10 years (2015–2024) of macroeconomic indicators—**GDP, GDP Growth, and Inflation**—across all six Gulf Cooperation Council (GCC) nations (**Kuwait, Saudi Arabia, UAE, Qatar, Bahrain, and Oman**), with a dedicated spotlight on **Kuwait's** business cycles and post-pandemic recovery.

---

## Project Architecture & Tools Used

| Phase | Tool | Key Deliverables |
| :--- | :--- | :--- |
| **1. Data Preparation** | **Microsoft Excel** | Standardized multi-country datasets (`GDP.csv`, `GDP Growth.csv`, `Inflation.csv`) into a unified 60-record master dataset (`gcc_data.csv`). |
| **2. Interactive Visualization** | **Power BI** | Designed an executive dashboard (`GCC Economies Dashboard.pbix` / `.pdf`) featuring KPI cards, trend lines, regional comparisons, and dynamic country slicers. |
| **3. Relational Querying** | **MySQL** | Created a relational database (`gcc_project`) and authored 9 analytical SQL queries (`gcc_economic_analysis.sql`) using joins, subqueries, window functions, and conditional logic (`CASE WHEN`). |

---

## Key Macroeconomic Insights

* **Regional Growth Leaders:** Between 2015 and 2024, **Saudi Arabia** achieved the highest decade GDP expansion at **80.86%** (\$693.41B to \$1,254.14B), followed by **Bahrain (45.16%)** and the **UAE (44.60%)**.
* **Kuwait's Decade Trajectory:** Kuwait's economy expanded by **40.42%** over the 10-year period (\$114.59B in 2015 to \$160.90B in 2024), marked by strong post-pandemic rebound momentum in 2022 (**6.76%** GDP growth) following the 2020 contraction (**-4.82%**).
* **Regional Benchmarking:** Benchmarked Kuwait's annual growth rates against the 6-nation GCC average to isolate years of domestic outperformance and oil-price contractions.

---

## Featured SQL Analysis & Output

### 1. Kuwait Economic Cycle Classification (`CASE WHEN`)
Categorized Kuwait's annual performance into distinct business cycles (`Contraction`, `Moderate Growth`, and `Strong Expansion`) to pinpoint oil-price and pandemic shocks.

![Kuwait Economic Cycle Query](Screenshots/Query%204_kuwait_cycles.png)

### 2. Kuwait vs. GCC Regional Growth Benchmark (`JOIN` & Subqueries)
Benchmarked Kuwait's annual GDP growth against the regional GCC average to isolate years of outperformance and contraction.

![Kuwait vs GCC Benchmark Query](Screenshots/Query%206_kuwait_vs_gcc.png)

### 3. 10-Year GCC GDP Expansion (2015 vs. 2024)
Quantified total decade growth across all six member states using conditional aggregation.

![Decade Growth Trajectory Query](Screenshots/Query%209_decade_growth.png)

---

## Repository Structure

```text
GCC-Macroeconomic-Analysis/
├── GDP.csv                           # Raw GDP dataset
├── GDP Growth.csv                    # Raw GDP growth dataset
├── Inflation.csv                     # Raw inflation dataset
├── gcc_data.csv                      # Cleaned master dataset (6 countries x 10 years)
├── GCC Economies Dashboard.pbix      # Interactive Power BI report
├── GCC Economies Dashboard.pdf       # Exported PDF dashboard report
├── gcc_economic_analysis.sql         # 9 analytical MySQL queries
├── Screenshots/                      # SQL query outputs
└── README.md
```

---

## How to Run the SQL Analysis
1. Create a database named `gcc_project` in MySQL Workbench.
2. Import `gcc_data.csv` into a table named `gcc_data`.
3. Open and execute `gcc_economic_analysis.sql` to reproduce all 9 analytical views.

