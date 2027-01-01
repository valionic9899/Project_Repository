<a id='top'></a>
# 🚀 Data Warehouse and Analytics Project (Data Engineering)

## Objective
Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

---

<a id='contents'></a>
Contents: 

* [ Section 1. Design Project Architecture](#objective)
  * The SQL Data warehouse
  * The Medallion Architecture
* [Section 2. Project Initialization, Database & Schema Setup](#design)
  * Section 2.1 Naming Conventions
  * Section 2.2 Database Creation and Schema
  * Section 2.3 Layer Responsibilities
* [Section 3. ETL Pipelines: Loading Source Files and Moving Through the Layers](#etl)
  *  Section 3.1 Building the Bronze Layer
  *  Section 3.2 Building the Silver Layer
  *  Section 3.3 Building the Gold Layer
* [Section 4. Repeatability and Traceability](#rat)
  * Section 4.1 Stored Procedures
  * Section 4.2 Traceability
* [Section 5. Conclusion and Recommendation](#conclusion)
  * Section 5.1 Conclusion
  * Section 5.2 Recommendations

---

<a id='design'></a>
## ⚡ 1. Design Project Architecture: 
 - This section aims the make a clear data management approach for our Data warehouse project.
 - The Medallion architecture, this aims to progressively improve data quality, structure, and business usability as data flows from raw source files into analytics-ready models.
<img width="969" height="493" alt="image" src="https://github.com/user-attachments/assets/99dfcbdd-5e18-46c9-a431-4c6c682440b6" />

[Back to contents🔝](#contents) 

<a id='setup'></a>
## 💡 2. Project Initialization, Database & Schema Setup: 


__2.1 Naming Conventions__: In this project we used the _`snake_case`_ naming conventions. Please see the detailed naming conventions at docs [section](https://github.com/valionic9899/Project_Repository/blob/main/01-SQL-Projects/02%20sql-data-warehouse-project/02%20docs/naming_convention.md).

__2.2 Database Creation and Schema__: Before building any pipelines, the warehouse environment was initialized with a clean, modular structure.

__2.3 Layer Responsibilities__:

  * Bronze Layer (Raw Ingestion)
  * Silver Layer (Cleansed & Conformed)
  * Gold Layer (Business-Ready)

[Back to contents🔝](#contents) 


<a id='etl'></a>
## 📌 3. ETL Pipelines: Loading Source Files and Moving Through the Layers


The Extract, Transform, and Load (ETL) pipeline automates the movement of data across all three layers using structured SQL scripts.

__3.1. Building the Bronze Layer__

|  Process  |  Description  | Challenges |
|  :--- |  :---  |  :---  |
|Schema & Table Creation|Created dedicated bronze schema tables with column definitions matching the incoming CRM and ERP CSV files.| Formatting & Delimiter Issues: |
|  Full-Load Truncate & Bulk Insert  |  Used a `TRUNCATE TABLE` followed by `BULK INSERT` strategy (with FIRSTROW = 2 to skip headers and TABLOCK for performance) to load raw records without altering their values. | Schema Mismatches are possible on other dataset|
|Row Count & Load Verification | Logged execution timestamps and verified row counts against source files to confirm complete ingestion.||
|Create Stored Procedure | Created a stored procedure for the manual execution of the whole __bronze load__. Also added a feature to print the load duration and error message in case of error during the process. | Errors and slow connection affects the ingestion process. |
|Data flow diagram | Shows the flow of the data that will follow the data lineage. In order to create a better understanding in the source of the data.|


__3.2. Building the Silver Layer__


* __DDL Table Provisioning__
  * Executed the Silver DDL stored procedure to initialize clean target tables with enforced data types and metadata audit columns (dwh_create_date).

* __Understanding the data and relations__

  * Analyze and explore ERP and CRM data and table relations. Unstructured and non-descriptive filenames are hard to identify and map dataset relationships.
 
* __Data Cleansing and Standardization:__

  * Used UPPER and TRIM to remove trailing spaces and then casting to Upper case and used CASE WHEN to transform data more user friendly.
  * Ex. `TRIM(cst_firstname) AS cst_firstname`, `CASE WHEN UPPER(TRIM(cst_marital_status)) = 'M' THEN 'Married'`

* __Type Casting & Enrichment:__

  * Converted INT dates into proper DATE types, Casting Datetime into Date if the time is not available.
  * Ex. Bronze Layer: `20110106` `(INT)` --> Silver Layer `2011-01-06` `(DATE)`
  * <img width="628" height="126" alt="image" src="https://github.com/user-attachments/assets/ed35154b-6464-4783-8108-199274443113" />


* __Data Profiling:__

  * Inspected Bronze tables for null values, duplicate primary keys, whitespace, and invalid codes.
 
* Challenges:

  * __Conflicting Records Across Systems__:
    * Customer and product records existed across both CRM and ERP sources with conflicting attributes, requiring clear survivorship rules (e.g., prioritizing CRM records over ERP when discrepancies occurred).
    * Examples: Records relating to Prices and Total sales have conflicting results while CRM gender and ERP gender have some discrepancies.
    
  * __Invalid Historical Dates & Calculations__: Encountered impossible dates (e.g., 0 or future birthdates) and mismatched sales totals (Sales != Quantity * Price), which required conditional CASE logic to recalculate or nullify bad values safely.
 
  * <img width="823" height="403" alt="image" src="https://github.com/user-attachments/assets/4ce92c28-2129-4e22-a37b-6a1e80615c55" />

[Back to contents🔝](#contents) 


__3.3 Building the Gold Layer__

|  Process  |  Description  | 
|  :--- |  :---  |
| View-Based Dimensional Modeling |  Created virtual views __`CREATE VIEW`__ in the gold schema—defining Dimension views __`dim_customer`__, __`dim_products`__ for descriptive attributes and a central Fact view __`fact_sales`__ for measurable transactions. |
| Surrogate Key Generation | Generated system-managed surrogate keys __`ROW_NUMBER()`__ inside the dimension views to decouple the warehouse from source-system primary keys and ensure consistent joins.|
| Multi-Source Integration | Joined related Silver tables (e.g., combining customer demographics, location data, and CRM profiles) into unified, denormalized views to minimize complex joins for end users. |

|  Challenges  |  Description  | 
|  :--- |  :---  |
|  Schema & Naming Consistency  |  Ensuring column names were intuitive and business-friendly (replacing cryptic ERP codes like cst_gndr with clear names like gender) while maintaining accurate mappings. |
|  Referential Integrity  |  Verifying that every transaction key in fact_sales matched a valid surrogate key in dim_customers and dim_products so no records were lost during LEFT JOIN operations. |

[Back to top🔝](#contents) 

<a id='rat'></a>
## 🔎 4. Repeatability and Traceability
[Back to contents🔝](#contents) 

__4.1. Stored Procedures__

To ensure the entire warehouse—from schema deployment to data refresh—is repeatable, maintainable, and ready for automated scheduling, both DDL setup and ETL logic were encapsulated into modular stored procedures:

|  Process  |  Description  | 
|  :--- |  :---  |
|  Repeatable DDL Deployment  | Dedicated DDL stored procedures for the Bronze and Silver layers `OBJECT_ID` check + `DROP TABLE` + `CREATE TABLE`, paired with Gold DDL view definitions `CREATE` `OR` `ALTER` `VIEW`, allow the entire database schema to be rebuilt cleanly with minimal manual intervention. |
|  Idempotent Data Loading  |  ETL stored procedures `(bronze.load_bronze` and `silver.load_silver` clear and reload target tables cleanly `TRUNCATE` + `INSERT`, ensuring that running the pipeline multiple times produces the exact same state without duplicate rows. |
|  Execution Logging & Error Handling  | Wrapped procedures in `TRY`...`CATCH` blocks and tracked start/end timestamps `DATEDIFF` for every table load to pinpoint bottlenecks and capture clear error messages if a step fails. |

__4.2. Traceability__ 

* Data Lineage Diagram:
  * A Data Lineage Diagram was created to document the complete lifecycle of every data attribute from source to report:

<img width="762" height="523" alt="image" src="https://github.com/user-attachments/assets/c24fb493-45de-49a3-9a7e-940b946fe9e9" />


* __Impact Analysis__: Allows engineers to immediately see which downstream Silver tables and Gold views will be affected if a source CSV schema changes.
* __Root-Cause Debugging__: Enables analysts to trace any discrepancy in a Gold dashboard metric back through the exact transformation rules in Silver to the raw record in Bronze.


[Back to contents🔝](#contents) 


<a id='conclusion'></a>
## ✨ 5. Conclusion and Recommendation


__5.1 Conclusion__

* The project appreciates how a Medallion Architecture transforms raw source files into high-speed structured data into the data warehouse. Starting from raw data ingestion (Bronze layer), data cleansing (Silver Layer), and virtual dimensional modeling (Gold Layer) — and automating both DDL provisioning and ETL execution through stored procedures.

* The solution delivers reliable, traceable, and analytics-ready data for business decision-making.

__5.2 Recommendations__* 

* __Automate Pipeline Orchestration__: Schedule the stored procedures using SQL Server Agent, Apache Airflow, or Azure Data Factory to run automatically on a daily or hourly cadence.

* __Implement Incremental Loading__: Transition from full TRUNCATE/INSERT loads to incremental loads (using watermarks or Change Data Capture) as data volumes grow to reduce compute overhead.

* __Add Automated Data Quality Checks__: Introduce post-load validation scripts or tests (checking for null keys, row-count thresholds, and referential integrity) that alert engineers before bad data reaches the Gold layer.

---


👋 Thank you for exploring this project. I welcome any feedback, questions, or opportunities to connect, again I'm Nicodemus Valdez aspiring Data Engineer, I'm building foundational knowledge in Data Engineering (SQL, Python, Databricks).

Building and learning this Medallion Architecture data warehouse was a rewarding journey in turning raw, fragmented data into a clean and reliable foundation for business insights.
Special thanks to Mr. [DataWithBaraa](https://www.youtube.com/@DataWithBaraa) for the Data Engineering and Analytics contents. 

[Back to top🔝](#top) 
