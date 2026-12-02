# Data Digger – SQL Database Management System

## 📌 Project Overview

**Data Digger** is a SQL-based database management project developed using MySQL. This project focuses on managing customer information, orders, products, and order details.

It demonstrates practical SQL operations such as database creation, table creation, inserting records, updating data, deleting records, filtering, sorting, aggregate functions, and foreign key relationships.

## 🎯 Project Objectives

- Understand database creation and management.
- Perform CRUD operations (Create, Read, Update, Delete).
- Manage customer and product information.
- Store and manage customer orders.
- Understand primary keys and foreign keys.
- Perform data filtering and sorting.
- Use aggregate functions to analyze data.
- Practice SQL queries using multiple related tables.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Language:** SQL
- **Tool:** MySQL Command Line / MySQL Workbench

## 📂 Database Structure

Database Name: `data_digger`

This project contains four main tables:

### 1. Customers

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT | Primary Key |
| Name | VARCHAR(30) | Customer Name |
| Email | VARCHAR(30) | Customer Email |
| Address | VARCHAR(30) | Customer Address |

### 2. Orders

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT | Primary Key |
| OrderDate | DATE | Order Date |
| CustomerID | INT | Foreign Key |
| TotalAmount | DECIMAL(10,2) | Total Order Amount |

### 3. Products

Stores product information.

| Column | Data Type | Description |
|---|---|---|
| ProductID | INT | Primary Key |
| ProductName | VARCHAR(25) | Product Name |
| Price | DECIMAL(10,2) | Product Price |
| Stock | INT | Available Stock |

### 4. Fields (Order Details)

Stores individual product details associated with orders.

| Column | Data Type | Description |
|---|---|---|
| OrderDetailID | INT | Primary Key |
| OrderID | INT | Foreign Key |
| ProductID | INT | Foreign Key |
| Quantity | INT | Product Quantity |
| SubTotal | DECIMAL(10,2) | Subtotal Amount |

## 🔗 Table Relationships

- Customers → Orders: One-to-Many Relationship.
- Orders → Fields: One-to-Many Relationship.
- Products → Fields: One-to-Many Relationship.

Foreign keys are used to maintain relationships between the tables.

## ⚙️ SQL Operations Performed

### 1. Database Operations
- CREATE DATABASE
- USE DATABASE

### 2. Table Operations
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT
- NOT NULL

### 3. CRUD Operations
- INSERT INTO
- SELECT
- UPDATE
- DELETE

### 4. Filtering and Sorting
- WHERE
- BETWEEN
- ORDER BY
- GROUP BY
- LIMIT

### 5. Aggregate Functions
- MAX()
- MIN()
- AVG()
- SUM()
- COUNT()

## 📊 Project Analysis

This project performs different types of data analysis:

- Find the maximum order amount.
- Find the minimum order amount.
- Calculate the average order amount.
- Retrieve orders placed during November 2026.
- Find products within a specific price range.
- Sort products by price.
- Calculate total revenue from order details.
- Find product quantities grouped by ProductID.
- Identify customer and product information.

## 📁 Project Structure

```text
Data-Digger/
│
├── README.md
├── output.txt
└── data_digger.sql
```

## 🚀 How to Run the Project

1. Install MySQL on your computer.
2. Open MySQL Command Line or MySQL Workbench.
3. Create a new SQL file.
4. Copy the project SQL queries into the file.
5. Execute the queries in sequence.
6. Use SELECT statements to view the results.

## 📚 What I Learned

Through this project, I practiced:

- Creating and managing databases.
- Designing relational database tables.
- Understanding primary and foreign keys.
- Performing CRUD operations.
- Filtering and sorting records.
- Using aggregate functions.
- Managing relationships between multiple tables.
- Analyzing data using SQL queries.

## 👨‍💻 Author

**Harshit**

Project Name: Data Digger  
Technology: MySQL  
Project Type: SQL Database Management & Data Analysis

---

⭐ **Thank you for checking out my Data Digger project!**