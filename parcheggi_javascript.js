/* questo è il file js dei parcheggi
/* Voglio provare a creare la mappa con leaflet

var map = L.map('map').setView([45.5411, 10.2118], 13); /*coordinate di brescia*/

L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>'
}).addTo(map);

/*ora dovrei aver cr4eato la mappa almeno
dovrei ora creare l'elenco dei parcheggi da inserire sulla mappa come punti(?)
poi devo gestire come l mappa risonde agli eventi aggiungendo 'listener'*/