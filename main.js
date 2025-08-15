// main.js
//Politi Chiara 
//5301075
import {utcToZonedTime} from 'date-fns-tz'
//import {toDate} from 'date-fns'
import {format} from 'date-fns'
import {set} from 'date-fns'
import { parseISO } from 'date-fns';
//import {addDays} from 'date-fns'

document.addEventListener('DOMContentLoaded', () => {
    console.log("DOM completamente caricato e analizzato.");
    
    //inizializzo le costanti e le variabili globali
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
    let historicalParkingRecords = {}; // Per memorizzare i dati storici dei parcheggi
    let bookingDetails = null; //raccoglie i dati utili dopo il calcolo

    /**
     * Determina la classe di colore in base alla disponibilità
     * @param {number} current - numero di posti attualmente disponibili 
     * @param {number} total - numero totale di posti nel parcheggio
     * @returns {string} - classe CSS per il colore della disponibilità
     */
    const getAvailabilityClass = (current, total) => {
        const percentage = (current / total) * 100;
            if (percentage > 50) {
                return 'text-success'; // Verde
            } else if (percentage > 15 && percentage <= 50) {
                return 'text-warning'; // Arancio
            } else {
                return 'text-danger'; // Rosso
            }
        };


    /**
    * Mostra un messaggio personalizzato all'utente
    * @param {string} message - Il messaggio da visualizzare
    * @param {string} type - Il tipo di messaggio ('success', 'error', 'info', 'warning')
    */
    const showMessageBox = (message, type) =>{
        if (!bookingMessageDiv) {
            console.error("bookingMessageDiv non trovato nel DOM.");
            console.log(`messaggio da mostrare: ${message}, tipo: ${type}`);
            return;
        }
        const messageBox = document.createElement('div');
        messageBox.classList.add('alert', `alert-${type}`, 'mt-3', 'text-center');
        messageBox.setAttribute('role', 'alert');
        messageBox.textContent = message;

        bookingMessageDiv.innerHTML = ''; // Pulisce il messaggio precedente
        bookingMessageDiv.appendChild(messageBox);

        setTimeout(() => {
            messageBox.remove();
        }, 5000); // Rimuove il messaggio dopo 5 secondi
    };

    /**
     * Inizializza la mappa Leaflet
     */
    const initializeMap = () => {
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
            mapContainer.scrollIntoView({ behavior: 'smooth' }); // Scorri alla mappa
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
        markers.forEach(marker => marker.remove());
        markers = []; // Resetta i marcatori

        parkingListContainer.innerHTML = ''; // Pulisce la lista dei parcheggi
        selectedParkingDropdown.innerHTML = '<option value="">-- Seleziona un parcheggio --</option>'; // Resetta il dropdown

        if (!parkingToDisplay || parkingToDisplay.length === 0) {
            parkingListContainer.innerHTML = '<p class="text-secondary text-center">Nessun parcheggio trovato o errore nel caricamento dei dati.</p>';
            return;
        }

        parkingToDisplay.forEach(parking => {
            // Aggiungi marcatore alla mappa
            if (map && !isNaN(parking.coords[0]) && !isNaN(parking.coords[1])) {
                const marker = L.marker(parking.coords).addTo(map)
                    .bindPopup(`<b>${parking.nome_parcheggio}</b><br>Posti disponibili: <span class="${getAvailabilityClass(parking.disponibilita, parking.capacita)} fw-bold">${parking.disponibilita}</span>/${parking.capacita}`);
                markers.push(marker); // Aggiungi il marcatore all'array
            } else {
                console.warn("Coordinate non valide per il parcheggio, marcatore non aggiunto", parking.nome_parcheggio, parking.coords);
            }

            console.log(`Rendering parking: ${parking.nome_parcheggio}`);
            console.log(`costo_orario_massimo: ${parking.costo_orario_massimo}, Type: ${typeof parking.costo_orario_massimo}`);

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
        `;
        parkingListContainer.appendChild(parkingItemCol);

        // Aggiungi opzione al selettore di parcheggi per la pianificazione sosta
        const option = document.createElement('option');
        option.value = parking.nome_parcheggio;
        option.textContent = `${parking.nome_parcheggio} (Disponibili: ${parking.disponibilita})`;
        selectedParkingDropdown.appendChild(option);
        });

        // Aggiungi listener per i pulsanti "Vedi sulla mappa"
        document.querySelectorAll('.view-on-map-btn').forEach(button => {
            button.addEventListener('click', (event) => {
                const parkingName = event.target.dataset.parkingName;
                zoomToParking(parkingName);
            });
        });

        console.log("Lista e mappa parcheggi popolati con successo.");
    }

    /**
     * Ottieni le soste per un parcheggio specifico
     */
    async function ottieni_soste(nome_parcheggio) {
        const url = `http://mywebapp.ingeg.it/api.php/records/soste?filter=nome_parcheggio,eq,${encodeURIComponent(nome_parcheggio)}`;
        const options = {method: 'GET'};

        try {
            const response = await fetch(url, options);
            if(!response.ok) {
                throw new Error(`Errore HTTP! status: ${response.status}`);
            }
            const data = await response.json();
            //console.log(`Dati soste ricevuti per ${nome_parcheggio}:`, data);
            historicalParkingRecords[nome_parcheggio] = data.records || [];
        
        } catch (error) {
            console.error(`Errore nel recupero delle soste per ${nome_parcheggio}:`, error);
            //showMessageBox(`Errore nel recupero delle soste: ${error.message}`, 'warning');
        }
    }

    async function ottieni_parcheggi() {
        const urlDisponibilita = 'http://mywebapp.ingeg.it/api.php/records/parcheggi_disponibilita';
        const urlParcheggi = 'http://mywebapp.ingeg.it/api.php/records/parcheggi';
        const urlSoste = 'http://mywebapp.ingeg.it/api.php/records/soste';

        const options = {method: 'GET'};

        try {
            const responseDisponibilita = await fetch(urlDisponibilita, options);
            if(!responseDisponibilita.ok) {
                throw new Error(`Errore HTTP! status: ${responseDisponibilita.status}`);
            }
            const dataDisponibilita = await responseDisponibilita.json();
            console.log("Dati crudi disponibilità ricevuti", dataDisponibilita);

            const responseParcheggi = await fetch(urlParcheggi, options);
            if(!responseParcheggi.ok) {
                throw new Error(`Errore HTTP! status: ${responseParcheggi.status}`);
            }
            const dataParcheggi = await responseParcheggi.json();
            console.log("Dati crudi parcheggi ricevuti", dataParcheggi);

            const responseSoste = await fetch(urlSoste, options);
            if(!responseSoste.ok) {
                throw new Error(`Errore HTTP! status: ${responseSoste.status}`);
            }
            const dataSoste = await responseSoste.json();
            console.log("Dati crudi soste ricevuti", dataSoste);

            //crea mappa chiave valore per parcheggi
            const parcheggiMap = new Map();
            if (dataParcheggi.records) {
                dataParcheggi.records.forEach(p => {
                    parcheggiMap.set(p.nome_parcheggio, p);
                });
            }
            
            console.log("Mappa parcheggi creata con successo:", Array.from(parcheggiMap.entries()));
            const now = new Date();
            const nowUtc = new Date(now.getTime() + now.getTimezoneOffset()*60000);

            // Funzioni di parsing per i valori numerici
            const parseNumeric = (value) => {
                const strValue = String(value === null || value === undefined ? '' : value).replace(',', '.'); // Handle null/undefined, replace comma
                const parsed = parseFloat(strValue);
                return isNaN(parsed) ? 0 : parsed; // Return 0 if parsing results in NaN
            };
            const parseIntOrZero = (value) => {
                const strValue = String(value === null || value === undefined  ? '' : value);
                const parsed = parseInt(strValue);
                return isNaN(parsed) ? 0 : parsed;
            };


            // Popola la lista dei parcheggi e la mappa
            currentParkingData = dataDisponibilita.records.map(r => {
                const parkingDetails = parcheggiMap.get(r.nome_parcheggio);
                console.log(`Processing availability record for: '${r.nome_parcheggio}'`);
                console.log(`Looking up in parcheggiMap for: '${r.nome_parcheggio}'`);
                console.log(`Found parkingDetails for '${r.nome_parcheggio}':`, parkingDetails ? parkingDetails.nome_parcheggio : "Not found");
                //console.log('DEBUG: raw parkingdetails from parcheggiMap:', parkingDetails);
                console.log("DEBUG: Raw parkingDetails from parcheggiMap:", {
                    nome_parcheggio: parkingDetails?.nome_parcheggio,
                    pagamento_minimo_raw: parkingDetails?.pagamento_minimo,
                    pagamento_massimo_raw: parkingDetails?.pagamento_massimo,
                    type_pagamento_minimo_raw: typeof parkingDetails?.pagamento_minimo,
                    type_pagamento_massimo_raw: typeof parkingDetails?.pagamento_massimo
                });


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
                
                const newParkingObject = {};
                newParkingObject.id = r.id;
                newParkingObject.nome_parcheggio = r.nome_parcheggio;
                newParkingObject.capacita = parseIntOrZero(parkingDetails?.capacita ?? r.capacita); // Ensure capacity is parsed
                newParkingObject.disponibilita = Math.max(0, newParkingObject.capacita - (dataSoste.records || []).filter(sosta => {
                    const orarioInizioSostaUTC = new Date (sosta.orario_inizio_sosta + 'Z');
                    const orarioFineSostaUTC = new Date( sosta.orario_fine_sosta + 'Z');
                    return sosta.nome_parcheggio === r.nome_parcheggio && orarioInizioSostaUTC <= nowUtc && orarioFineSostaUTC > nowUtc;
                }).length); // Recalculate availability based on newParkingObject.capacita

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


                // DEBUG: Log parsed values before returning the object
                console.log(`--- DEBUG Parsing for ${r.nome_parcheggio} ---`);
                console.log(`  newParkingObject.pagamento_minimo: ${newParkingObject.pagamento_minimo}, Type: ${typeof newParkingObject.pagamento_minimo}`);
                console.log(`  newParkingObject.pagamento_massimo: ${newParkingObject.pagamento_massimo}, Type: ${typeof newParkingObject.pagamento_massimo}`);
                console.log(`  newParkingObject.costo_orario_massimo: ${newParkingObject.costo_orario_massimo}, Type: ${typeof newParkingObject.costo_orario_massimo}`);
                console.log(`----------------------------------`);

                console.log("DEBUG: Parking object being returned to currentParkingData (explicit assignment):", newParkingObject);
                return newParkingObject;
            });

            currentParkingData.sort((a, b) => a.nome_parcheggio.localeCompare(b.nome_parcheggio)); // Ordina i parcheggi per nome
            console.log("DEBUG: currentiParkingData dopo il parsing e il sorting:", currentParkingData);
            popola_lista_e_mappa(currentParkingData);
            console.log("Dati dei parcheggi popolati con successo.");

        } catch (error) {
            console.error("Errore nel recupero dei parcheggi:", error);
            showMessageBox(`Errore nel caricamento dei parcheggi: ${error.message}`, 'danger');
        }
    }

    // /** 
    // * Salva la sosta nel database
    //     * @param {Object} sostaData - I dati della sosta da salvare
    // */
    // async function salva_sosta(sostaData) {
    //     bookingMessageDiv.innerHTML = '<p class="text-blue-500">Prenotazione in corso...</p>';

    //     const url = 'http://mywebapp.ingeg.it/api.php/records/soste';
    //     const options = {
    //         method: 'POST',
    //         headers: {
    //             'Content-Type': 'application/json',
    //         },
    //         body: JSON.stringify(sostaData) // Invia i dati come JSON
    //     };

    //     try {
    //         console.log("si mandano i dati della sosta all'api:", sostaData);
    //         console.log("corpo della richiesta json:", JSON.stringify(sostaData));
           
    //         // Effettua la richiesta all'API per salvare la sosta
    //         const response = await fetch(url, options);
    //         console.log("risposta dello stato da api:", response.status);

    //         if (!response.ok) {
    //             const errorText = await response.text(); // Prova a leggere il testo dell'errore
    //             console.error("Errore nella risposta dell'API:", errorText);
    //             throw new Error(`Errore HTTP! status: ${response.status}, Dettagli: ${errorText}`);
    //         }

    //         const result = await response.json();
    //         console.log("Risposta API salvataggio sosta:", result);
    //         showMessageBox('Sosta prenotata con successo!', 'success');
    //         await ottieni_parcheggi(); // Ricarica i parcheggi per aggiornare la disponibilità

    //         await generateAndPrintReminder(sostaData);
            
    //     } catch (error) {
    //         console.error("Errore nel salvataggio della sosta:", error);
    //         showMessageBox(`Errore durante la prenotazione: ${error.message}`, 'danger');   
    //     }
    // }

    // Funzione per generare e stampare il promemoria
    const generateAndPrintReminder = async (parking, start, end, totalCost) => {
        try {
            const response = await fetch('promemoria.html');
            if (!response.ok) {
                throw new Error('Impossibile caricare il file promemoria.html');
            }
            let templateHtml = await response.text();

            //definisco un fuso orario
            const parkingTimeZone = 'Europe/Rome';

            //date in utc
            const zonedStartTime = utcToZonedTime(new Date(start), parkingTimeZone);
            const zonedEndTime = utcToZonedTime(new Date(end), parkingTimeZone);

            //formatto le date ottenute, con fuso
            const startTimeFormatted = format(zonedStartTime, 'HH:mm', {timeZone: parkingTimeZone});
            const endTimeFormatted = format(zonedEndTime, 'HH:mm', {timeZone: parkingTimeZone})

            // Sostituisce i segnaposto con i dati reali
            templateHtml = templateHtml.replace('{{PARKING_NAME}}', parking.nome_parcheggio);
            templateHtml = templateHtml.replace('{{START_TIME}}', startTimeFormatted);
            templateHtml = templateHtml.replace('{{END_TIME}}', endTimeFormatted);
            templateHtml = templateHtml.replace('{{TOTAL_COST}}', totalCost.toFixed(2));

            const printWindow = window.open('', '_blank');
            printWindow.document.write(templateHtml);
            printWindow.document.close();
            printWindow.focus();
            printWindow.print();
            setTimeout(() => {
                printWindow.close();
            }, 500); // Chiude la finestra dopo la stampa

        } catch (error) {
            console.error("Errore nella generazione del promemoria di stampa:", error);
            showMessageBox(`Errore nella stampa: ${error.message}`, 'danger');
        }
    };

    // Funzione per salvare la sosta (aggiornata per accettare bookingDetails)
    const salva_sosta = async (bookingDetails) => {
        try {
            const { parking, start, end, totalCost } = bookingDetails;
            
            // orari utc 
            const orario_inizio_utc = utcToZonedTime(start, 'UTC').toISOString();
            const orario_fine_utc = utcToZonedTime(end, 'UTC').toISOString();
            
            
            // sostaData contiene solo i dati necessari per l'API
            const sostaData = {
                nome_parcheggio: parking.nome_parcheggio,
                orario_inizio_sosta: orario_inizio_utc,
                orario_fine_sosta: orario_fine_utc,
                elettrico: false
            };

            const response = await fetch('http://mywebapp.ingeg.it/api.php/records/soste', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(sostaData)
            });

            if (!response.ok) {
                const apiResponse = await response.json();
                throw new Error(`Errore HTTP! status: ${response.status}, Dettagli: ${JSON.stringify(apiResponse)}`);
            }
            
            const apiResponse = await response.json();

            // Ricarica i dati dei parcheggi
            await ottieni_parcheggi();

            // Genera la schermata riassuntiva
            generateAndPrintReminder(parking, start, end, totalCost);
            
            // Creazione del messaggio di promemoria dettagliato
            const reminderMessage = `Prenotazione effettuata con successo! Parcheggio: ${parking.nome_parcheggio}, da: ${start.toLocaleTimeString()}, a: ${end.toLocaleTimeString()}`;
            showMessageBox(reminderMessage, 'success');
            
        } catch (error) {
            console.error("Errore nel salvataggio della sosta:", error);
            showMessageBox(`Errore nel salvataggio della sosta: ${error.message}`, 'danger');
        }
    };
    
    //Ora mi dedico alla gestione della logica della pagina
    /**
     * Nasconde la pagina introduttiva e mostra la pagina principale dell'applicazione
     */
    const showMainApp = async () => {
        console.log("Avvio dell'applicazione...");
        introPage.style.display = 'none'; // Nascondi la pagina introduttiva
        mainAppPage.style.display = 'block'; // Mostra la pagina principale
        console.log("pagina principale bloccata");

        initializeMap(); // Inizializza la mappa
        map.invalidateSize(); // Assicura che la mappa si adatti al 
        console.log("Mappa inizializzata e dimensioni invalidate");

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
    */
    const filterParking = (event) => {
        event.preventDefault(); // Previene il comportamento predefinito del form
        const searchTerm = searchInput.value.toLowerCase().trim();
    
        const filteredParkings = currentParkingData.filter(parking => 
            parking.nome_parcheggio.toLowerCase().includes(searchTerm) ||
            parking.orario_apertura.toLowerCase().includes(searchTerm) ||
            parking.orario_chiusura.toLowerCase().includes(searchTerm)    
        );

        popola_lista_e_mappa(filteredParkings);
    }

    // Aggiungi listener per il form di ricerca
    searchForm.addEventListener('submit', filterParking);

    //Gestione prenotazione
    /**
    * calcola il costo della sosta e mostra il link di navigazione
    */
    calculateCostButton.addEventListener('click', function() {
        const selectedParkingName = selectedParkingDropdown.value;
        const startTime = startTimeInput.value;
        const endTime = endTimeInput.value;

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

        // DEBUG: Log the parking object immediately after finding it
        console.log("DEBUG: Parking object found in calculateCostButton:", parking);

        const [startHour, startMinute] = startTime.split(':').map(Number);
        const [endHour, endMinute] = endTime.split(':').map(Number);
 
        const now = new Date();
        let start = set (now, {hours:startHour, minutes: startMinute, seconds: 0, milliseconds: 0});
        let end = set (now, {hours: endHour, minutes: endMinute, seconds: 0, milliseconds: 0});

        // Se l'orario di fine è precedente a quello di inizio, significa che
        // si riferisce al giorno successivo.
        if (end.getTime() < start.getTime()) {
            end.setDate(end.getDate() + 1);
        }

        if (end <= start) {
            showMessageBox('L\'orario di fine deve essere successivo all\'orario di inizio.', 'warning');
            return;
        }   

        const durationInHours = (end.getTime() - start.getTime()) / (1000 * 60 * 60);
        const costoOrarioMassimo = parseFloat(String(parking.costo_orario_massimo).replace(',', '.'));
        const pagamentoMinimo = parseFloat(String(parking.pagamento_minimo).replace(',', '.'));
        const pagamentoMassimo = parseFloat(String(parking.pagamento_massimo).replace(',', '.'));

        // console.log("--- Calculating Cost ---");
        // console.log("Selected Parking:", selectedParkingName);
        // console.log("Raw Start Time:", startTime);
        // console.log("Raw End Time:", endTime);
        // console.log("Parking Object (for cost calc):", parking);
        // console.log("Duration in Hours:", durationInHours);
        console.log("Costo Orario Massimo (converted):", costoOrarioMassimo, "Type:", typeof costoOrarioMassimo);
        console.log("Pagamento Minimo (converted):", pagamentoMinimo, "Type:", typeof pagamentoMinimo);
        console.log("Pagamento Massimo (converted):", pagamentoMassimo, "Type:", typeof pagamentoMassimo);
        // console.log("Is durationInHours NaN?", isNaN(durationInHours));
        // console.log("Is costoOrarioMassimo NaN?", isNaN(costoOrarioMassimo));
        // console.log("Is pagamentoMinimo NaN?", isNaN(pagamentoMinimo));
        // console.log("Is pagamentoMassimo NaN?", isNaN(pagamentoMassimo));
        

        let totalCost = durationInHours * costoOrarioMassimo;
        console.log("Total Cost (duration*costo):", totalCost);

        totalCost = Math.max(pagamentoMinimo, totalCost);   
        console.log("Total Cost after applying max with min:", totalCost);
        
        totalCost = Math.min(pagamentoMassimo, totalCost);
        console.log("Total Cost after applying min with max:", totalCost);

        costResultDiv.innerHTML = `Il costo totale per la sosta è di <span class="text-blue-600 font-bold">€${totalCost.toFixed(2)}</span>.`;

        // Mostra il pulsante di prenotazione
        bookParkingButton.classList.remove('d-none');

        // Mostra il link per la navigazione
        navigationLinkContainer.innerHTML = `<a href="http://maps.google.com/maps?daddr=${parking.coords[0]},${parking.coords[1]}" target="_blank" class="btn btn-info btn-sm">Ottieni indicazioni stradali</a>`;
    });

    // Listener per il pulsante di prenotazione
    bookParkingButton.addEventListener('click', () => {
        const selectedParkingName = selectedParkingDropdown.value;
        const startTimeStr = startTimeInput.value;
        const endTimeStr = endTimeInput.value;

        if (!selectedParkingName || !startTimeStr || !endTimeStr) {
            showMessageBox('Per favore, seleziona un parcheggio, inserisci gli orari di inizio e fine e calcola il costo prima di prenotare.', 'warning');
            return;
        }


        const estimatedCostText = costResultDiv.textContent.match(/€([\d,.]+)/);
        const estimatedCost = estimatedCostText ? parseFloat(estimatedCostText[1].replace(',', '.')) : 0;

        const [startHour, startMinute] = startTimeStr.split(':').map(Number);
        const [endHour, endMinute] = endTimeStr.split(':').map(Number);

        const now = new Date();

        //date locali complete
        let startLocal = new Date (now.getFullYear(), now.getMonth(), now.getDate(), startHour, startMinute);
        let endLocal = new Date (now.getFullYear(), now.getMonth(), now.getDate(), endHour, endMinute);

        if (endLocal.getTime() < startLocal.getTime()){
            endLocal.setDate(endLocal.getDate() +1);
        }

        //const orario_inizio_sosta = toDate(startLocal).toISOString();
        //const orario_fine_sosta = toDate(endLocal).toISOString();
        const parking = currentParkingData.find(p => p.nome_parcheggio === selectedParkingName);

        // Prepara i dati da inviare
        const bookingDetails = {
            parking: parking,
            start: startLocal,
            end: endLocal,
            totalCost: estimatedCost
        };

        salva_sosta(bookingDetails);
    });

    mainAppPage.style.display = 'none';
    introPage.style.display = 'flex';
});