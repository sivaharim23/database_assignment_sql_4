--Q6
Select DISTINCT ar.Name as ArtistName
From artists ar
Join albums al on ar.ArtistID = Al.ArtistID
Join tracks t on al.AlbumId = t.AlbumId
Join media_types mt on t.MediaTypeId = mt.MediaTypeId
Join playlist_track pt on t.TrackId = pt.TrackId
Join playlists p on pt.PlaylistId = p.PlaylistId 
where(p.name = 'Brazilian Music' or p.name = 'Grunge') and lower(mt.name) like '%mpeg%';