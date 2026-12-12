Drop table if exists books;
Create table books(
Book_ID SERIAL primary key,
Title varchar(100),
Author varchar(30),
Genre varchar(30),
Published_Year int,
Price float,
Stock int
);
select * from books;

Drop table if exists customers;
create table customers(
Customer_ID SERIAL Primary key,
Name varchar(60),
Email varchar(70),
Phone int,
City varchar(100),
Country varchar(100)
);
select * from customers;

Drop table if exists orders;
create table orders(
Order_ID SERIAL PRIMARY KEY,
Customer_ID int REFERENCES customers(Customer_Id),
Book_ID int REFERENCES books(book_id), 
Order_Date date,
Quantity int,
Total_Amount float
);
select * from orders;

----1 1) Retrieve all books in the "Fiction" genre
select * from books
where genre ='Fiction';

-----2) Find books published after the year 1950
select * from books 
where published_year >1950;

-----3) List all customers from the Canada
select * from customers
where country ='Canada';

----4) Show orders placed in November 2023
select * from orders
where order_date BETWEEN '2023-11-01' AND '2023-11-30';

----5) Retrieve the total stock of books available
select SUM(stock) as total_stock from books;

----6) Find the details of the most expensive book
select * from books
order by price desc
limit 1;

----7) Show all customers who ordered more than 1 quantity of a boo
select * from orders
where quantity>1;

----8) Retrieve all orders where the total amount exceeds $20
select * from orders
where total_amount>20
order by total_amount desc;

---9) List all genres available in the Books table
select DISTINCT genre from books;

---10) Find the book with the lowest stock
select * from books
order by stock asc
LIMIT 1;

---11) Calculate the total revenue generated from all orders
select sum(total_amount) from orders;

---Advance Queries

---1) Retrieve the total number of books sold for each genre
select b.Genre, SUM(o.quantity) as Total_SOLD_Books 
from orders as o
JOIN books b 
ON b.book_id = o.book_id
Group by genre;

----2) Find the average price of books in the "Fantasy" genr
Select avg(price) from books
where genre ='Fantasy';

-----3) List customers who have placed at least 2 order
select o.customer_id,c.name, COUNT(o.order_id) as order_count
from orders o
JOIN customers c
ON c.customer_id = o.customer_id 
Group by o.customer_id, c.name
having count(order_Id) >=2;

----4) Find the most frequently ordered book
select b.book_id, b.title, COUNT(o.order_id) as order_count
from orders o
JOIN books b
ON b.book_id = o.book_id
Group by b.book_id, b.title
Order by order_count desc limit 1;

----5) Show the top 3 most expensive books of 'Fantasy' Genre 
select book_id, title, price 
from books
where genre='Fantasy'
order by price desc
Limit 3;

---6) Retrieve the total quantity of books sold by each author
select SUM(o.quantity) as total_quantity, b.author
from books b
join orders o
ON b.book_id = o.book_id
Group by author;

----7) List the cities where customers who spent over $30 are locate
select distinct c.city, total_amount
from orders o
JOIN customers c
ON c.customer_id=o.customer_id
where o.total_amount >30;

---8) Find the customer who spent the most on orders
select c.name,c.customer_id, SUM(o.total_amount) as Total_spent
from orders o
JOIN customers c 
ON c.customer_id = o.customer_id
Group by c.customer_id, c.name
Order by Total_spent desc
LIMIT 1;
select * from books;
select * from customers;
select * from orders;

----9) Calculate the stock remaining after fulfilling all order
Select b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) as ORDER_QTY,
      b.stock- COALESCE(SUM(o.quantity),0) AS remaining_qty 
from books b 
LEFT JOIN orders o
ON b.book_id = o.book_id
Group by b.book_id
order by b.book_id asc;


