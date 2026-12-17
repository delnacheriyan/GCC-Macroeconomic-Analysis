# GCC Macroeconomic Analysis (2015–2024)

An end-to-end data analytics project examining 10 years (2015–2024) of GDP, GDP growth, and inflation across all six GCC countries (**Kuwait, Saudi Arabia, UAE, Qatar, Bahrain, and Oman**), with a focus on **Kuwait's** economic trends and regional benchmarks.

---

## Tools & Workflow

| Step | Tool | What I Did |
| :--- | :--- | :--- |
| **1. Data Cleaning** | **Excel** | Combined and standardized raw country datasets (`GDP.csv`, `GDP Growth.csv`, `Inflation.csv`) into a 60-row master dataset (`gcc_data.csv`). |
| **2. Dashboard** | **Power BI** | Built a Kuwait-focused interactive dashboard ([PDF version](GCC%20Economies%20Dashboard.pdf) \| `GCC Economies Dashboard.pbix`) tracking GDP, growth, and inflation alongside GCC rankings. |
| **3. SQL Analysis** | **MySQL** | Loaded the dataset into a MySQL database (`gcc_project`) and wrote 9 queries (`gcc_economic_analysis.sql`) using joins, subqueries, window functions, and `CASE WHEN` statements. |

---

## Key Findings

* **Kuwait's Growth (2015–2024):** Kuwait's GDP grew **40.42%** over the decade (\$114.59B to \$160.90B), dropping **-4.82%** during the 2020 pandemic before rebounding **6.76%** in 2022.
* **Regional Comparison:** **Saudi Arabia** led the GCC with **80.86%** total GDP expansion (\$693.41B to \$1,254.14B), followed by **Bahrain (45.16%)** and the **UAE (44.60%)**. Kuwait ranked 4th largest by 2024.
* **Inflation Trends:** Kuwait's inflation peaked at **3.98%** in 2022 before easing in 2023–2024.

---

## Power BI Dashboard

![Kuwait Power BI Dashboard](Screenshots/power_bi_dashboard.png)

* View the exported report: [GCC Economies Dashboard.pdf](GCC%20Economies%20Dashboard.pdf) (or download `GCC Economies Dashboard.pbix` to use the interactive slicers).

---

## SQL Queries & Outputs

### 1. Kuwait Economic Cycle Classification (`CASE WHEN`)
Classified each year of Kuwait's performance into `Contraction`, `Moderate Growth`, or `Strong Expansion`.

![Kuwait Economic Cycle Query](Screenshots/Query%204_kuwait_cycles.png)

### 2. Kuwait vs. GCC Regional Average (`JOIN` & Subquery)
Compared Kuwait's annual GDP growth against the 6-country GCC average.

![Kuwait vs GCC Benchmark Query](Screenshots/Query%206_kuwait_vs_gcc.png)

### 3. 10-Year GCC GDP Expansion (2015 vs. 2024)
Calculated total percentage growth across all six member states over the decade.

![Decade Growth Trajectory Query](Screenshots/Query%209_decade_growth.png)

---

## Files in This Repository

```text
GCC-Macroeconomic-Analysis/
├── GDP.csv                           # Raw GDP data
├── GDP Growth.csv                    # Raw GDP growth data
├── Inflation.csv                     # Raw inflation data
├── gcc_data.csv                      # Cleaned master dataset (6 countries x 10 years)
├── GCC Economies Dashboard.pbix      # Power BI dashboard file
├── GCC Economies Dashboard.pdf       # Exported PDF dashboard
├── gcc_economic_analysis.sql         # 9 analytical MySQL queries
├── Screenshots/                      # Dashboard and SQL query screenshots
└── README.md
```

---

## How to Run the SQL Queries
1. Create a database named `gcc_project` in MySQL Workbench.
2. Import `gcc_data.csv` into a table named `gcc_data`.
3. Open and run `gcc_economic_analysis.sql`.

