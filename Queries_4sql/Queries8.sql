--Q8
Select p.playListID, p.name as PlaylistName,
Round(Sum(t.Milliseconds) / 3600000.0,2) as LengthsInHours
from playlists p 
Join playlist_track pt on p.PlaylistId = pt.PlaylistId
Join tracks t on pt.TrackID = t.TrackId
Group by p.PlaylistId, p.Name
Having Round(Sum(t.milliseconds) / 3600000.0, 2) > 2;