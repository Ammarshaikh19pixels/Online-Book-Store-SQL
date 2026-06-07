DROP TABLE IF EXISTS Books;

CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);
 Select * from Books;
 Select * from Customers;
 Select * from Orders;
 
-- Basic Query

-- 1) retrive all books in 'fiction' genre

Select * from Books b
Where genre='Fiction';

--2) Find books publishsed after the year 1950
Select title 
from Books
Where published_year > 1950;

--3)List all the customer from canada

Select * from Customers 
where country='Canada';

--4)Show orders placed in November 2023

Select * from Orders
where order_date BETWEEN '2023-11-01'AND '2023-11-013';

--5)Retrive Total stock of book available

Select sum(stock) as Total_stock
from Books;

-- 6)Find Details of most Expensive Book 

Select * from Books Order by price Desc Limit 1;

--7)Show all the Customer who orderd more than 1 Quantity of a book

Select * from Orders
where Quantity>1;

--8)Retrive all order where the total amount exceeds $20

Select * from Orders
where total_amount>20;

--9) List all the genre available in  books table 
Select Distinct genre from Books;

--10) Find the book with lowest Stock

Select title,author,price,stock from Books ORder by stock asc Limit 1; 

--11) Calculate Total Revenue Genrated from all orders

Select sum(total_amount) as Total_Revenue
from Orders ;

--ADVANCE QUERIES

--1)Retrive total number of books sold for each genre     

Select b.genre,sum(o.quantity)
from Books b
Join Orders o
On o.book_id=b.book_id
GROUP BY genre;

--2) Find Average price of book in fantasy genre 

Select Avg(price) as Avg_price
from Books
where genre='Fantasy'

--3) List the Customer who have atleast placed 2 orders

Select customer_id,count(order_id) as Total_order
from Orders
group by customer_id
having count(order_id)>=2;

--4)Find out most frequently ordered book 

Select b.title,b.book_id,Count(o.order_id) as Totalz
from Orders o
Join Books b
ON o.book_id=b.book_id
group by b.book_id
Order By Count(o.order_id) desc Limit 1;

--5)Top 3 most Expensive books of fantasy genre

Select * from Books
where genre='Fantasy'
order by price desc Limit 3;

--6) retrive total quantity of book  saled by each author

Select b.author,sum(o.quantity) as Quantity_sold
from Books b
Join Orders o
On b.book_id=o.book_id
Group by b.author;

--7)List the City where customer who spend over $30 are located
Select Distinct c.city,o.total_amount
from Customers c
Join ORders o
ON c.customer_id=o.customer_id
Where o.total_amount>=30
Group by c.city,o.total_amount;

--8)Find Customer who spend most on orders
Select Customers.customer_id,Customers.name,sum(Orders.total_amount) as totalz from Customers
Join Orders
On Customers.customer_id=Orders.customer_id
Group by Customers.customer_id,Customers.name
Order by totalz desc Limit 1; 

--9)Calculate the stalk remamining after fulfilling all orders

Select b.book_id,b.title,b.stock,Coalesce(sum(quantity),0) as order_quantity,b.stock- Coalesce(sum(quantity),0) as Remaining_quantity
From Books b
left join Orders o
ON b.book_id=o.book_id
Group by b.book_id;
