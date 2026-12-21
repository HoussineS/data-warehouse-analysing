# 📊 Sales Data Warehouse – Gold Layer Exploratory Data Analysis (EDA)

An end-to-end exploratory data analysis of a **sales data warehouse** built with **SQL Server (T-SQL)**.
The analysis runs directly on the **Gold layer** views (a star schema) that integrate **ERP** and **CRM** source data into one clean, business-ready model.

> **Author:** Houssine Slimen
> **Tools:** Microsoft SQL Server, SQL Server Management Studio (SSMS 22), T-SQL

---

## 📑 Table of Contents

1. [Project Overview](#-project-overview)
2. [Data Warehouse Requirements](#-data-warehouse-requirements)
3. [Gold Layer Data Model](#-gold-layer-data-model)
4. [EDA Methodology](#-eda-methodology)
5. [Key Results](#-key-results)
6. [Business Insights](#-business-insights)
7. [Data Quality Observations](#-data-quality-observations)
8. [SQL Techniques Used](#-sql-techniques-used)
9. [How to Reproduce](#-how-to-reproduce)
10. [Next Steps](#-next-steps)

---

## 🎯 Project Overview

The goal of this project is to **understand the sales business through data**: what is sold, to whom, where, and which products and customers drive revenue.

Instead of working on raw files, the analysis queries the **Gold layer**, the final, curated layer of the warehouse. Here the data is already cleaned, integrated and modelled for analytics. This makes the EDA fast, reliable and easy to read.

**What this project covers**

- Exploring the structure of the warehouse (dimensions and facts)
- Profiling every dimension (customers, products, geography, categories)
- Computing the core business measures (revenue, quantity, orders, price…)
- Ranking products, categories, sub-categories and customers (best vs. worst)
- Validating data consistency with joins (orphan products, customers without orders)

---

## 🏗️ Data Warehouse Requirements

The warehouse behind this analysis was designed around the following requirements:

| Requirement | Description |
|---|---|
| **Data sources** | Data from an **ERP** system and a **CRM** system, delivered as **CSV files** |
| **Data quality** | Clean the data first: remove nulls, illogical values, inconsistencies, etc. |
| **Data integration** | Combine both sources into **one user-friendly data model** |
| **Scope** | Focus on the **latest data only**. Historization is not required |
| **Documentation** | Provide clear documentation of the data model |

The result is a **Gold layer** exposed as SQL views, in the `gold` schema.

---

## 🗂️ Gold Layer Data Model

A **star schema** with one fact table and two dimensions:

```
                ┌──────────────────────┐
                │   gold.dim_customers │
                │──────────────────────│
                │ customer_key  (PK)   │
                │ customer_id          │
                │ customer_number      │
                │ first_name           │
                │ last_name            │
                │ gender               │
                │ marital status       │
                │ birthdate            │
                │ country              │
                │ create_date          │
                └──────────┬───────────┘
                           │ 1
                           │
                           │ N
                ┌──────────┴───────────┐
                │   gold.fact_sales    │
                │──────────────────────│
                │ order_number         │
                │ product_key   (FK)   │
                │ customer_key  (FK)   │
                │ sales_amount         │
                │ quantity             │
                │ price                │
                └──────────┬───────────┘
                           │ N
                           │
                           │ 1
                ┌──────────┴───────────┐
                │   gold.dim_products  │
                │──────────────────────│
                │ product_key   (PK)   │
                │ product_name         │
                │ category_name        │
                │ sub_category         │
                │ product_cost         │
                └──────────────────────┘
```

**Product hierarchy:** `category → sub-category → product name`

| View | Role | Grain |
|---|---|---|
| `gold.fact_sales` | Fact | One row per product per order line |
| `gold.dim_customers` | Dimension | One row per customer |
| `gold.dim_products` | Dimension | One row per product |

---

## 🔎 EDA Methodology

The analysis follows a structured, layered approach, from understanding the data to ranking it:

| Step | Goal | Examples |
|---|---|---|
| **1. Dimensions exploration** | Learn what values each dimension holds | Distinct countries, genders, marital statuses, categories, sub-categories |
| **2. Measures exploration** | Get the big-picture numbers | Total sales, quantity, average price, orders, products, customers |
| **3. Magnitude analysis** | Compare a measure across a dimension | Customers by country / gender, products by category, revenue by category, items by country |
| **4. Ranking analysis** | Find the best and worst performers | Top/bottom products, top categories and sub-categories, top customers |

---

## 📈 Key Results

### 1. Dimensions exploration

| Dimension | Finding |
|---|---|
| Countries | **6 countries** (plus an `n/a` value for unknown) |
| Gender | **3 unique values** (Female, Male, `n/a`) |
| Categories | **4 product categories** (Accessories, Bikes, Clothing, Components) |
| Sub-categories | **36 unique sub-categories**, e.g. Road Bikes, Mountain Bikes, Touring Bikes, Helmets, Tires and Tubes, Jerseys, Brakes, Wheels… |

### 2. Measures exploration – the "Big Numbers" report

All core KPIs are combined into **one report** with `UNION ALL`:

| Measure | Value |
|---|---:|
| **Total Sales** | **29,353,880** |
| **Total Quantity** | **60,419** items |
| **Average Price** | **486** |
| **Total Orders** | **27,658** |
| Products with at least one order | 130 |
| Total products | 295 |
| Customers who placed an order | 18,483 |
| Total customers | 18,484 |
| Customers who never ordered | 1 |

### 3. Ranking analysis

**Top 3 categories by revenue**

| Rank | Category | Revenue |
|:--:|---|---:|
| 1 | Bikes | 28,313,977 |
| 2 | Accessories | 700,187 |
| 3 | Clothing | 339,716 |

**Top 3 sub-categories by revenue** (all of them are bikes)

| Rank | Sub-category | Revenue |
|:--:|---|---:|
| 1 | Road Bikes | 14,519,438 |
| 2 | Mountain Bikes | 9,949,959 |
| 3 | Touring Bikes | 3,844,580 |

**Top 5 products by revenue**

| Rank | Product | Revenue |
|:--:|---|---:|
| 1 | Mountain-200 Black - 46 | 1,371,159 |
| 2 | Mountain-200 Black - 42 | 1,363,128 |
| 3 | Mountain-200 Silver - 38 | 1,339,394 |
| 4 | Mountain-200 Silver - 46 | 1,301,029 |
| 5 | Mountain-200 Black - 38 | 1,294,854 |

**Bottom 5 products by revenue**

| Rank | Product | Revenue |
|:--:|---|---:|
| 1 | Racing Socks - L | 2,430 |
| 2 | Racing Socks - M | 2,682 |
| 3 | Patch Kit/8 Patches | 6,382 |
| 4 | Bike Wash - Dissolver | 7,272 |
| 5 | Touring Tire Tube | 7,440 |

**Customers**

- The **top 5 customers** each generated roughly **13K–16K** in revenue.
- The **3 customers with the fewest orders** placed only **1 order** each.

### 4. Magnitude analysis

- **Customers by gender:** nearly balanced, about **9.1K female** and **9.3K male**.
- **Customers by country:** the **United States is the largest market** with **7,482 customers**, followed by the other five countries (including the United Kingdom).
- Revenue by customer, quantity by country and products by category were also computed (see the SQL script).

---

## 💡 Business Insights

- 🚲 **Revenue is highly concentrated in Bikes.** Bikes bring in about **96% of total revenue**, and the top 3 sub-categories are all bike types.
- 🏔️ **The Mountain-200 family dominates the product ranking.** All 5 best-selling products are Mountain-200 variants (Black and Silver).
- 🧦 **Accessories and Clothing are low-ticket.** The weakest products are socks, patch kits, cleaners and tubes, which are cheap items that sell in small amounts.
- 📦 **Many products never sold.** Out of **295 products**, only **130 have sales**, so **165 products (about 56%) have no orders**. This is a point to check for catalogue clean-up or promotion.
- 🌍 **The US is the main customer base** (7,482 customers).
- 👥 **Customer base is balanced by gender.**
- ✅ **The warehouse is consistent.** Only 1 of 18,484 customers has no order (`AW00016864`, Grace Ramirez), found by a `LEFT JOIN … WHERE key IS NULL` check.

---

## 🧹 Data Quality Observations

| Observation | Detail |
|---|---|
| `n/a` values | Gender and country use `n/a` for unknown values, so they are filtered out in the analysis (`WHERE gender != 'n/a'`) |
| `NULL` category | A few products have no category or sub-category (`NULL`) and are excluded from category counts |
| Column naming | The marital-status column in `gold.dim_customers` is named `materila_status` (typo). Queries must use that exact name, and it can be renamed in the view |
| Customer without orders | 1 customer exists in the dimension but not in the fact table |
| Products without sales | 165 products exist in `dim_products` with no matching row in `fact_sales` |

---

## 🛠️ SQL Techniques Used

- Aggregations: `SUM`, `AVG`, `COUNT(DISTINCT …)`, `ROUND`
- Joins: `INNER`, `LEFT`, `RIGHT`, used for ranking and for finding unmatched keys
- Ranking with `TOP (n)` and `ORDER BY … DESC / ASC`
- `GROUP BY` over several dimensions
- `ISNULL` to handle missing values
- `UNION ALL` to build a single measures report
- `DISTINCT` for dimension profiling

**Example – top 3 categories by revenue**

```sql
SELECT TOP (3)
    p.category_name,
    SUM(s.sales_amount) AS total_revenue
FROM gold.fact_sales s
JOIN gold.dim_products p
    ON s.product_key = p.product_key
GROUP BY p.category_name
ORDER BY total_revenue DESC;
```

**Example – one report with all key measures**

```sql
SELECT 'Total Sales'    AS measure_name, SUM(sales_amount)            AS measure_value FROM gold.fact_sales
UNION ALL
SELECT 'Total Quantity',                 SUM(quantity)                                 FROM gold.fact_sales
UNION ALL
SELECT 'Average Price',                  AVG(price)                                    FROM gold.fact_sales
UNION ALL
SELECT 'Total Orders',                   COUNT(DISTINCT order_number)                  FROM gold.fact_sales
UNION ALL
SELECT 'Total Products',                 COUNT(DISTINCT product_key)                   FROM gold.dim_products;
```

---

## ▶️ How to Reproduce

1. Build the data warehouse (ERP + CRM CSV files → Gold layer views in the `gold` schema).
2. Open **SQL Server Management Studio**, connect to your instance and select the warehouse database.
3. Run the EDA script step by step: dimensions → measures → magnitude → ranking.
4. Compare your results with the **Key Results** above.

---

## 🚀 Next Steps

- Add **time-based analysis** (sales by year / month, trends, running totals)
- **Part-to-whole** analysis (share of each category in total revenue)
- **Customer segmentation** (VIP / Regular / New) by spend and activity
- **Product performance segments** (high / medium / low)
- Build the final **customer and product reports as views**
- Visualize the results in **Power BI**

---

## 📬 Contact

**Houssine Slimen** · GitHub: [@HoussineS](https://github.com/HoussineS)

⭐ If you found this project useful, feel free to star the repository!
