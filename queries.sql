
--3. Perform the following with help of the above database:

SELECT * FROM [Person].[ContactType];
SELECT * from [Person].[EmailAddress];
SELECT * from [Person].[PersonPhone];
SELECT * from [Person].[PhoneNumberType];

--a. Get all the details from the person table including email ID, phone
--number and phone number type.

SELECT EA.EmailAddress ,PP.PhoneNumber ,PNT.[Name]
FROM [Person].[EmailAddress] EA
left join [Person].[PersonPhone] PP ON EA.BusinessEntityID = PP.BusinessEntityID
left join [Person].[PhoneNumberType] PNT ON PP.PhoneNumberTypeID = PNT.PhoneNumberTypeID
GROUP BY EA.BusinessEntityID ,EA.EmailAddress,PP.PhoneNumber,PNT.[Name]
ORDER BY EA.BusinessEntityID,PNT.[Name];

--b. Get the details of the sales header order made in May 2011

SELECT  * FROM [Sales].[SalesOrderHeader];

SELECT * 
FROM [Sales].[SalesOrderHeader] SOH
WHERE SOH.OrderDate >= '2011-05-01'
AND SOH.OrderDate < '2011-06-01'
ORDER BY SOH.OrderDate;

--c. Get the details of the sales details order made in the month of May
--2011
SELECT * FROM [Sales].[SalesOrderDetail];
SELECT * FROM [Sales].[SalesOrderHeader];

SELECT *
FROM [Sales].[SalesOrderDetail] SOD
LEFT JOIN [Sales].[SalesOrderHeader] SOH ON SOD.SalesOrderID = SOH.SalesOrderID
WHERE SOH.OrderDate >= '2011-05-01'
AND SOH.OrderDate < '2011-06-01'
ORDER BY SOH.OrderDate;

--d. Get the total sales made in May 2011

SELECT SUM(SOH.TotalDue) AS Total_Sales
FROM [Sales].[SalesOrderHeader] SOH
WHERE SOH.OrderDate >= '2011-05-01'
AND SOH.OrderDate < '2011-06-01' ;

--e. Get the total sales made in the year 2011 by month order by
--increasing sales

SELECT MONTH(OrderDate) AS Numner_of_Month ,
SUM(TotalDue) AS Total_Sales
FROM [Sales].[SalesOrderHeader] SOH
WHERE YEAR(OrderDate) = '2011'
GROUP BY MONTH(OrderDate) 
ORDER BY Total_Sales ASC;

--f. Get the total sales made to the customer with FirstName='Gustavo'
--and LastName ='Achong'.

SELECT * FROM [Sales].[SalesOrderHeader];

SELECT * FROM[Person].[Person];

SELECT PP.FirstName,
PP.LastName,
SUM(SOH.TotalDue) AS Total_Sales
FROM 
[Person].[Person] PP 
 JOIN [Sales].[Customer] SC
 ON PP.BusinessEntityID =SC.PersonID
 JOIN  [Sales].[SalesOrderHeader] SOH 
 ON SOH.CustomerID =SC.CustomerID
 WHERE PP.FirstName ='Gustavo' and pp.LastName ='Achong'
 GROUP BY PP.FirstName ,PP.LastName;
 ;