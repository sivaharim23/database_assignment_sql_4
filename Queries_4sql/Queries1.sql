-- Assignment 4 3200

--Q1
SELECT DISTINCT c.LastName, c.Email
FROM customers c
JOIN invoices i ON c.CustomerId = i.CustomerId;