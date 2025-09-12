# 📊 Sales Data ETL Project
---

## **Overview**

End-to-end **SQL ETL pipeline** for sales data covering `Customers`, `Orders`, `Employees`, `Products`, and `Order_Archive`.  
Transforms raw data into analytics-ready tables for actionable insights on sales performance, customer behavior, and employee productivity.

---

## **Database Schema**

| Table Name      | Purpose                          |
| --------------- | -------------------------------- |
| `Customers`     | Customer details                 |
| `Employees`     | Employee info & sales management |
| `Products`      | Product catalog & categories     |
| `Orders`        | Active sales orders              |
| `Order_Archive` | Historical order records         |

---

## **ETL Pipeline**

1. **Extract:** Pull data from source tables.  
2. **Transform:** Clean, standardize, and join tables; handle missing values; aggregate key metrics.  
3. **Load:** Populate transformed tables for analytics; maintain historical integrity.  

---

## **Key SQL Techniques**
* Filters (`WHERE`,`HAVING`,`GROUPBY`,'TOP')
* Joins (`INNER`, `LEFT`, `RIGHT`)  
* Aggregations (`SUM`, `COUNT`, `AVG`)  
* Window Functions (`ROW_NUMBER`, `RANK`)  
* Subqueries & CTEs  
* Data cleaning (`CASE WHEN`, `UPDATE`)  
* Indexing & performance optimization  

---

## **Sample Analysis Queries**

* Top customers by total sales  
* Monthly product-wise sales trend  
* Employee performance reports  
* Pending vs. completed orders  
* Historical comparison using `Order_Archive`  

---

## **Technologies**

* **SQL:** MySQL / PostgreSQL / SQL Server  
* **Visualization (optional):** Power BI / Tableau  

---

## **Usage**

1. Clone the repository:  
```bash
git clone https://github.com/Sanjaykumar-singh/SQL-SALES_Databases.git
