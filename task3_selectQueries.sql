Create database DB;
use DB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    age INT,
    registration_date DATE
);
insert into customers (customer_id , name , email, city , age , registration_date)values(1, 'Amit Sharma', 'amit@example.com', 'Delhi', 28, '2023-05-10'),
(2, 'Priya Mehra', 'priya@example.com', 'Mumbai', 22, '2024-01-15'),
(3, 'Ravi Singh', 'ravi@example.com', 'Delhi', 35, '2023-08-20'),
(4, 'Sneha Roy', 'sneha@example.com', 'Kolkata', 30, '2024-02-01'),
(5, 'John Dsouza', 'john@example.com', 'Bangalore', 25, '2022-12-10');
select * from customers;

select name, age from customers
where age>25;

select * from customers
where name like 's%';

select * from customers where age between 28 and 30;

select * from customers order by age desc ;

select * from customers order by age desc limit 4;

create table orders(    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (order_id, customer_id, product, amount, order_date) VALUES
(101, 1, 'Mobile', 15000.00, '2024-06-10'),
(102, 2, 'Laptop', 55000.00, '2024-06-11'),
(103, 1, 'Headphones', 2000.00, '2024-06-15'),
(104, 3, 'Monitor', 8000.00, '2024-07-01'),
(105, 4, 'Keyboard', 1500.00, '2024-07-05');

select * from orders;

select * from orders where order_id = 103;

select * from orders where order_id between 101 and 104;

select * from orders limit 3;
select * from orders where product LIKE 'H%';

select * from orders where product LIKE '_a%';
