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

-- This query looks at each artist's albums and figures out how many tracks each album has 
-- and how long it runs in minutes, but will only show albums that are longer than 30 minutes. 
-- The RANK() window function ranks each artist's albums from most tracks to
-- least, and it does this separately for each artist, so every artist gets their own ranking 
-- starting from 1. This is more useful than a regular GROUP BY because it lets us compare albums 
-- within each artist rather than across the whole dataset. So in the results, if an album has a 
-- rank of 1, that's that artist's biggest album in terms of track count. 