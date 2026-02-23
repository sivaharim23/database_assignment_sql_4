--Q5
Select Distinct ar.name as ArtistName
From artists ar
Join albums al on ar.ArtistId = al.ArtistId
Where lower(al.title) like '%Symphony%';