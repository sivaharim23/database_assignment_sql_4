--Q2
SELECT al.title as AlbumName, ar.name As ArtistName
From Albums al
JOIN artists ar ON al.ArtistId = ar.ArtistID;