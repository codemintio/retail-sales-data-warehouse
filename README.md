
<div align="center">

# 🏬 Retail Sales Data Warehouse

### From Raw Data to Business-Ready Insights

A SQL Server Data Engineering Project using Medallion Architecture

<br>

![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-4479A1?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Data Warehouse](https://img.shields.io/badge/Data_Warehouse-2E8B57?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

</div>

---

## 📌 About The Project

The **Retail Sales Data Warehouse** is a hands-on SQL Server project focused on integrating CRM and ERP source data into a centralized analytical data warehouse.

The project follows the **Medallion Architecture** to transform raw business data into clean, standardized, and analytics-ready information.

### 🎯 Project Objectives

- Integrate CRM and ERP source systems.
- Implement Bronze, Silver, and Gold layers.
- Develop ETL processes using SQL stored procedures.
- Clean and standardize inconsistent data.
- Build customer and product dimensions.
- Create a sales fact view.
- Implement a Star Schema-oriented analytical model.
- Perform data quality validation across all layers.

---

## 📑 Table of Contents

- [Architecture](#-data-architecture)
- [Data Pipeline](#-data-pipeline)
- [Warehouse Layers](#-warehouse-layers)
- [Data Model](#-data-model)
- [Data Quality](#-data-quality-validation)
- [Technologies](#️-technologies-used)
- [Repository Structure](#-repository-structure)
- [Key Learnings](#-key-learnings)
- [Project Status](#-project-status)
- [Credits](#-learning-reference--credits)

---

## 🏗️ Data Architecture

The warehouse follows a three-layer Medallion Architecture.

<div align="center">

<img src="docs/Data_flow_diagram.png" 
     alt="Retail Sales Data Warehouse Architecture" 
     width="850">

</div>

| Layer | Description |
|:---:|---|
| 🥉 Bronze | Stores raw CRM and ERP source data. |
| 🥈 Silver | Cleans, standardizes, and transforms the data. |
| 🥇 Gold | Organizes business-ready data for analytical queries. |

---

## 🔄 Data Pipeline

The following diagram illustrates how data moves through the warehouse.

```mermaid
flowchart TD
    A["CRM Source Files"] --> B["Bronze Layer"]
    E["ERP Source Files"] --> B

    B --> C["Silver Layer"]
    C --> D["Gold Layer"]

    D --> F["Customer Dimension"]
    D --> G["Product Dimension"]
    D --> H["Sales Fact"]

    F --> I["Business Analysis"]
    G --> I
    H --> I

    style B fill:#CD7F32,color:#fff
    style C fill:#A7A9AC,color:#000
    style D fill:#D4AF37,color:#000
    style I fill:#287D5A,color:#fff
```

---

## ⚙️ Warehouse Layers

<details>
<summary><b>🥉 Bronze Layer – Raw Data Ingestion</b></summary>

The Bronze Layer acts as the initial landing area for source data.

**Implementation:**

- Created six tables for CRM and ERP datasets.
- Imported CSV files using `BULK INSERT`.
- Developed `bronze.load_bronze` stored procedure.
- Used `TRUNCATE TABLE` before reloading data.
- Added execution-time tracking and error handling.

</details>

<details>
<summary><b>🥈 Silver Layer – Data Cleaning & Transformation</b></summary>

The Silver Layer prepares raw data for reliable analytical use.

**Transformations:**

- Removed unwanted spaces using `TRIM()`.
- Removed duplicate customer records using `ROW_NUMBER()`.
- Standardized gender, marital status, product lines, and countries.
- Extracted category IDs and product keys.
- Handled missing product costs.
- Converted integer-based dates into SQL `DATE` values.
- Corrected inconsistent sales amounts and prices.
- Standardized ERP customer information.
- Generated product validity dates using `LEAD()`.

**Stored Procedure:** `silver.load_silver`

</details>

<details>
<summary><b>🥇 Gold Layer – Analytical Data Modelling</b></summary>

The Gold Layer contains business-ready dimension and fact views.

| View | Purpose |
|---|---|
| `gold.dim_customers` | Unified customer information |
| `gold.dim_products` | Product and category information |
| `gold.fact_sales` | Sales transaction information |

These views follow a Star Schema-oriented design to support analytical queries.

</details>

---

## ⭐ Data Model

The Gold Layer contains three analytical views:

```mermaid
flowchart TB
    C["gold.dim_customers"]
    P["gold.dim_products"]
    F["gold.fact_sales"]

    C --> F
    P --> F

    style C fill:#287D5A,color:#fff
    style P fill:#287D5A,color:#fff
    style F fill:#245A9B,color:#fff
```

**Note:** The diagram represents the intended analytical relationships. The shared SQL definitions should be aligned on their actual join keys before treating this as a validated physical relationship model.

---

## 🧪 Data Quality Validation

Quality checks were created to verify data consistency across the warehouse.

| Layer | Checks |
|---|---|
| Bronze | Source data loading and initial inspection |
| Silver | NULLs, duplicates, unwanted spaces, standardization, date validity, and sales consistency |
| Gold | Surrogate key uniqueness and fact-to-dimension connectivity |

The validation scripts identify unexpected results for investigation and correction.

---

## 🛠️ Technologies Used

<div align="center">

![Microsoft SQL Server](https://img.shields.io/badge/Microsoft_SQL_Server-CC2927?style=flat-square&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-4479A1?style=flat-square)
![SSMS](https://img.shields.io/badge/SSMS-0078D4?style=flat-square)
![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)
![Draw.io](https://img.shields.io/badge/Draw.io-F08705?style=flat-square&logo=diagramsdotnet&logoColor=white)

</div>

---

## 📁 Repository Structure

```text
retail-sales-data-warehouse/
│
├── datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── documentation/
│   ├── dat_architecture/
│   ├── data_flow_diagram/
│   └──connections_of_gold_layer/
│   └──crm & erp (gold)/
│   └──crm & erp/
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   ├── gold/
│
├── tests/
│   ├── quality_checks_silver/
│   └── quality_checks_gold/
│
├── README.md
├── LICENSE
└── .gitignore
```

---

## 💡 Key Learnings

Through this project, I gained hands-on experience with:

- SQL Server database development.
- Data warehouse architecture.
- ETL workflows and stored procedures.
- Bulk data loading.
- SQL joins and window functions.
- Data cleaning and transformation.
- Dimensional modelling.
- Star Schema concepts.
- Data quality validation.
- SQL error handling and execution-time tracking.

---

## 📌 Project Status

<div align="center">

![Completed](https://img.shields.io/badge/PROJECT-COMPLETED-2E8B57?style=for-the-badge)

**Bronze ✓ | Silver ✓ | Gold ✓ | Quality Checks ✓**

</div>

The core data warehouse implementation is complete, including data ingestion, transformation, analytical views, and validation scripts.

---

## 📚 Learning Reference & Credits

This project was developed as a hands-on learning implementation inspired by **Data With Baraa**.

- **GitHub:** https://github.com/DataWithBaraa/sql-data-warehouse-project
- **YouTube:** https://www.youtube.com/@DataWithBaraa

The implementation, project organization, and documentation were developed as part of my own learning journey.

---

<div align="center">

### 🚀 Building knowledge one query at a time.

*Thanks for visiting my project!*

</div>
