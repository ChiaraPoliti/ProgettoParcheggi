// main.js
let map;
let mapInitialized = false;
let currentParkingData = [];

//Funzione di inizializzazione della mappa
function initializeMap() {
    if (!mapInitialized) {
        map = L.map('map').setView([45.5411, 10.2118], 13); /*coordinate di brescia*/
        L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 19,
        attribution: '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>'
    }).addTo(map);

    mapInitialized = true;
    }else {
        return; 
    }
}

// Funzione per determinare la classe di colore in base alla disponibilità
        function getAvailabilityClass(current, total) {
            var percentage = (current / total) * 100;
            if (percentage > 50) {
                return 'available'; // Verde
            } else if (percentage > 15 || percentage <= 50) {
                return 'almost-full'; // Arancio
            } else {
                return 'full'; // Rosso
            }
        }

// Funzione per ottenere i parcheggi dal server
async function ottieni_parcheggi() {
    const url = 'http://mywebapp.ingeg.it/api.php/records/parcheggi';
    const options = {method: 'GET'};

    try {
        const response = await fetch(url, options);
        const data = await response.json();
        console.log("Dati parcheggi ricevuti", data);
        popola_lista_e_mappa(data);

        currentParkingData.forEach(parking => {
            ottieni_soste(parking.nome_parcheggio);
        });
    } catch (error) {
        console.error("Errore nel recupero dei parcheggi:", error);
    }
}

//Funzione per recuperare le soste nei parcheggi
async function ottieni_soste(nome_parcheggio) {
    const url = 'http://mywebapp.ingeg.it/api.php/records/soste';
    const options = {method: 'GET'};

    try {
        const response = await fetch(url, options);
        const data = await response.json();
        console.log("Dati soste ricevuti", data);
        historicalParkingStops[parkingId] = data.id;

    } catch (error) {
        console.error("Errore nel recupero dei parcheggi:", error);
    }
}


//Funzione per popolare la lista parcheggi
function popola_lista_e_mappa(my_parcheggi){
    const parkingListDiv = document.getElementById('parcheggi');
    const selectedParkingSelect = document.getElementById('selected-parking');
    
    //Pulire mappa e lista parcheggi
    parkingListDiv.innerHTML = '';
    selectedParkingSelect.innerHTML = '<option value="">-- Seleziona un parcheggio --</option>';
    currentParkingData = []; // Resetta i dati correnti

    if (my_parcheggi && my_parcheggi.records) {
        my_parcheggi.records.forEach(r => {
            const parking = {
                nome_parcheggio: r.nome_parcheggio,
                capacita: r.capacita,
                coords: [parseFloat(r.latitudine), parseFloat(r.longitudine)],
                //latitudine: r.latitudine,
                //longitudine: r.longitudine,
                orario_apertura: r.orario_apertura || 'Non specificato',
                orario_chiusura: r.orario_chiusura || 'Non specificato',
                orario_inizio_pagamento: r.orario_inizio_pagamento || 'Non specificato',
                orario_fine_pagamento: r.orario_fine_pagamento || 'Non specificato',
                posti_elettrici: r.posti_elettrici || 0,    
                costo_orario_massimo: r.costo_orario_massimo || 0,
                pagamento_minimo: r.pagamento_minimo || 0,
                pagamento_massimo: r.pagamento_massimo || 0
            }
        // Aggiungi ai dati correnti
        currentParkingData.push(parking);

        // Aggiungi marcatore alla mappa
            if (mapInitialized && parking.coords[0] && parking.coords[1]) {
                const marker = L.marker(parking.coords).addTo(map).bindPopup(`<b>${parking.nome_parcheggio}</b><br>${parking.coords}`);
            }

            // Crea elemento per l'elenco dei parcheggi
            const parkingItem = document.createElement('div');
            parkingItem.className = 'parking-item p-4 rounded-lg shadow-md';
            parkingItem.innerHTML = `
                <h3 class="text-xl font-semibold text-gray-900 mb-2">${parking.nome_parcheggio}</h3>
                <p class="text-gray-700 text-sm mb-1">${parking.coords}</p>
                <p class="text-gray-600 text-sm">Tariffa oraria: €${parking.costo_orario_massimo.toFixed(2)}</p>
                <button onclick="zoomToParking('${parking.nome_parcheggio}')" class="mt-3 button-primary text-sm px-4 py-2">Vedi sulla mappa</button>
            `   ;          
            parkingListDiv.appendChild(parkingItem);

            // Aggiungi opzione al selettore di parcheggi per la pianificazione sosta
            const option = document.createElement('option');
            option.textContent = parking.nome_parcheggio;
            selectedParkingSelect.appendChild(option);
            });
        } else {
            parkingListDiv.innerHTML = '<p class="text-gray-600">Nessun parcheggio trovato o errore nel caricamento dei dati.</p>';
        }
    }

    /*for (let i in my_parcheggi.records){
        r = my_parcheggi.records[i];
        console.log(r.nome_parcheggio);
        parcheggi_list.push(r.nome_parcheggio);
    }
    document.querySelector("#parcheggi").textContent = parcheggi_list



ottieni_parcheggi()*/

// Funzione per zoomare su un parcheggio specifico
function zoomToParking(parkingName) {
    const parking = currentParkingData.find(p => p.nome_parcheggio === parkingName);
    if (parking && mapInitialized){
        map.setView(parking.coords, 15); // Zooma sul parcheggio
        map.eachLayer(function (layer) {
            if (layer instanceof L.Marker && layer.getLatLng().latitudine === parking.coords[0] && layer.getLatLng().longitude === parking.coords[1]) {
                    layer.openPopup(); // Mostra il popup del marcatore
            } else {
                    layer.closePopup(); // Chiude gli altri popup
            }
        })
    }
}

//Funzione per aggiungere soste ????
/*async function salva_sosta(sostaData) {
    const bookingMessageDiv = document.getElementById('booking-message');
    bookingMessageDiv.innerHTML = '<p class="text-blue-500">Prenotazione in corso...</p>';

    const url = 'http://mywebapp.ingeg.it/api.php/records/soste';
    const options = {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
        },
        body: JSON.stringify(sostaData) // Invia i dati come JSON
    };

    try {
        const response = await fetch(url, options);
        if (!response.ok) {
            const errorText = await response.text(); // Prova a leggere il testo dell'errore
            throw new Error(`Errore HTTP! status: ${response.status}, Dettagli: ${errorText}`);
        }
        const result = await response.json();
        console.log("Risposta API salvataggio sosta:", result);
        bookingMessageDiv.innerHTML = '<p class="text-green-600">Sosta prenotata con successo!</p>';
        // Aggiornamento Grafica interfaccia utente???
    } catch (error) {
        console.error("Errore nel salvataggio della sosta:", error);
        bookingMessageDiv.innerHTML = `<p class="text-red-500">Errore durante la prenotazione: ${error.message}</p>`;
    }
}*/

//Calcolo costo e navigazione
const calculateCostButton = document.getElementById('calculate-cost');
const bookParkingButton = document.getElementById('book-parking');
const costResultDiv = document.getElementById('cost-result');
const navigationLinkContainer = document.getElementById('navigation-link-container');
const bookingMessageDiv = document.getElementById('booking-message');

calculateCostButton.addEventListener('click', function() {
    const selectedParking = document.getElementById('selected-parking').value;
    const startTime = document.getElementById('start-time').value;
    const endTime = document.getElementById('end-time').value;

    bookParkingButton.classList.add('hidden'); // Nascondi il pulsante di prenotazione
    navigationLinkContainer.innerHTML = ''; // Pulisci il link di navigazione

    if (!selectedParking || !startTime || !endTime) {
        costResultDiv.textContent = 'Per favore, seleziona un parcheggio e inserisci gli orari di inizio e fine.';
        return;
    }

    const parking = currentParkingData.find(p => p.nome_parcheggio === selectedParking);
    if (!parking) {
        costResultDiv.textContent = 'Parcheggio non trovato.';
        return;
    }

    // Calcolo del costo
    const start = new Date(startTime);
    const end = new Date(endTime);
    if (end <= start) {
        costResultDiv.textContent = 'L\'orario di fine deve essere successivo all\'orario di inizio.';
        return;
    }

    const durationInHours = (end.getTime() - start.getTime()) / (1000 * 60 * 60);
    const totalCost = Math.max(parking.pagamento_minimo, Math.min(parking.pagamento_massimo, durationInHours * parking.costo_orario_massimo));

    costResultDiv.textContent = `Il costo totale per la sosta è di €${totalCost.toFixed(2)}.`;

    // Mostra il pulsante di prenotazione
    bookParkingButton.classList.remove('hidden');

    // Mostra il link per la navigazione
    navigationLinkContainer.innerHTML = `<a href="https://www.google.com/maps/dir/?api=1&destination=${parking.coords[0]},${parking.coords[1]}" target="_blank" class="text-blue-500 underline">Naviga verso il parcheggio</a>`;

    /*// Esempio di come potresti usare i dati storici per una previsione (concettuale)
        const historicalDataForSelectedParking = historicalParkingRecords[selectedParkingId];
        if (historicalDataForSelectedParking && historicalDataForSelectedParking.length > 0) {
            costResultDiv.innerHTML += `<p class="text-sm text-gray-500 mt-2">
                (Dati storici disponibili per analisi predittiva.)
                </p>`;
}*/

});

//Listener per il pulsante di prenotazione
bookParkingButton.addEventListener('click', () => {
    const selectedParkingId = document.getElementById('selected-parking').value;
    const startTimeStr = document.getElementById('start-time').value;
    const endTimeStr = document.getElementById('end-time').value;
    const estimatedCostText = costResultDiv.querySelector('span')?.textContent; // Ottieni il costo stimato dal div

    if (!selectedParkingId || !startTimeStr || !endTimeStr || !estimatedCostText) {
        bookingMessageDiv.innerHTML = '<p class="text-red-500">Per favore, calcola prima il costo della sosta.</p>';
        return;
    }

    const estimatedCost = parseFloat(estimatedCostText.replace('€', ''));

    // Prepara i dati da inviare
    const sostaData = {
        id_parcheggio: selectedParkingId,
        ora_inizio: new Date(startTimeStr).toISOString().slice(0, 19).replace('T', ' '), // Formato YYYY-MM-DD HH:MM:SS
        ora_fine: new Date(endTimeStr).toISOString().slice(0, 19).replace('T', ' '),
        costo_stimato: estimatedCost.toFixed(2)
    };

    salva_sosta(sostaData); // Chiama la funzione per salvare la sosta
});


// Listener per il pulsante di avvio dell'app
    document.getElementById('start-app-button').addEventListener('click', () => {
        document.getElementById('intro-page').style.display = 'none'; // Nascondi la pagina introduttiva
        document.getElementById('main-app-page').style.display = 'block'; // Mostra la pagina principale
        initializeMap(); // Inizializza la mappa
        ottieni_parcheggi(); // Ottieni e popola i dati dei parcheggi (inclusi i dati storici in background)
        // Invalida la dimensione della mappa per assicurare che si renderizzi correttamente dopo essere stata nascosta
        if (map) {
            map.invalidateSize();
        }
    });

    // Nascondi inizialmente la pagina principale e mostra la pagina introduttiva al caricamento del DOM
    document.addEventListener('DOMContentLoaded', () => {
        document.getElementById('main-app-page').style.display = 'none';
        document.getElementById('intro-page').style.display = 'flex'; // Usa flex per centrare il contenuto
    });



