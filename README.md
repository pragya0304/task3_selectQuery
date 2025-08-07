
# Task 3: Writing Basic SELECT Queries

# Objective:
In this task, we practiced creating tables, inserting data, and applying different SQL queries using SELECT, WHERE, LIKE, BETWEEN, ORDER BY, LIMIT, and joining two tables using a foreign key.

##  Tools Used:
- MySQL Workbench 

## Database Name:
CREATE DATABASE DB;
USE DB;

In these, we create two tables and perfom query
Two main tables were created:
1. customers
2. orders

Tables Created and Data Inserted:
 Table: customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    age INT,
    registration_date DATE
);
Inserted 5 rows with details like customer name, email, city, age, and registration date.
Table: orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
 Inserted 5 order records linked to the customer table via customer_id.

 Queries Performed:
These are the  Basic Queries:
Display all customer records
→ SELECT * FROM customers;

Display the name and age of customers whose age is greater than 25
→ SELECT name, age FROM customers WHERE age > 25;

Customers whose name starts with 'S'
→ SELECT * FROM customers WHERE name LIKE 'S%';

Customers between the age of 28 and 30
→ SELECT * FROM customers WHERE age BETWEEN 28 AND 30;

Sort customers by age (descending)
→ SELECT * FROM customers ORDER BY age DESC;

Show the top 4 oldest customers
→ SELECT * FROM customers ORDER BY age DESC LIMIT 4;

Orders Table Queries:
View all orders
→ SELECT * FROM orders;

Get details of the orders with order_id = 103
→ SELECT * FROM orders WHERE order_id = 103;

Orders between ID 101 and 104
→ SELECT * FROM orders WHERE order_id BETWEEN 101 AND 104;

First 3 orders
→ SELECT * FROM orders LIMIT 3;

Orders with product name starting with 'H'
→ SELECT * FROM orders WHERE product LIKE 'H%';

Orders where the product has 'a' as the second letter
→ SELECT * FROM orders WHERE product LIKE '_a%';

Key Concepts Learned: 
>>Creating relational tables with foreign keys
>>Data insertion with INSERT
>>Conditional retrieval using WHERE, LIKE, and BETWEEN
>>Sorting and limiting data using ORDER BY and LIMIT
>>Pattern matching with LIKE and wildcards
>>Joining customer and order data through a foreign key relation
