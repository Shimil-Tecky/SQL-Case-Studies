    create database hi;
    use hi;
    
    
    create table customers(
			customer_id int primary key,
            customer_name varchar(30),
            city varchar(30),
            signup_date date,
            email varchar(100));
            
	create table products(
			product_id int primary key,
            product_name varchar(30),
            category varchar(50),
            unit_price int,
            stock_qty int);
            
            
	create table orders( 
			order_id int primary key,
            customer_id int, foreign key(customer_id)
            references customers(customer_id),
            order_date date,
            status varchar(10),
            payment_mode varchar(20));
            
	create table order_items(
			item_id int primary key,
            order_id int, foreign key(order_id)
            references orders(order_id),
            product_id int, foreign key(product_id)
            references products(product_id),
            quantity int,
            discount_pct int);
            
            
            
INSERT INTO customers VALUES
(1,'Anjali Menon','Kochi','2024-11-05','anjali.menon@mail.com'),
(2,'Rahul Nair','Thiruvananthapuram','2024-12-12','rahul.nair@mail.com'),
(3,'Sneha Pillai','Kozhikode','2025-01-03',NULL),
(4,'Arjun Das','Bengaluru','2025-01-15','arjun.das@mail.com'),
(5,'Fathima Noor','Kochi','2025-01-20','fathima.noor@mail.com'),
(6,'Vishnu Prasad','Chennai','2025-02-02','vishnu.p@mail.com'),
(7,'Meera Krishnan','Kochi','2025-02-14',NULL),
(8,'Joseph Mathew','Kottayam','2025-03-01','joseph.m@mail.com'),
(9,'Divya Raj','Bengaluru','2025-03-18','divya.raj@mail.com'),
(10,'Kiran Kumar','Chennai','2025-04-05','kiran.k@mail.com');
 
INSERT INTO products VALUES
(101,'Wireless Mouse','Electronics',799.00,150),
(102,'Bluetooth Headphones','Electronics',2499.00,80),
(103,'Smartphone Case','Accessories',399.00,300),
(104,'Laptop Backpack','Accessories',1299.00,120),
(105,'Running Shoes','Footwear',2999.00,60),
(106,'Sandals','Footwear',899.00,90),
(107,'Water Bottle','Home',549.00,200),
(108,'Desk Lamp','Home',1199.00,45),
(109,'Smart Watch','Electronics',4999.00,40);
 
INSERT INTO orders VALUES
(1001,1,'2025-01-10','Delivered','UPI'),
(1002,2,'2025-01-18','Delivered','Card'),
(1003,4,'2025-01-25','Cancelled','COD'),
(1004,1,'2025-02-05','Delivered','Card'),
(1005,5,'2025-02-12','Delivered','UPI'),
(1006,3,'2025-02-20','Returned','COD'),
(1007,6,'2025-02-27','Delivered','UPI'),
(1008,2,'2025-03-04','Delivered','Card'),
(1009,4,'2025-03-15','Delivered','UPI'),
(1010,5,'2025-03-22','Delivered','Card'),
(1011,8,'2025-03-28','Delivered','COD'),
(1012,1,'2025-04-08','Delivered','UPI'),
(1013,9,'2025-04-14','Cancelled','Card'),
(1014,6,'2025-04-21','Delivered','Card'),
(1015,2,'2025-05-03','Delivered','UPI'),
(1016,4,'2025-05-11','Delivered','Card'),
(1017,5,'2025-05-19','Shipped','UPI'),
(1018,8,'2025-05-27','Delivered','COD'),
(1019,1,'2025-06-06','Delivered','Card'),
(1020,9,'2025-06-14','Delivered','UPI');
 
INSERT INTO order_items VALUES
(1,1001,101,2,0),(2,1001,103,1,0),
(3,1002,102,1,10),
(4,1003,105,1,0),
(5,1004,104,1,5),(6,1004,107,2,0),
(7,1005,109,1,0),
(8,1006,106,2,0),
(9,1007,105,1,10),(10,1007,103,2,0),
(11,1008,102,2,5),
(12,1009,101,1,0),(13,1009,107,1,0),(14,1009,106,1,0),
(15,1010,109,1,10),
(16,1011,104,1,0),
(17,1012,102,1,0),(18,1012,103,3,10),
(19,1013,109,1,0),
(20,1014,105,2,0),
(21,1015,101,3,5),(22,1015,107,2,0),
(23,1016,102,1,0),
(24,1017,106,3,0),
(25,1018,101,1,0),(26,1018,103,1,0),
(27,1019,109,2,5),
(28,1020,104,2,0),(29,1020,107,1,0);

-- Q1
	select customer_id,customer_name,signup_date from customers where city='Kochi' order by signup_date asc limit 5;
    
-- Q2 
	select status,count(order_id) as total_count from orders group by status order by total_count desc;
    
-- Q3
	select customer_id,customer_name,city from customers where email is null;
    
-- Q4
	SELECT p.category, SUM(o.quantity) AS total_units FROM products p JOIN order_items o
	ON p.product_id = o.product_id GROUP BY p.category ORDER BY total_units DESC;
    
-- Q5
	select o.order_id,c.customer_name,o.order_date,o.status from customers c join orders o
    on c.customer_id = o.customer_id where o.order_date>='2025-03-01' and o.order_date<='2025-04-01';
    
-- Q6
    
-- Q7

-- Q8
	select c.customer_id, c.customer_name,c.city FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);
    
-- Q9
	select p.product_id,p.product_name FROM products p WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.product_id = p.product_id);
    
-- Q10

-- Q11

-- Q12

-- Q13

-- Q14
	
