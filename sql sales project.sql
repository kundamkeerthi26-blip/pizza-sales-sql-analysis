CREATE DATABASE Pizzahut;

CREATE TABLE orders (
order_id int not null primary key,
order_date date not null,
order_time time not null);

CREATE TABLE order_details (
order_details_id int not null primary key,
order_id int not null,
pizza_id int not null,
quantity int not null);

DROP TABLE order_details;

CREATE TABLE order_details (
order_ddetails_id INT PRIMARY KEY,
order_id INT,
pizza_id VARCHAR(50),
quantity INT);


