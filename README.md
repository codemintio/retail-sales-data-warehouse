# Retail Sales Data Warehouse

A hands-on SQL Server project focused on building a modern data warehouse by integrating data from CRM and ERP source systems.

The goal of this project is to transform raw business data into clean, structured, and analytics-ready information that can support better business decisions.

---

## 📌 Project Overview

RetailPulse is a retail sales data warehouse project built using SQL Server.

In this project, I aim to:

- Integrate data from CRM and ERP source systems.
- Build a structured data warehouse using Medallion Architecture.
- Clean, transform, and standardize raw datasets.
- Design fact and dimension tables.
- Build a Star Schema for analytical queries.
- Perform SQL-based analysis to understand business performance.

This project is being developed as a practical learning experience in SQL, data warehousing, ETL, and data analytics.

---

## 🏗️ Data Architecture

The project follows a three-layer Medallion Architecture.

![Data Architecture](documentation/architecture/data_architecture.png)

### Architecture Layers

| Layer | Description |
|---|---|
| Bronze | Stores raw data from the source systems. |
| Silver | Cleans, standardizes, and transforms the data. |
| Gold | Contains business-ready data designed for analysis. |

---

## 🔄 Data Pipeline

The overall data processing flow:

## Data Flow

```mermaid
flowchart LR
    A[CRM Files] --> B[Bronze Layer<br/>Raw Data]
    E[ERP Files] --> B
    B --> S[Silver Layer<br/>Cleaned Data]
    S --> G[Gold Layer<br/>Star Schema]
```
---

## 📁 Repository Structure

```text
retailpulse-data-warehouse/
│
├── datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── documentation/
│   ├── architecture/
│   ├── data_models/
│   └── project_requirements/
│
├── scripts/
│   ├── database_setup/
│   ├── bronze/
│   ├── silver/
│   ├── gold/
│   └── analysis/
│
├── tests/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── README.md
├── LICENSE
└── .gitignore
```

---

## 🛠️ Technologies Used

- **Microsoft SQL Server:** Database development and data warehousing.
- **SQL / T-SQL:** Data manipulation, transformation, and analysis.
- **SQL Server Management Studio (SSMS):** Database management.
- **Git & GitHub:** Version control and project documentation.
- **Draw.io:** Architecture and data model diagrams.

---

## 🎯 Project Requirements

### Data Engineering

- Import data from CRM and ERP source files.
- Design and implement a multi-layer data warehouse.
- Perform data cleaning and standardization.
- Integrate data from multiple source systems.
- Build fact and dimension tables.
- Implement a Star Schema for analytical purposes.

### Data Analytics

The warehouse will support analysis of:

- Customer behaviour and purchasing patterns.
- Product performance.
- Sales performance and trends.
- Revenue-related business metrics.

---

## 📊 Expected Project Outcomes

By completing this project, I aim to gain practical experience in:

- Understanding data warehouse architecture.
- Developing ETL pipelines using SQL.
- Handling real-world data quality issues.
- Implementing Medallion Architecture.
- Designing dimensional data models.
- Writing analytical SQL queries.
- Documenting and managing a complete data project.

---

## 📌 Project Status

**Status:** In Progress 🚧

This repository will be updated as I complete each development phase.

---

## 📚 Learning Reference & Credits

This project is inspired by the SQL Data Warehouse project by **Data With Baraa**.

Original learning resource:

https://github.com/DataWithBaraa/sql-data-warehouse-project

YouTube learning resource:

https://www.youtube.com/@DataWithBaraa

The repository is my own learning implementation, with independent organization, documentation, and development as I progress through the project.

---

*Building knowledge one query at a time.*
