# 📚 Online Book Store Management System (SQL Project)

## 📌 Project Overview

This project is an **Online Book Store Database Management System** built using **PostgreSQL**. It demonstrates database design, data analysis, and SQL querying skills through a real-world bookstore scenario.

The project includes database creation, table relationships, data retrieval, aggregation, filtering, joins, and business-oriented analytical queries.

---

## 🛠️ Technologies Used

* PostgreSQL
* SQL
* Relational Database Management System (RDBMS)

---

## 🗄️ Database Schema

The project consists of three main tables:

### 📖 Books

Stores book-related information:

* Book ID
* Title
* Author
* Genre
* Published Year
* Price
* Stock

### 👤 Customers

Stores customer details:

* Customer ID
* Name
* Email
* Phone
* City
* Country

### 🛒 Orders

Stores purchase transactions:

* Order ID
* Customer ID
* Book ID
* Order Date
* Quantity
* Total Amount

---

## 🔗 Database Relationships

* One Customer can place multiple Orders.
* One Book can be ordered multiple times.
* Orders table acts as a bridge between Customers and Books.

---

## 📊 SQL Concepts Demonstrated

### Basic Queries

* Filtering records using `WHERE`
* Sorting data using `ORDER BY`
* Finding distinct values
* Aggregate functions (`SUM`, `AVG`)
* Limiting results using `LIMIT`

### Advanced Queries

* Joins (`INNER JOIN`, `LEFT JOIN`)
* Grouping data using `GROUP BY`
* Filtering groups using `HAVING`
* Revenue calculations
* Customer spending analysis
* Inventory tracking
* Best-selling book analysis

---

## 📈 Business Insights Generated

✔ Total revenue generated from all orders

✔ Most expensive book available

✔ Lowest stock book

✔ Total books sold by genre

✔ Average book price by genre

✔ Customers with multiple orders

✔ Most frequently ordered book

✔ Top spending customer

✔ Remaining inventory after fulfilling orders

✔ Cities where customers spent more than $30

---

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

* Database design and normalization
* Writing efficient SQL queries
* Using joins and aggregations
* Generating business insights from data
* Inventory and sales analysis
* PostgreSQL database management

---

## 🚀 How to Run

1. Create a PostgreSQL database.
2. Execute the SQL script.
3. Create the required tables.
4. Import the dataset (Books, Customers, Orders).
5. Run the provided SQL queries to generate insights.

---

## 👨‍💻 Author

**Ammar Riyaz Shaikh**

🎓 Bachelor of Computer Applications (BCA)

📊 Aspiring Data Analyst | SQL | PostgreSQL | Power BI | Python
