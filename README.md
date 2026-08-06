# e-Cherga Border Crossing Data Analysis

[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg?style=flat&logo=python&logoColor=white)](https://www.python.org/)
[![SQL Server](https://img.shields.io/badge/SQL--Server-MSSQL-red.svg?style=flat&logo=microsoft-sql-server&logoColor=white)](https://www.microsoft.com/sql-server)
[![Tableau](https://img.shields.io/badge/Tableau-Dashboard-orange.svg?style=flat&logo=tableau&logoColor=white)](https://www.tableau.com/)

A comprehensive data analytics project focused on analyzing the Ukrainian electronic border crossing queue system ("єЧерга"). This repository contains the end-to-end workflow, including data cleaning, advanced queue behavior analytics in Python, relational database modeling in SQL Server, and interactive business intelligence dashboard design in Tableau.

---

## 📍 Table of Contents

* [Project Structure](#-project-structure)
* [Data Source & Datasets](#-data-source--datasets)
* [Python Analytics Workflow](#-python-analytics-workflow)
* [Ukrainian Version (Українська версія)](#-ukrainian-version-українська-версія)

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
  * `carrierId` / `carrierName`: Carrier identifier and registered name
  * `vehicleBrand` / `vehicleNum`: Vehicle brand and license plate number
  * `mainDriverCitizenship` / `additionaDriverlCitizenship`: Citizenship of primary and secondary drivers
  * `crossingName`: Border crossing checkpoint name
  * `status`: Current status of the queue record (e.g., Active, Cancelled, Completed)
  * `createdDateTime` / `aprovedDateTime`: Timestamp when the queue slot was created and approved
  * `entryDateTime` / `exitDateTime`: Timestamps for entering the waiting zone and exiting the border checkpoint

---

## 🇺🇦 Ukrainian Version (Українська версія)

Для перегляду документації українською мовою перейдіть за посиланням: [README-UA.md](README-UA.md).