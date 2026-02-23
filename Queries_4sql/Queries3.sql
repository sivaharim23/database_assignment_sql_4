--Q3
SELECT c.state, COUNT(DISTINCT c.CustomerId) as TotalCustomers
From customers c
Where c.state is not NULL
group by c.State
order by c.state ASC;