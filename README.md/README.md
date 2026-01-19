# Adventures-Data-Engineering-Project
# End-to-End Azure Data Engineering Project

## 📌 Project Overview
This project demonstrates a complete end-to-end **Azure Data Engineering pipeline**
built using **Azure Data Factory, ADLS Gen2, Azure Databricks, Azure Synapse Analytics,
and Power BI**.

The solution follows the **Medallion Architecture (Bronze, Silver, Gold)** to ingest,
transform, and serve data for analytics and reporting.

---

## 🏗️ Architecture Diagram
![Architecture](01_architecture/architecture_diagram.png)

---

## 🔧 Tech Stack
- **Azure Data Factory (ADF)** – API data ingestion
- **Azure Data Lake Storage Gen2 (ADLS)** – Bronze, Silver, Gold layers
- **Azure Databricks** – Data transformation using PySpark
- **Azure Synapse Analytics** – External tables & SQL endpoint
- **Power BI** – Data visualization and reporting

---

## 🔄 End-to-End Data Flow

1. Data is ingested from a **REST API** using **Azure Data Factory**
2. Raw data is stored in **ADLS Bronze layer**
3. Data is cleaned and transformed in **Databricks (PySpark)** and written to **Silver**
4. Aggregated and business-ready data is written to **Gold layer**
5. **Azure Synapse external tables** are created on Gold data
6. **Power BI** connects via **Synapse SQL endpoint** for reporting

---

## 🪙 Medallion Architecture

- **Bronze Layer**: Raw, unprocessed data from API
- **Silver Layer**: Cleaned, validated, structured data
- **Gold Layer**: Aggregated, analytics-ready data

---

## 🧠 Key Learnings
- API ingestion using ADF
- Data lake design using Medallion architecture
- PySpark transformations in Databricks
- External tables in Synapse
- Power BI integration using SQL endpoint

---

## 📊 Reporting
Power BI dashboards are built using Synapse SQL endpoint on Gold data,
ensuring separation of compute and storage.

---

## 🔐 Security & Best Practices
- No secrets or credentials committed to GitHub
- Parameterized pipelines and notebooks
- Scalable and modular architecture

---

## 🚀 Use Case
This project simulates a real-world enterprise data engineering pipeline
used for analytics and BI reporting.
