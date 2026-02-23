--Q9
SELECT 
    ar.Name AS ArtistName,
    al.Title AS AlbumTitle,
    COUNT(t.TrackId) AS TracksInAlbum,
    SUM(t.Milliseconds) / 60000.0 AS AlbumLengthMinutes,
    RANK() OVER (PARTITION BY ar.ArtistId ORDER BY COUNT(t.TrackId) DESC) AS AlbumRankByTrackCount
FROM artists ar
JOIN albums al ON ar.ArtistId = al.ArtistId
JOIN tracks t ON al.AlbumId = t.AlbumId
GROUP BY ar.ArtistId, ar.Name, al.AlbumId, al.Title
HAVING AlbumLengthMinutes > 30;