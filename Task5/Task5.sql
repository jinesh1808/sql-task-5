create table customers (
  customerID int primary key,
  name varchar(30) ,
  email varchar(30) unique);
  
  create table orders (
    orderID int primary key,
    customerID int ,
    product varchar(30),
    quantity int,
    foreign key (customerID) references customers(customerID)
  );
    
    create table payments (
      paymentID int primary key,
      orderID int ,
      amount int,
      status varchar(30),
      foreign key (orderID) references orders(orderID)
    );
      
      
insert into customers value
(1, 'jinesh', 'jinesh@example.com'),
(2, 'akansh', 'akansh@example.com'),
(3, 'vishwesh', 'vishwesh@example.com');

insert into orders value
(101, 1, 'Laptop', 1),
(102, 1, 'Mouse', 2),
(103, 2, 'Keyboard', 1);

insert into payments value 
(1001, 101, 60000, 'Paid'),
(1002, 102, 1000, 'Pending'),
(1003, 103, 500, 'Paid');
create table customers (
  customerID int primary key,
  name varchar(30) ,
  email varchar(30) unique);
  
  create table orders (
    orderID int primary key,
    customerID int ,
    product varchar(30),
    quantity int,
    foreign key (customerID) references customers(customerID)
  );
    
    create table payments (
      paymentID int primary key,
      orderID int ,
      amount int,
      status varchar(30),
      foreign key (orderID) references orders(orderID)
    );
      
      
insert into customers value
(1, 'jinesh', 'jinesh@example.com'),
(2, 'akansh', 'akansh@example.com'),
(3, 'vishwesh', 'vishwesh@example.com');

insert into orders value
(101, 1, 'Laptop', 1),
(102, 1, 'Mouse', 2),
(103, 2, 'Keyboard', 1);

insert into payments value 
(1001, 101, 60000, 'Paid'),
(1002, 102, 1000, 'Pending'),
(1003, 103, 500, 'Paid');
  
  select customers.name, orders.product
from customers
inner join orders on customers.customerID = orders.customerID;

select customers.name, orders.product
from customers
left join orders on customers.customerID = orders.customerID;

select customers.name, orders.product
from orders
left join customers on customers.customerID = orders.customerID;


select customers.name, orders.product
from customers
left join orders on customers.customerID = orders.customerID
UNION
select customers.name, orders.product
from customers
right join orders on customers.customerID = orders.customerID;