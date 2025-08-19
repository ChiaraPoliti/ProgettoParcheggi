// main.js
//Politi Chiara
//5301075
// Questo file contiene la logica principale dell'applicazione per la gestione dei parcheggi

//inizializzare le costanti e le variabili globali
const introPage = document.getElementById('intro-page');
const mainAppPage = document.getElementById('main-app-page');
const startAppButton = document.getElementById('start-app-button');
const mapContainer = document.getElementById('map');
const parkingListContainer = document.getElementById('parcheggi');
const searchInput = document.getElementById('search-input');
const searchForm = document.getElementById('search-form');
const selectedParkingDropdown = document.getElementById('selected-parking');
const startTimeInput = document.getElementById('start-time');
const endTimeInput = document.getElementById('end-time');
const calculateCostButton = document.getElementById('calculate-cost');
const bookParkingButton = document.getElementById('book-parking-button');
const costResultDiv = document.getElementById('cost-result');
const navigationLinkContainer = document.getElementById('navigation-link-container');
const bookingMessageDiv = document.getElementById('booking-message');

let map;
let markers = [];
let currentParkingData = []; // Per memorizzare i dati correnti dei parcheggi
//let historicalParkingRecords = {}; // Per memorizzare i dati storici delle soste

//FUNZIONI UTILITIES
/**
 * Determina la classe di colore in base alla disponibilità
 * @param {number} current - numero di posti attualmente disponibili 
 * @param {number} total - numero totale di posti nel parcheggio
 * @returns {string} - classe CSS per il colore della disponibilità
 */

function getAvailabilityClass(current, total) {
    const percentage = (current / total) * 100;
    if (percentage > 50) {
        return 'available'; // Verde
    } else if (percentage > 15 && percentage <= 50) {
        return 'almost-full'; // Arancio
    } else {
        return 'full'; // Rosso
    }
};

/**
* Mostra un messaggio personalizzato all'utente
* @param {string} message - Il messaggio da visualizzare
* @param {string} type - Il tipo di messaggio ('success', 'error', 'info', 'warning')
*/

function showMessageBox(message, type) {
    if (!bookingMessageDiv) {
        console.error("bookingMessageDiv non trovato nel DOM.");
        console.log(`messaggio da mostrare: ${message}, tipo: ${type}`);
        return;
    }
    const messageBox = document.createElement('div'); //Crea un nuovo elemento div per il messaggio
    messageBox.classList.add('alert', `alert-${type}`, 'mt-3', 'text-center'); // Aggiunge lo stile del messaggio (bootstrap)
    messageBox.setAttribute('role', 'alert'); 
    messageBox.textContent = message;

    bookingMessageDiv.innerHTML = ''; // Pulisce il messaggio precedente
    bookingMessageDiv.appendChild(messageBox); // Aggiunge il nuovo messaggio al contenitore

    setTimeout(() => {
        messageBox.remove();
    }, 5000); // Rimuove il messaggio dopo 5 secondi
};


//FUNZIONI PRINCIPALI
/**
 * Inizializza la mappa Leaflet
 */
function initializeMap() {
    if(map){
        map.remove(); // Rimuove la mappa esistente se già inizializzata
    }
    map = L.map('map').setView([45.5411, 10.2118], 13); // Coordinate di Brescia
    L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 19,
        attribution: '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>'
    }).addTo(map);

    map.invalidateSize(); // Assicura che la mappa si adatti al contenitore
};

/**
* Zooma su un parcheggio specifico sulla mappa
* @param {string} parkingName - Il nome del parcheggio su cui zoomare
*/
function zoomToParking(parkingName) {
    const parking = currentParkingData.find(p => p.nome_parcheggio === parkingName);
    if (parking && map && !isNaN(parking.coords[0]) && !isNaN(parking.coords[1])) {
        map.setView(parking.coords, 15); // Zooma sul parcheggio
        markers.forEach(layer => {
            if (layer instanceof L.Marker && layer.getLatLng().lat === parking.coords[0] && layer.getLatLng().lng === parking.coords[1]) {
                layer.openPopup(); // Mostra il popup del marcatore
            } else {
                layer.closePopup(); // Chiude gli altri popup
            }
        });
        mapContainer.scrollIntoView({ behavior: 'smooth' }); // Scorre alla mappa
    } else {
        console.warn("Parcheggio non trovato o mappa non inizializzata:", parkingName);
    }
}


//mostrare i dati del parcheggio
/**
* Popola la lista dei parcheggi e la mappa
* @param {Array} parkingToDisplay - Array di oggetti parcheggio
*/
function popola_lista_e_mappa(parkingToDisplay) {
    markers.forEach(marker => marker.remove()); // Rimuove i marcatori esistenti
    markers = []; // Resetta i marcatori

    parkingListContainer.innerHTML = ''; // Pulisce la lista dei parcheggi
    selectedParkingDropdown.innerHTML = '<option value="">-- Seleziona un parcheggio --</option>'; // Resetta il dropdown

    if (!parkingToDisplay || parkingToDisplay.length === 0) {
        parkingListContainer.innerHTML = '<p class="text-secondary text-center">Nessun parcheggio trovato o errore nel caricamento dei dati.</p>';
        return;
    }

    parkingToDisplay.forEach(parking => {
        // Aggiunge marcatore alla mappa
        if (map && !isNaN(parking.coords[0]) && !isNaN(parking.coords[1])) {
            const marker = L.marker(parking.coords).addTo(map)
                .bindPopup(`<b>${parking.nome_parcheggio}</b><br>Posti disponibili: <span class="${getAvailabilityClass(parking.disponibilita, parking.capacita)} fw-bold">${parking.disponibilita}</span>/${parking.capacita}`);
            markers.push(marker); // Aggiungi il marcatore all'array
        } else {
            console.warn("Coordinate non valide per il parcheggio, marcatore non aggiunto", parking.nome_parcheggio, parking.coords);
        }

        // Crea elemento per l'elenco dei parcheggi
        const parkingItemCol = document.createElement('div');
        parkingItemCol.className = 'col';
        parkingItemCol.innerHTML = `
            <div class="parking-item p-4 h-100 d-flex flex-column justify-content-between border rounded-3 shadow-sm">
            <div>
                <h5 class="fw-bold text-dark mb-2">${parking.nome_parcheggio}</h5>
                <p class="text-secondary mb-1">Capacità: ${parking.capacita}</p>
                <p class="text-secondary mb-1">Disponibilità: <span class="${getAvailabilityClass(parking.disponibilita, parking.capacita)} fw-bold">${parking.disponibilita}</span></p>
                <p class="text-secondary mb-1">Costo orario massimo: €${(typeof parking.costo_orario_massimo === 'number' ? parking.costo_orario_massimo : 0).toFixed(2)}</p>
                <p class="text-secondary mb-3">Orari: ${parking.orario_apertura} - ${parking.orario_chiusura}</p>
            </div>
            <button class="btn btn-primary btn-sm mt-3 view-on-map-btn" data-parking-name="${parking.nome_parcheggio}">
                Vedi sulla mappa
            </button>
        </div>
    `   ;
        parkingListContainer.appendChild(parkingItemCol);

        // Aggiunge opzioni al selettore di parcheggi per la pianificazione della sosta
        const option = document.createElement('option');
        option.value = parking.nome_parcheggio;
        option.textContent = `${parking.nome_parcheggio} (Disponibili: ${parking.disponibilita})`;
        selectedParkingDropdown.appendChild(option);
    });

    // Aggiunge listener per i pulsanti "Vedi sulla mappa"
    document.querySelectorAll('.view-on-map-btn').forEach(button => {
        button.addEventListener('click', (event) => {
            const parkingName = event.target.dataset.parkingName;
            zoomToParking(parkingName);
        });
    });

    console.log("Lista e mappa parcheggi popolati con successo.");
}

// /**
//  * Ottieni le soste per un parcheggio specifico
//  */
// async function ottieni_soste(nome_parcheggio) {
//     const url = `http://mywebapp.ingeg.it/api.php/records/soste?filter=nome_parcheggio,eq,${encodeURIComponent(nome_parcheggio)}`;
//     const options = {method: 'GET'};

//     try {
//         const response = await fetch(url, options);
//         if(!response.ok) {
//             throw new Error(`Errore HTTP! status: ${response.status}`);
//         }
//         const data = await response.json();
//         //console.log(`Dati soste ricevuti per ${nome_parcheggio}:`, data);
//         historicalParkingRecords[nome_parcheggio] = data.records || [];
    
//     } catch (error) {
//         console.error(`Errore nel recupero delle soste per ${nome_parcheggio}:`, error);
//         //showMessageBox(`Errore nel recupero delle soste: ${error.message}`, 'warning');
//     }
// }

//LOGICA PRINCIPALE
/**
 * Funzione per recuperare i dati da un URL
 * @param {*} url 
 * @returns dati JSON o null in caso di errore
 */
async function fetchData (url, options) { 
    try {
        const response = await fetch(url, options);
        if (!response.ok) {
            throw new Error(`Errore HTTP! Stato: ${response.status}`);
        }
        return await response.json();
    } catch (error) {
        console.error("Errore nel recupero da: ", url);
        showMessageBox(`Errore nel caricamento dei parcheggi: ${error.message}`, 'danger');
        return null;
    }
}

/**
 * Funzione per il parsing di valori numerici
 * Gestisce null, undefined e sostituisce le virgole con i punti per la compatibilità con parseFloat
 * @param {*} value 
 * @returns 0 o il valore numerico parsato
 */
function parseNumeric(value) {
    const strValue = String(value === null || value === undefined ? '' : value).replace(',', '.'); // Converte in stringa e sostituisce la virgola con il punto
    const parsed = parseFloat(strValue);
    return isNaN(parsed) ? 0 : parsed; // Return 0 if parsing results in NaN
};

/**
 * Funzione per il parsing di interi
 * @param {*} value 
 * @returns 0 o il valore intero parsato
 */
function parseIntOrZero(value) {
    const strValue = String(value === null || value === undefined  ? '' : value);
    const parsed = parseInt(strValue);
    return isNaN(parsed) ? 0 : parsed;
};

function calcolaDisponibilita(parking, dataSoste) {
    const now = new Date();
    const sosteAttive = dataSoste.filter(sosta => { // filter = for + if + nuovo array
        const startStringUTC = `${sosta.orario_inizio_sosta.replace(' ', 'T')}Z`; //formato UTC
        const endStringUTC = `${sosta.orario_fine_sosta.replace(' ', 'T')}Z`;
        return sosta.nome_parcheggio === parking.nome_parcheggio && new Date(startStringUTC) <= now && new Date(endStringUTC) > now;
    }). length; // Conta le soste attive per il parcheggio con un confronto delle date in UTC
    const disponibilita = Math.max(0, parking.capacita - sosteAttive); //disponibilità
    return disponibilita;
}


/**
 * Recupera i dati dei parcheggi, delle loro disponibilità e delle soste dal server
 * @returns newParkingObject - parcheggio con disponibilità e dettagli
 * @throws {Error} Se si verifica un errore durante il recupero dei dati
 */
async function ottieni_parcheggi() {
    const urlDisponibilita = 'http://mywebapp.ingeg.it/api.php/records/parcheggi_disponibilita';// URL per i vari dati necessari
    const urlParcheggi = 'http://mywebapp.ingeg.it/api.php/records/parcheggi';
    const urlSoste = 'http://mywebapp.ingeg.it/api.php/records/soste';

    const options = {method: 'GET'}; // Opzioni per la richiesta fetch
    const dataDisponibilita = await fetchData(urlDisponibilita, options);
    //console.log("Dati crudi disponibilità ricevuti", dataDisponibilita);
    const dataParcheggi = await fetchData(urlParcheggi, options);
    //console.log("Dati crudi parcheggi ricevuti", dataParcheggi);
    const dataSoste = await fetchData(urlSoste, options);
    //console.log("Dati crudi soste ricevuti", dataSoste);

    //crea mappa chiave valore per parcheggi per semplificare la ricerca
    //La chiave è il nome del parcheggio, il valore è l'oggetto parcheggio completo
    const parcheggiMap = new Map();
    if (dataParcheggi.records) {
        dataParcheggi.records.forEach(p => {
            parcheggiMap.set(p.nome_parcheggio, p);
        });
    }
    
    // Popola la lista dei parcheggi e la mappa
    currentParkingData = dataDisponibilita.records.map(r => {
        const parkingDetails = parcheggiMap.get(r.nome_parcheggio);
        
        //Valori default 
        const defaultDetails = {
            latitudine: '',
            longitudine: '',
            orario_apertura: 'Non specificato',
            orario_chiusura: 'Non specificato',
            orario_inizio_pagamento: 'Non specificato',
            orario_fine_pagamento: 'Non specificato',
            posti_elettrici: 0,
            costo_orario_massimo: 0,
            pagamento_minimo: 0,
            pagamento_massimo: 0,
            capacita: r.capacita
        };
        
        const newParkingObject = {}; // Crea un nuovo oggetto parcheggio sistemato
        newParkingObject.id = r.id;
        newParkingObject.nome_parcheggio = r.nome_parcheggio;
        newParkingObject.capacita = parseIntOrZero(parkingDetails?.capacita ?? r.capacita); //operatore spicy: se il primo è undefined o null, usa il secondo senza dare errore
        newParkingObject.disponibilita = calcolaDisponibilita(newParkingObject, dataSoste.records || []); // Calcola la disponibilità basata sulle soste attive

        newParkingObject.coords = [
            parseNumeric(parkingDetails?.latitudine ?? defaultDetails.latitudine),
            parseNumeric(parkingDetails?.longitudine ?? defaultDetails.longitudine)
        ];

        newParkingObject.orario_apertura = parkingDetails?.orario_apertura ?? defaultDetails.orario_apertura;
        newParkingObject.orario_chiusura = parkingDetails?.orario_chiusura ?? defaultDetails.orario_chiusura;
        newParkingObject.orario_inizio_pagamento = parkingDetails?.orario_inizio_pagamento ?? defaultDetails.orario_inizio_pagamento;
        newParkingObject.orario_fine_pagamento = parkingDetails?.orario_fine_pagamento ?? defaultDetails.orario_fine_pagamento;
        newParkingObject.posti_elettrici = parseIntOrZero(parkingDetails?.posti_elettrici ?? defaultDetails.posti_elettrici);
        newParkingObject.costo_orario_massimo = parseNumeric(parkingDetails?.costo_orario_massimo ?? defaultDetails.costo_orario_massimo);
        newParkingObject.pagamento_minimo = parseNumeric(parkingDetails?.pagamento_minimo ?? defaultDetails.pagamento_minimo);
        newParkingObject.pagamento_massimo = parseNumeric(parkingDetails?.pagamento_massimo ?? defaultDetails.pagamento_massimo);

        return newParkingObject;

    });

    currentParkingData.sort((a, b) => a.nome_parcheggio.localeCompare(b.nome_parcheggio)); // Ordina i parcheggi per nome
    popola_lista_e_mappa(currentParkingData);
    console.log("Dati dei parcheggi popolati con successo.");
}

// Funzione per generare e stampare il promemoria
//prima definisco na funzione per parsare le date UTC
function parseUTC(dateString) {
    // Smonta la stringa 'YYYY-MM-DD HH:MM:SS' e ricrea una data UTC
    const [datePart, timePart] = dateString.split(' ');
    const [year, month, day] = datePart.split('-').map(Number);
    const [hour, minute, second] = timePart.split(':').map(Number);

    const d = new Date();
    //uso i metodi setUTC
    d.setUTCFullYear(year, month - 1, day); // Mese in JavaScript è zero-based 
    d.setUTCHours(hour, minute, second, 0);
    return d;
};

/**
 * Genera un promemoria di stampa per la prenotazione del parcheggio da pagina HTML
 * @param {*} parking 
 * @param {*} start 
 * @param {*} end 
 * @param {*} totalCost 
 * 
 */
async function generateAndPrintReminder(parking, start, end, totalCost) {
    try {
        const response = await fetch('promemoria.html');
        if (!response.ok) {
            throw new Error('Impossibile caricare il file promemoria.html');
        }

        let templateHtml = await response.text();

        //date convertite in formato UTC
        const utcStartDate = parseUTC(start);
        const utcEndDate = parseUTC(end);

        //formatto le date con fuso orario di Roma
        const options = {
            year: 'numeric',
            month: '2-digit',
            day: '2-digit',
            hour: '2-digit',
            minute: '2-digit',
            timeZone: 'Europe/Rome'
        };
        // oggetto che formatta le date
        const formatter = new Intl.DateTimeFormat('it-IT', options);

        const startTimeFormatted = formatter.format(utcStartDate);
        const endTimeFormatted = formatter.format(utcEndDate);

        // 3. Sostituisco i segnaposto con i dati reali e stampa
        templateHtml = templateHtml.replace('{{PARKING_NAME}}', parking.nome_parcheggio);
        templateHtml = templateHtml.replace('{{START_TIME}}', startTimeFormatted);
        templateHtml = templateHtml.replace('{{END_TIME}}', endTimeFormatted);
        templateHtml = templateHtml.replace('{{TOTAL_COST}}', totalCost);

        const printWindow = window.open('', '_blank');
        printWindow.document.write(templateHtml);
        printWindow.document.close();
        printWindow.focus();
        printWindow.print();
        setTimeout(() => {
            printWindow.close();
        }, 500);

    } catch (error) {
        console.error("Errore nella generazione del promemoria di stampa:", error);
        showMessageBox(`Errore nella stampa: ${error.message}`, 'danger');
    }
};

/** 
* Salva la sosta nel database
    * @param {Object} sostaData - I dati della sosta da salvare
*/

async function salva_sosta(sostaData, orariLocali) {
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
        //console.log("si mandano i dati della sosta all'api:", sostaData);
        //console.log("corpo della richiesta json:", JSON.stringify(sostaData));
        
        // Effettua la richiesta all'API per salvare la sosta
        const result = await fetchData(url, options);
        if (result === null ) {
            return;
        }
        
        //console.log("Risposta API salvataggio sosta:", result);

        const reminderMessage = `Prenotazione effettuata con successo! Info: ${sostaData.nome_parcheggio}, orario di inizio: ${orariLocali.orario_inizio_locale}, orari di fine: ${orariLocali.orario_fine_locale}`;
        showMessageBox(reminderMessage, 'success');
        await ottieni_parcheggi(); // Ricarica i parcheggi per aggiornare la disponibilità
        await generateAndPrintReminder(sostaData, sostaData.orario_inizio_sosta, sostaData.orario_fine_sosta, sostaData.costo_stimato); //genera e stampa il promemoria

    } catch (error) {
        console.error("Errore nel salvataggio della sosta:", error);
        showMessageBox(`Errore durante la prenotazione: ${error.message}`, 'danger');   
    }
}

//Definisco la funzione che si attiva come entry-point dell'applicazione
/**
 * Nasconde la pagina introduttiva e mostra la pagina principale dell'applicazione
 */
async function showMainApp() {
    //console.log("Avvio dell'applicazione...");
    introPage.style.display = 'none'; // Nascondi la pagina introduttiva
    mainAppPage.style.display = 'block'; // Mostra la pagina principale

    initializeMap(); // Inizializza la mappa e la adatta al contenitore 
    //console.log("Mappa inizializzata");

    mainAppPage.scrollIntoView({ behavior: 'smooth', block: 'start'}); // Scorri alla pagina principale

    try {
        await ottieni_parcheggi(); // Ottieni e popola i dati dei parcheggi (inclusi i dati storici in background)
        //console.log("Dati dei parcheggi ottenuti e popolati con successo.");
    } catch (error) {
        console.error("Errore durante l'ottenimento dei parcheggi:", error);
        showMessageBox(`Errore durante l'ottenimento dei parcheggi: ${error.message}`, 'danger');
    }
};
 
// Aggiungo un listener per il pulsante di avvio dell'app
startAppButton.addEventListener('click', showMainApp);

//ricerca dei parcheggi
/**
* filtra i parcheggi in base al nome di input
* @param {Event} event - L'evento di submit del form
*/
function filterParking(event) {
    event.preventDefault(); // Previene il comportamento predefinito del form,  cioè rimane nella pagina corrente
    const searchTerm = searchInput.value.toLowerCase().trim(); // trasforma in minuscolo e rimuove spazi iniziali e finali dalla ricerca

    const filteredParkings = currentParkingData.filter(parking => 
        parking.nome_parcheggio.toLowerCase().includes(searchTerm) // Filtra i parcheggi in base al nome e crea un nuovo array
    );

    popola_lista_e_mappa(filteredParkings); // Popola la lista e la mappa con i parcheggi filtrati
}

// Aggiungi listener per il form di ricerca
searchForm.addEventListener('submit', filterParking);

//Gestione prenotazione
//Funzione per calcolare il costo della sosta e mostrare il link di navigazione
//che verrà richiamata nel listener del pulsante di calcolo costo
/**
 * calcola il costo della sosta e mostra il link di navigazione
 */
function anteprimaPrenotazione(selectedParkingName, startTime, endTime) {
    //Reset di precedenti avvisi o risultati
    costResultDiv.innerHTML = '';
    navigationLinkContainer.innerHTML = '';
    bookingMessageDiv.innerHTML = '';
    bookParkingButton.classList.add('d-none'); // Nascondi il pulsante di prenotazione

    if (!selectedParkingName || !startTime || !endTime) {
        showMessageBox('Per favore, seleziona un parcheggio e inserisci gli orari di inizio e fine.', 'warning');
        return;
    }

    const parking = currentParkingData.find(p => p.nome_parcheggio === selectedParkingName);
    if (!parking) {
        showMessageBox('Parcheggio non trovato.', 'danger');
        return;
    }

    const start = new Date(startTime);
    const end = new Date(endTime);

    if (end <= start) {
        showMessageBox('L\'orario di fine deve essere successivo all\'orario di inizio.', 'warning');
        return;
    }   

    const durationInHours = (end.getTime() - start.getTime()) / (1000 * 60 * 60);
    const costoOrarioMassimo = parking.costo_orario_massimo;
    const pagamentoMinimo = parking.pagamento_minimo;
    const pagamentoMassimo = parking.pagamento_massimo;        

    let totalCost = durationInHours * costoOrarioMassimo;

    totalCost = Math.max(pagamentoMinimo, totalCost);   

    totalCost = Math.min(pagamentoMassimo, totalCost);

    costResultDiv.innerHTML = `Il costo totale per la sosta è di <span class="text-blue-600 font-bold">€${totalCost.toFixed(2)}</span>.`;

    // Mostra il pulsante di prenotazione
    bookParkingButton.classList.remove('d-none');

    // Mostra il link per la navigazione
    navigationLinkContainer.innerHTML = `<a href="https://www.google.com/maps/search/?api=1&query=${parking.coords[0]},${parking.coords[1]}" target="_blank" class="btn btn-info btn-sm">Ottieni indicazioni stradali</a>`;
}


// Aggiungo listener per il pulsante di calcolo del costo
calculateCostButton.addEventListener('click', function (){
    const selectedParkingName = selectedParkingDropdown.value; // Ottieni il nome del parcheggio selezionato
    const startTime = startTimeInput.value;// Ottieni gli orari
    const endTime = endTimeInput.value;

    anteprimaPrenotazione(selectedParkingName, startTime, endTime); // Calcola il costo della sosta e mostra il link di navigazione
});

//Funzione per gestire ciò che succede con la prenotazione del parcheggio
/**
 * 
 * @returns Funzione che gestisce la prenotazione del parcheggio, ufficializzandola e mandandola al database
 */
function gestionePrenotazione(selectedParkingName, start, end, startTimeStr, endTimeStr, estimatedCost) {
    if (!selectedParkingName || !start || !end) {
        showMessageBox('Per favore, seleziona un parcheggio, inserisci gli orari di inizio e fine e calcola il costo prima di prenotare.', 'warning');
        return;
    }

    // Prepara i dati da inviare
    const sostaData = {
        nome_parcheggio: selectedParkingName,
        orario_inizio_sosta: start.toISOString().slice(0, 19).replace('T', ' '), // Formato YYYY-MM-DD HH:MM:SS
        orario_fine_sosta: end.toISOString().slice(0, 19).replace('T', ' '),
        costo_stimato: estimatedCost,
        elettrico: false //per ora così, se estendo l'app con la possibilità di prenotazione dei posti elettrici, modificherò il campo
    };

    salva_sosta(sostaData, {
        orario_inizio_locale: startTimeStr,
        orario_fine_locale: endTimeStr
    });
}

// Listener per il pulsante di prenotazione
bookParkingButton.addEventListener('click', () => {
    const selectedParkingName = selectedParkingDropdown.value;
    const startTimeStr = startTimeInput.value;
    const endTimeStr = endTimeInput.value;
    const start = new Date(startTimeStr);
    const end = new Date(endTimeStr);

    const estimatedCostText = costResultDiv.textContent.match(/€([\d.]+)/); // Ottieni il costo stimato dal div
    const estimatedCost = estimatedCostText ? parseFloat(estimatedCostText[1]) :0;
    gestionePrenotazione(selectedParkingName, start, end, startTimeStr, endTimeStr, estimatedCost); // Gestisce la prenotazione del parcheggio
});

mainAppPage.style.display = 'none';
introPage.style.display = 'flex';