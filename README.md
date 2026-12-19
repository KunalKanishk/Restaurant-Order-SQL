# 🍽️ Restaurant Order Analysis with SQL

An exploratory SQL analysis of a restaurant's menu and customer orders, built to understand **what's on the menu, what customers order, and who spends the most**.

## 📌 Project Overview

A restaurant serving Italian, Mexican, Asian and American cuisine wants to know which menu items are working and which aren't. Using MySQL, this project explores a three-month window of order data (January–March 2023) and answers questions about menu pricing, order sizes, popular items and high-spend orders.

## 🗂️ Repository Contents

| File | Description |
|------|-------------|
| `create_restaurant_db.sql` | Setup script: creates `restaurant_db`, both tables, and loads all the data |
| `Restaurant.sql` | All analysis queries, organized by objective |
| `menu_items.csv` | Source CSV: menu data: 32 items with name, category and price |
| `order_details.csv` | Source CSV: order data: 12,234 rows, one per item ordered |

## 🧱 Data Dictionary

**menu_items**

| Column | Description |
|--------|-------------|
| `menu_item_id` | Unique ID of the menu item |
| `item_name` | Name of the dish |
| `category` | Cuisine type (American, Asian, Italian, Mexican) |
| `price` | Price of the dish (USD) |

**order_details**

| Column | Description |
|--------|-------------|
| `order_details_id` | Unique ID of each item line |
| `order_id` | ID of the order (an order can contain several items) |
| `order_date` | Date the order was placed |
| `order_time` | Time the order was placed |
| `item_id` | Foreign key to `menu_items.menu_item_id` |

## 🎯 Objectives & Queries

**1. Explore the `menu_items` table**
- Total number of items on the menu
- Least and most expensive items (overall and within Italian)
- Number of dishes and average price per category

**2. Explore the `order_details` table**
- Date range covered by the data
- Total orders and total items ordered
- Orders with the most items, and how many orders had more than 12 items

**3. Analyze customer behavior**
- Join `order_details` and `menu_items` into a single view
- Least and most ordered items, with their categories
- Top 5 orders by total spend
- Category-level breakdown of the highest-spend order(s)

## 🔍 Key Findings

- **Menu:** 32 items across 4 categories: Mexican (9), Italian (9), Asian (8), American (6).
- **Pricing:** Edamame is the cheapest item ($5.00) and Shrimp Scampi the most expensive ($19.95), which is also the priciest Italian dish. Italian has the highest average price (~$16.75), American the lowest (~$10.07).
- **Orders:** 5,370 orders and 12,234 item lines were recorded.
- **Large orders:** The biggest orders contain 14 items, and 23 orders had more than 12 items.
- **Popularity:** Hamburger (622) and Edamame (620) are the most ordered items; Chicken Tacos (123) are the least ordered.
- **Top spender:** Order **#440** spent the most (**$192.15**), followed by #2075, #1957, #330 and #2675 (all above $185).
- **Revenue by category:** Italian leads (~$49.5K), then Asian (~$46.7K), Mexican (~$34.8K) and American (~$28.2K). Italian earns the most despite not being the most ordered, thanks to higher prices.

## 💡 Recommendations

- Promote or rework underperforming items such as Chicken Tacos.
- Lean into Italian and Asian dishes, which drive the most revenue.
- Use top-spend order patterns to design group or combo offers.

## 🛠️ Tools & SQL Concepts Used

- **MySQL**
- `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`
- Aggregations: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `JOIN`, `UNION ALL`, subqueries, `LIKE`, aliases

## ▶️ How to Run

1. Open `create_restaurant_db.sql` in MySQL (Workbench or the command line) and run it. It drops and recreates `restaurant_db`, creates the `menu_items` and `order_details` tables with proper data types (`DATE`, `TIME`, `DECIMAL`), and inserts all rows.
   ```bash
   mysql -u your_user -p < create_restaurant_db.sql
   ```
2. Open `Restaurant.sql` and run the analysis queries section by section.

> The CSV files are included for reference. You don't need to import them if you use the setup script.

## ⚠️ Data Notes

- 137 rows in `order_details` have a missing (`NULL`) `item_id`. They are counted in order and item totals but drop out of any join with `menu_items`, so spend figures only reflect matched items.
- The highest-spend order IDs are hardcoded in the last query; update them if the data changes.

## 🚀 Possible Next Steps

- Analyze sales by day of week and hour to find peak times
- Build a dashboard in Tableau or Power BI
- Add window functions (e.g. `RANK`) to replace the hardcoded order IDs

## 👤 Author

**Your Name** · [LinkedIn](https://linkedin.com/in/your-profile) · [GitHub](https://github.com/your-username)
