# ServicePulse - Toronto 311 Service Requests Analysis (2025)

## 📌 Project Overview
This project analyzes Toronto’s 311 service request data from 2025 to uncover patterns in civic service demand, identify persistent city issues, and evaluate operational efficiency across divisions and wards.

The focus is on moving beyond simple request counts to highlight:
- Chronic (persistent) service issues
- Resolution efficiency across divisions
- Geographic disparities in unresolved requests

---

## 🛠️ Tools & Technologies
- **PostgreSQL** – Data loading, cleaning, and analysis
- **Tableau** – Visual analytics and dashboard creation
- **SQL** – Aggregations, filtering, and trend analysis

---

## 📊 Key Analyses
- **Monthly Service Request Trends**  
  Understand seasonality and workload fluctuations throughout the year.

- **Problem Persistence Index**  
  Identifies service request types that persist across multiple months, indicating long-term civic issues rather than temporary spikes.

- **Completion Rate by Division**  
  Compares operational efficiency across city divisions.

- **Unresolved Requests by Ward**  
  Highlights geographic areas with higher unresolved service rates.

---

## 📈 Tableau Dashboard
A Tableau dashboard was built to visualize insights and support data-driven operational and policy decisions.

**Preview:**  
![Dashboard Preview](tableau/Dashboard.png)

📁 Tableau file: `tableau/toronto_311_dashboard.twbx`

---


## 🗂️ Repository Structure

```text
toronto-311-service-requests-analysis/
│
├── README.md
├── .gitignore
│
├── data/
│   └── SR2025_final.csv
│
├── sql/
│   ├── 01_schema.sql
│   ├── 02_load.sql
│   ├── 03_clean.sql
│   └── 04_analysis.sql
│
├── tableau/
│   ├── toronto_311_dashboard.twbx
│   └── Dashboard.png
│
└── docs/
    └── data_dictionary.md
```


---

## ▶️ How to Reproduce
1. Create a PostgreSQL database
2. Run SQL scripts in order:
   - `01_schema.sql`
   - `02_load_data.sql`
   - `03_clean.sql`
   - `04_analysis.sql`
3. Open the Tableau workbook in `/tableau`

---

## 🧠 Key Takeaway
Rather than focusing solely on request volume, this analysis emphasizes **persistence, efficiency, and equity**, providing insights that are more actionable for long-term planning and operational improvement.

---

## 📎 Data Source
Toronto Open Data Portal – 311 Service Requests (2025): 
[link](https://open.toronto.ca/dataset/311-service-requests-customer-initiated/)
