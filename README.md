# Task 5 – SQL Joins

## Objective
Practice using different types of SQL joins (INNER, LEFT, RIGHT, FULL) and a three-table join to combine related data from multiple tables.

## Tables
1. **customers**
   - `customerID` (PK)
   - `name`
   - `email` (unique)

2. **orders**
   - `orderID` (PK)
   - `customerID` (FK → customers.customerID)
   - `product`
   - `quantity`

3. **payments**
   - `paymentID` (PK)
   - `orderID` (FK → orders.orderID)
   - `amount`
   - `status`

## Sample Queries
- **INNER JOIN** → Customers with their orders  
- **LEFT JOIN** → All customers, even without orders  
- **RIGHT JOIN** → All orders, even without matching customers (emulated in SQLite)  
- **FULL OUTER JOIN** → Combine LEFT and RIGHT results (via UNION in SQLite)  
- **Three-table join** → Customers + Orders + Payment status


