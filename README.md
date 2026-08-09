# e-Cherga Border Crossing Data Analysis

[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg?style=flat&logo=python&logoColor=white)](https://www.python.org/)
[![SQL Server](https://img.shields.io/badge/SQL--Server-MSSQL-red.svg?style=flat&logo=microsoft-sql-server&logoColor=white)](https://www.microsoft.com/sql-server)
[![Tableau](https://img.shields.io/badge/Tableau-Dashboard-orange.svg?style=flat&logo=tableau&logoColor=white)](https://www.tableau.com/)

A comprehensive data analytics project focused on analyzing the Ukrainian electronic border crossing queue system ("єЧерга"). This repository contains the end-to-end workflow, including data cleaning, advanced queue behavior analytics in Python, relational database modeling in SQL Server, and interactive business intelligence dashboard design in Tableau.

---

## 📍 Table of Contents

* [Analytical Hypotheses & Insights](#-analytical-hypotheses--insights)
* [Project Structure](#-project-structure)
* [Data Source & Datasets](#-data-source--datasets)
* [🇺🇦 Ukrainian Version (Українська версія)](#-ukrainian-version-українська-версія)

---

## 🔍 Analytical Hypotheses & Insights

### Hypothesis 1: Slot Hoarding & Queue Manipulation (Fraud Detection)
**Insight:** The data reveals a pattern where certain vehicles register a disproportionately high number of queue slots but subsequently cancel **over 80%** of them. This behavior strongly suggests "slot hoarding" (where entities reserve slots on transit plate numbers to sell/transfer them later to real clients, or bots holding slots). For instance, vehicle `BC8943TK` registered 102 times, with 100 cancellations (~98% cancellation rate).

**Impact:** Creates an artificial deficit of available spots, forcing legitimate carriers to wait longer.

**Actionable Solution:** Introduce cancellation limits per vehicle/carrier license plate within a specific timeframe.

![Fraud Dashboard](./images/fraud.png)

### Hypothesis 2: Uneven Checkpoint Load Distribution
**Insight:** Traffic distribution across border checkpoints is highly uneven. Certain major checkpoints like `Yahodyn - Dorohusk` handle a massive portion of the traffic, creating long wait times, while other checkpoints remain underutilized.

**Impact:** Severe operational bottlenecks at high-load checkpoints and inefficient resource allocation across others.

**Actionable Solution:** Dynamic routing suggestions for carriers or pricing/incentive adjustments to offload high-traffic checkpoints.

![Crossing Dashboard](./images/crossing.png)

### Hypothesis 3: Carrier Punctuality & Arrival Delays
**Insight:** A significant portion of delays at checkpoints is caused by carriers arriving later than their registered slot (`permitDateTime`). This issue is particularly acute at `Reni - Giurgiulesti`, where the average arrival delay exceeds **200 minutes**.

**Impact:** Disrupts the scheduled flow, causing cascading delays for all subsequent vehicles in the queue.

**Actionable Solution:** Enforce strict arrival window policies (e.g., slot expiration after 1 hour of delay) to motivate punctual arrivals.

![On-Time Dashboard](./images/on-time.png)

### Hypothesis 4: Registration Volume Peaks & Weekly Seasonality
**Insight:** Registration volumes are highly seasonal throughout the week. Weekly peaks occur on **Fridays** and **Saturdays**, averaging over **5,500 registrations** per day, compared to a baseline of roughly **4,000 registrations** on other weekdays.

**Impact:** Predictable weekly spikes put pressure on both the digital infrastructure and border staff during weekends.

**Actionable Solution:** Scale up border patrol staff shifts during Friday-Saturday peaks and optimize server capacity for those days.

![Registrations Dashboard](./images/registrations.png)

---

## 📂 Project Structure

```text
e-cherga-analysis/
├── csv/
│   ├── busqueue.csv                  # Passenger bus queue dataset ready for SQL import
│   └── queues.csv                    # Cargo queue dataset ready for SQL import
├── python/
│   └── notebook.ipynb                # Jupyter Notebook with full Python analysis
├── sql/
│   ├── migration.sql                 # MS SQL Database & table initialization script
│   └── queries.sql                   # SQL analytics and queue throughput queries
├── xlsx/
│   ├── initial.xlsx                  # Original raw Excel dataset
│   ├── menu-data-cleaned.xlsx        # Cleaned Excel dataset
│   └── buy-together.xlsx             # Output list of products bought together
├── Dashboard.twb                     # Tableau Dashboard file
└── README.md                         # Project documentation
```

---

## 📊 Data Source & Datasets

* **Data Source:** Official dataset of the electronic border crossing queue system ("єЧерга") on the [Ukrainian Open Data Portal](https://data.gov.ua/dataset/a8909a08-4da6-49c5-9238-6ab227059c51).
* **Dataset Schema (e.g. Passenger Bus Queue):** Cleaned database records containing key queue attributes:
  * `uid`: Unique record identifier
  * `vehicleBrand` / `vehicleNum`: Vehicle brand and license plate number
  * `mainDriverCitizenship` / `additionaDriverlCitizenship`: Citizenship of primary and secondary drivers
  * `crossingName`: Border crossing checkpoint name
  * `status`: Current status of the queue record
  * `createdDateTime` / `aprovedDateTime`: Timestamp when the queue slot was created and approved
  * `entryDateTime` / `exitDateTime`: Timestamps for entering the waiting zone and exiting the border checkpoint

---

## 🇺🇦 Ukrainian Version (Українська версія)

Для перегляду документації українською мовою перейдіть за посиланням: [README-UA.md](README-UA.md).