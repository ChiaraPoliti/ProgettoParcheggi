Politi Chiara - 5301075

# MoveEasy:
## il tuo superpotere per battere il traffico e trovare parcheggio!

### SET-UP
1) Clonare la repository GiHub del progetto: digitare `git clone` e l'URL della repository (si trova cliccando sul pulsante _Code_ da GitHub);
2) Aprire e configurare **MAMP**: dal menù, cliccare su _MAMP_, poi  _Preferences_ e _Server_. Selezionare il web server e la propria document root e avviare il server;
3) Creare un database **parcheggibrescia** su _phpmyadmin_ (vi si può accedere tramite la home-page di MAMP);
4) Importare il file _parcheggibrescia.sql_;
5) Aprire il file **api.php** e configurare l'accesso al database: scorrere fino alla riga 12777 e modificare i dettagli di accesso (_username_, _password_ dovranno essere modificati in base al proprio ambiente e _database_ deve diventare _parcheggibrescia_);
6) Avviare l'applicazione cliccando sul file **parcheggi.html**.

### ELEVATOR PITCH
MoveEasy è la soluzione che rivoluziona il modo in cui parcheggi in città. Con la sua interfaccia semplice e chiara, ti permette di visualizzare su una mappa la disponibilità dei posti in tempo reale e il loro costo approssimativo per trovare subito dove lasciare la tua auto.
MoveEasy ti offre la possibilità di prenotare il tuo posto in anticipo, garantendoti un arrivo sereno e senza sorprese. La sua integrazione con il navigatore ti guida direttamente al parcheggio, rendendo ogni spostamento più facile. E per non dimenticare nulla, potrai stampare un promemoria con tutti i dati della tua prenotazione.
MoveEasy è il tuo alleato per un parcheggio senza stress :car:

### UTENZA
L'applicazione si rivolge a chiunque abbia bisogno di spostarsi nella città di Brescia con un'automobile. 
#### ESEMPI:
1) Michelle, ragazza di 17 anni, ha tanti amici che ormai guidano già. Nel fine settimana escono tutti insieme e lei non può ancora offrirsi di guidare. Vuole comunque rendersi utile e sdebitarsi per i passaggi che i suoi amici le offrono e vorrebbe almeno preoccuparsi di prenotare un parcheggio auto comodo 
2) Antonio, signore di 58 anni, vuole passare una domenica pomeriggio di cultura con un suo amico, ma sa che in città ormai gira tanta gente. Sta organizzando la sua gita e vuole capire subito dove gli conviene lasciare l’auto.
3) Lidia, signora di 40 anni, decide di passare un bel pomeriggio con la sua famiglia. Ha una figlia piccola, non può permettersi troppa strada a piedi.

### FUNZIONALITÀ 
Le funzionalità che quest'applicazione svolge sono:
1) visualizzazione della mappa di Brescia con marcatori per i parcheggi;
2) visualizzazione dei posti liberi di un parcheggio in tempo reale;
3) pianificazione di una sosta in uno dei parcheggi disponibili;
4) visualizzazione del costo ipotetico relativo alla sosta pianificata;
5) possibilità di prenotare un posto auto in un parcheggio;
6) possibilità di aprire un navigatore (Google Maps) verso il parcheggio desiderato;
7) possibilità di stampare un promemoria della prenotazione.


MoveEasy può essere migliorata implementando nuove funzionalità, come:
1) previsione dei posti liberi nei parcheggi basata sull'analisi delle soste prenotate;
2) possibilità di prenotare una colonna di ricarica elettrica in un parcheggio (ove presenti);
3) integrazione con mezzi pubblici locali per una tratta selezionata.

### REQUISITI DEGLI UTENTI
Non sono necessari requisiti particolari all'uso di quest'applicazione: tutte le funzionalità implementate sono accessibili da ogni utente liberamente, senza registrazione.

### REQUISITI DELL'APPLICAZIONE
L'applicazione si basa su un database fittizio: i nomi dei parcheggi sono reali, le capacità sono reali, ma le disponibilità sono inventate.
Il database di riferimento è _parcheggibrescia_. È costituito da due tabelle:
1) **parcheggi** -> contiene 6 parcheggi definiti da 12 attributi: nome_parcheggio(chiave primaria), capacita, latitudine, longitudine, orario_apertura, orario_chiusura, orario_inizio_pagamento, orario_fine_pagamento, posti_elettrico, costo_orrio massimo, pagamento_minimo, pagamento_massimo.
2) **soste** -> contiene le soste delle auto, definite da 5 attributi: id (chiave primaria), nome_parcheggio (chiave esterna), orario_inizio_sosta, orario_fine_sosta, elettrico.

È presente anche una vista (**parcheggi_disponibilita**) che calcola la disponibilità.
I dati relativi ai prezzi e agli orari di apertura sono presenti sul sito di {Link: BresciaMobilita https://www.bresciamobilita.it, ma sono stati semplificati, quindi il db non è perfettamente in linea con la realtà.

### FILE
All'interno del repository GitHub sono presenti diversi file:
* _api.php_: gestisce l'applicazione lato server;
* _main.js_: è il file javascript che gestisce la pagina lato client;
* _parcheggi.html_: è il file html che disegna la pagina utilizzando Bootstrap e Leaflet per la mappa;
* _pagina-introduttiva.css_: defnisce regole estetiche extra della pagina;
* _promemoria.html_: semplice file html che rappresenta il promemoria stampabile della sosta;
* _parcheggi-brescia.sql_: è il database;
* _brescia.png_: immagine sfondo.