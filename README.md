# Farmers Market SQL Practice 🧺

A set of beginner-to-intermediate SQL exercises built around a real-world **farmers market database** — written as business scenarios you'd actually encounter as a Data Analyst, then solved using core SQL fundamentals only (no JOINs, GROUP BY, or subqueries — those are next on the list).

## Why this project

Most SQL practice problems online feel disconnected from real business questions. This project flips that: every query starts with a stakeholder ("Finance wants...", "The market manager wants...") and a concrete business need, then gets solved against an actual multi-table relational dataset.

## The dataset

A 9-table farmers market database covering vendors, booths, customers, products, purchases, and inventory across multiple market dates.

![ER Diagram](schema.png)

**Tables:** `market_date_info`, `vendor`, `vendor_booth_assignments`, `booth`, `customer`, `customer_purchases`, `product`, `product_category`, `vendor_inventory`

## Concepts covered

| Concept | Concept | Concept |
|---|---|---|
| SELECT / FROM | WHERE | ORDER BY |
| LIMIT | AND / OR | Derived Columns |
| CASE | LIKE | IN |
| CONCAT | ROUND | DISTINCT |

## What's inside

`farmers_market_sql_practice.sql` — 19 solved business questions (a 20th, combining every concept above into one query, is in progress), each with:
- a short business context
- the requirement
- the concepts it's meant to exercise
- the solution query

## Sample question

> **Context:** The operations team wants to study how rain or snow affected market days specifically during the Winter season.
> **Requirement:** Retrieve `market_date`, `market_day`, `market_rain_flag`, and `market_snow_flag` from `market_date_info` where the season is Winter AND it rained or snowed.

```sql
select market_date, market_day, market_rain_flag, market_snow_flag
from market_date_info
where market_season = 'Winter' and (market_rain_flag = 1 or market_snow_flag = 1);
```

## What's next

- Question 20 (full combo of every concept above)
- A second set of questions once JOINs, GROUP BY, HAVING, and subqueries are learned
- Window functions and CTEs further down the line

## Tools

MySQL syntax, tested against a local farmers market dataset.

---

*Part of a self-directed SQL learning path — feedback welcome.*
