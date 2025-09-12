--  COMMON TABLE EXPRESSION(CTE)
-- TYPES(NON RECURSICE AND RECURSIVE)

-- NON RECURSIVE-(STANDALONE ,NESTED)
-- it is executed only once without any repetition


-- ============================================
-- ✅ What is a CTE (Common Table Expression)?
-- ============================================
-- A CTE is a temporary named result set used within a query.
-- It is defined using the WITH clause.
-- Improves query readability, reusability, and modularity.
-- Works in MySQL 8.0 and above.

-- ============================================
-- ✅ Syntax of a CTE
-- ============================================
-- WITH cte_name AS (
--     SELECT column1, column2
--     FROM table_name
--     WHERE condition
-- )
-- SELECT * FROM cte_name;

-- ============================================
-- ✅ When to Use a CTE
-- ============================================
-- 1. To simplify complex queries (easier to read and maintain).
-- 2. To avoid repeating the same subquery multiple times.
-- 3. To perform recursive queries (e.g., hierarchical/tree structures).
-- 4. To break queries into logical steps for step-by-step processing.
-- 5. Useful for temporary transformations in reporting and analytics.

-- ============================================
-- ✅ Example
-- ============================================
WITH cte_total_sales AS (
  SELECT 
    CustomerID,
    SUM(Sales) AS totalsales
  FROM salesdb.orders
  GROUP BY CustomerID
)
SELECT * FROM cte_total_sales;

-- ============================================
-- ❗ Notes:
-- - CTE is not stored permanently; it's only available in that query.
-- - Can be chained (multiple CTEs).
-- - Recursive CTEs require special syntax with UNION ALL.

-- Find the total sales per customer


with cte_total_sales as
(
select  
	CustomerID,
	sum(Sales) as totalsales
from salesdb.orders
group by CustomerID
)
-- main query
select
c.CustomerID,
c.FirstName,
c.LastName,
cts.totalsales
from salesdb.customers  c
left join cte_total_sales cts
on cts.CustomerID=c.CustomerID;

-- MULTIPLE  standalone CTE
-- Find the total sales per customer
-- Find the last order date for each customer see video at 14:44:40

-- NESTED CTE see video at 14:49


-- RECURSIVE CTE
-- -> self_refressing query that repeatedly processes data untill a specific condition meet

/* Generate a sequence of numbers from 1 to 20*/;

with recursive series as (
-- anchor query
select
1 as mynumber
union all 
-- recursicve query
select 
mynumber+1 
from series
where mynumber <20
)
-- main query
select *
from series;


SET max_recursion_depth = 10 -- to limit the repetion
with recursive series as (
-- anchor query
select
1 as mynumber
union all 
-- recursicve query
select 
mynumber+1 
from series
where mynumber <20
)
-- main query
select *
from series;