\### General Principles

* Naming Conventions: Use snake\_case, with lowercase letters and underscores (1) to separate words.
* Language: Use English for all names.
* Avoid Reserved Words: Do not use SQL reserved words as object names.





\### Table Naming Conventions



\_\_Bronze Rules\_\_





* All names must start with the source system name, and table names must match their original names without renaming.
* &#x20;-\_\_`<sourcesystem>\_<entity>`\_\_

  * \_\_`<sourcesystem>`\_\_ : Name of the source system (e.g., `crm`, `erp`).
  * <entity>: Exact table name from the source system.
  * Example: \_\_`crm\_customer\_info`\_\_ Customer information from the CRM system.



\_\_Silver Rules\_\_





* All names must start with the source system name, and table names must match their original names without renaming.
* \_\_`<sourcesystem>\_<entity>`\_\_

  * <sourcesystem>: Name of the source system (e.g., `crm`, `erp`).
  * <entity>: Exact table name from the source system.
  * Example: `crm\_customer\_info` --> Customer information from the CRM system.



\_\_Gold Rules\_\_





* All names must use meaningful, business-aligned names for tables, starting with the category prefix.
* \_\_`<category>\_<entity>`\_\_

  * `<category>`: Describes the role of the table, such as `dim` (dimension) or `fact` (fact table).
  * <entity>: Descriptive name of the table, aligned with the business domain (e.g., `customers`, `products`, `sales`).
  * Examples:

    * `dim\_customers` Dimension table for customer data.
    * `fact\_sales` Fact table containing sales transactions.



\_\_Glosarry of Category Patterns\_\_



|  Pattern  |  Meaning  |  Example(s)  |

|:---|:---|:---|

|  `dim\_`  |  Dimension Table  |  `dim\_customer` , `dim\_product`  |

|`fact\_`|  Fact table  |  `fact\_sales`  |

|`agg\_`|  Aggregated table  |  `agg\_customers` , `agg\_sales\_monthly`  |







\### Column Naming Conventions



\_\_Surrogate Keys\_\_ 







* All primary keys in dimension tables must use the suffix `\_key`.
* `<table\_name>\_key`

  * `<table\_name>` : Refers to the name of the table or entity the key belongs to.
  * `\_key` : A suffix indicating that this column is a surrogate key.
  * Example: `customer\_key` --> Surrogate key in the `dim\_customers` table.





\_\_Technical Columns\_\_





* All technical columns must start with the prefix `dwh`, followed by a descriptive name indicating the column's purpose.
* `dwh\_<column\_name>`

  * `dwh`: Prefix exclusively for system-generated metadata.
  * `<column\_name>`: Descriptive name indicating the column's purpose.
  * Example: `dwh\_load\_date` System-generated column used to store the date when the record was loaded.







\_\_Stored Procedure\_\_





* All stored procedures used for loading data must follow the naming pattern: `load\_<layer>`.

  * `<layer>` : Represents the layer being loaded, such as `bronze`, `silver`, or `gold`.
  * Example:

    * `load\_bronze` Stored procedure for loading data into the Bronze layer.
    * `load\_silver` Stored procedure for loading data into the Silver layer.





































