
Task 3 – SQL for Data Analysis (MySQL)

This project is part of the 'Data Analyst Internship – Task 3', where the goal is to learn how to query, manipulate, and analyze structured data using 'MySQL'.
The project includes SQL queries, joins, aggregations, subqueries, views, indexes, and output screenshots.


Objective

* Understand SQL fundamentals
* Query relational data using MySQL
* Use filtering, sorting, grouping, joining
* Write subqueries & aggregate functions
* Create database views
* Optimize queries using indexes
* Analyze real-world ecommerce-style data


Tools Used

MySQL Workbench / MySQL Server**
SQL (DDL + DML + Queries)
CSV sample datasets (optional)



Project Structure

Task3-SQL-Analysis/
│── README.md
│── task3_mysql
│── users.csv
│── orders.csv
│── products.csv
│── screenshots/
│     ├── select_users.png
│     ├── orders_gt_500.png
│     ├── orders_order_by_amount_desc.png
│     ├── revenue_by_user.png
│     ├── inner_join_users_orders.png
│     ├── left_join_users_orders.png
│     ├── arpu.png
│     ├── users_spent_above_avg.png
│     └── user_revenue_view.png



Database Schema

The MySQL database used is:

Database: `ecommerce_db`

Tables:

users – stores customer info
orders – stores order and purchase amounts
products – product details


 Key SQL Topics Covered

✔ SELECT

✔ WHERE filtering

✔ ORDER BY sorting

✔ GROUP BY aggregation

✔ INNER JOIN

✔ LEFT JOIN

✔ Subqueries

✔ Views

✔ Index optimization

✔ Handling NULL values



Queries Included (from `task3_mysql`)

1. Select all users

SELECT * FROM users;


2. Orders above 500

SELECT * FROM orders WHERE amount > 500;


3. Orders sorted by amount

SELECT * FROM orders ORDER BY amount DESC;


4. Revenue by user

SELECT user_id, SUM(amount) AS total_revenue
FROM orders
GROUP BY user_id;


5. INNER JOIN

SELECT u.name, u.email, o.order_id, o.amount
FROM users u
INNER JOIN orders o ON u.user_id = o.user_id;


### 6. LEFT JOIN

```sql
SELECT u.name, o.order_id, o.amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;
```

7. ARPU (Average Revenue Per User)

SELECT AVG(user_total) AS ARPU FROM (
    SELECT user_id, SUM(amount) AS user_total FROM orders GROUP BY user_id
) AS t;


8. Subquery — Users who spent above avg

SELECT user_id, SUM(amount) AS total_spent
FROM orders
GROUP BY user_id
HAVING SUM(amount) > (SELECT AVG(amount) FROM orders);


9. View creation

CREATE OR REPLACE VIEW user_revenue_view AS
SELECT user_id, SUM(amount) AS total_revenue
FROM orders
GROUP BY user_id;


10. Query optimization using index

CREATE INDEX idx_orders_user_id ON orders(user_id);



Screenshots Included

All required outputs are added inside the `screenshots/` folder:

| Screenshot                        | Description                     |
| --------------------------------- | ------------------------------- |
| `select_users.png`                | Output of `SELECT * FROM users` |
| `orders_gt_500.png`               | Orders > 500                    |
| `orders_order_by_amount_desc.png` | Sorted orders                   |
| `revenue_by_user.png`             | GROUP BY summary                |
| `inner_join_users_orders.png`     | INNER JOIN results              |
| `left_join_users_orders.png`      | LEFT JOIN results               |
| `arpu.png`                        | ARPU calculation                |
| `users_spent_above_avg.png`       | Subquery output                 |
| `user_revenue_view.png`           | View result                     |


How to Run This Project

1. Open MySQL Workbench
2. Create a new SQL file
3. Paste the contents of 'task3_mysql'
4. Execute the script
5. Run each SELECT/JOIN/VIEW query individually
6. Compare your output with the screenshots


 