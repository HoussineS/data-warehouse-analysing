# Data Exploration: Gold Layer Dimensions

This document describes the values found in the dimension tables of the data warehouse.

| Table | Column | Distinct values found |
|---|---|---|
| `gold.dim_customers` | `gender` | 2 genders + `n/a` |
| `gold.dim_customers` | `materila_status` | 2 |
| `gold.dim_customers` | `country` | 6 countries + `n/a` |
| `gold.dim_products` | `category_name` | 4 categories + `NULL` |
| `gold.dim_products` | `sub_category` | 36 subcategories + `NULL` |

## Customers (`gold.dim_customers`)

### Gender

```sql
SELECT DISTINCT gender FROM gold.dim_customers;
```

- Female
- Male
- `n/a` (gender unknown)

### Marital status

```sql
SELECT DISTINCT materila_status FROM gold.dim_customers;
```

- Married
- Single

### Country

```sql
SELECT DISTINCT country FROM gold.dim_customers;
```

- Australia
- Canada
- France
- Germany
- United Kingdom
- United States
- `n/a` (country unknown)

## Products (`gold.dim_products`)

### Product hierarchy

```
Category -> Subcategory -> Product name
```

```sql
SELECT DISTINCT category_name, sub_category
FROM gold.dim_products
ORDER BY category_name, sub_category;
```

| Category | Count | Subcategories |
|---|---|---|
| Accessories | 12 | Bike Racks, Bike Stands, Bottles and Cages, Cleaners, Fenders, Helmets, Hydration Packs, Lights, Locks, Panniers, Pumps, Tires and Tubes |
| Bikes | 3 | Mountain Bikes, Road Bikes, Touring Bikes |
| Clothing | 8 | Bib-Shorts, Caps, Gloves, Jerseys, Shorts, Socks, Tights, Vests |
| Components | 13 | Bottom Brackets, Brakes, Chains, Cranksets, Derailleurs, Forks, Handlebars, Headsets, Mountain Frames, Road Frames, Saddles, Touring Frames, Wheels |
| `NULL` | - | `NULL` |

## Data quality notes

- **Unknown customer values:** `gender` and `country` contain `n/a`. Filter or label these in reports.
- **Uncategorized products:** some products have `NULL` for both category and subcategory. They can be listed with:

```sql
SELECT *
FROM gold.dim_products
WHERE category_name IS NULL OR sub_category IS NULL;
```

- **Column name:** `materila_status` looks like a misspelling of `marital_status`. Renaming it in the gold layer would affect any query that uses the current name.
