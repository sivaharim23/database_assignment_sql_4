--Q4
Select c.state, COUNT(Distinct c.CustomerID) as TotalCustomers
From customers c 
Where c.state is Not NULL
Group by c.State
Having Count(Distinct c.customerID) > 10;