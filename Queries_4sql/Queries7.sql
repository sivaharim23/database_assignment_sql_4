--Q7
Select Count(*) as TotalArtists
From (Select ar.ArtistID from artists ar 
Join tracks t on al.AlbumId = t.AlbumID
Join media_types mt on t.MediaTypeId = mt.mediatypeID
where lower(mt.name) LIKE '%mpeg%'
Group by ar.ArtistId
Having count (t.TrackId) >= 10