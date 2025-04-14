/* questo è il file js dei parcheggi
Voglio provare a creare la mappa con leaflet*/

var map = L.map('map').setView([45.5411, 10.2118], 13); /*coordinate di brescia*/

L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>'
}).addTo(map);

/*ora dovrei aver creato la mappa almeno
dovrei ora creare l'elenco dei parcheggi da inserire sulla mappa come punti(?)
poi devo gestire come la mappa risponde agli eventi aggiungendo 'listener'*/

function popola_lista(my_parcheggi){
    parcheggi_list = []

    for (let i in my_parcheggi.records){
        r = my_parcheggi.records[i]
        console.log(r.nome_parcheggio)
        parcheggi_list.push(r.nome_parcheggio)
    }
    document.querySelector("#parcheggi").textContent = parcheggi_list
}

async function ottieni_parcheggi(params) {
    const url = 'http://mywebapp.ingeg.it/api.php/records/parcheggi';
    const options = {method: 'GET'};

    try {
        const response = await fetch(url, options);
        const data = await response.json();
        console.log(data);
        popola_lista(data)
    } catch (error) {
        console.error(error);
    }
}

ottieni_parcheggi()
