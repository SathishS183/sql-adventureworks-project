# SQL AdventureWorks Project

## Project Overview

This project is based on querying the AdventureWorks2012 relational database using SQL Server. The project focuses on retrieving customer and sales information by using SQL queries, joins, aggregate functions, grouping, and filtering techniques.

The objective of this project is to understand how relational databases work and how SQL can be used to analyze real-world business data.

---

## Objectives

- Learn SQL querying techniques
- Practice relational database concepts
- Perform customer and sales analysis
- Work with real-world business datasets
- Improve SQL problem-solving skills

---

## Database Used

- AdventureWorks2012
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

---

## Skills Used

- SELECT Statements
- WHERE Clause
- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY
- Aggregate Functions
- SUM()
- Date Filtering
- Relational Database Querying

---

## Tasks Performed

### 1. Customer Details Query
Retrieved customer details including:
- First Name
- Last Name
- Email Address
- Phone Number
- Phone Number Type

### 2. Sales Header Orders in May 2011
Retrieved all sales header orders placed during May 2011.

### 3. Sales Order Details in May 2011
Retrieved detailed sales order information for orders placed in May 2011.

### 4. Total Sales in May 2011
Calculated total sales revenue generated in May 2011.

### 5. Monthly Sales Report for 2011
Generated month-wise sales totals for the year 2011 ordered by increasing sales.

### 6. Customer Sales Analysis
Calculated the total sales made to customer:
- FirstName = Gustavo
- LastName = Achong

---

## Sample Query

```sql
SELECT 
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2011-05-01'
AND OrderDate < '2011-06-01';
```

---

## Project Structure

SQL-AdventureWorks-Project/
│
├── README.md
├── queries.sql
└── screenshots/

---

## Screenshots

The screenshots folder contains:
- SQL query screenshots
- Query execution outputs
- Sales analysis results

---

## Learning Outcomes

Through this project, I learned:

- SQL query writing
- Table joins and relationships
- Aggregate functions and grouping
- Sales and customer analysis
- Filtering data using dates
- Working with relational databases

---

## Future Improvements

- Add advanced SQL queries
- Create Power BI dashboards
- Add stored procedures
- Perform customer segmentation analysis
- Build data visualization reports

---

## Screenshots

### Database Restored
![Database Restored](Screenshots\Restored_Successfully.png)

### Customer Details Query
![Customer Details Query](Screenshots\Customer_details.png)

### Sales Orders in May 2011
![Sales Orders](Screenshots\Sales_order_details_may_2011.png)

### Monthly Sales Report
![Monthly Sales Report](Screenshots\Monthly_Sales_Report.png)

### Customer Sales Analysis 
![Customer Sales Analysis](Screenshots\Total_sales_details_particular_person.png)

## Author

Sathish S