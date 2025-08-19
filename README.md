# MoveEasy - Il tuo superpotere per battere il traffico e trovare parcheggio!

## Elevator Pitch
MoveEasy è la soluzione che rivoluziona il modo in cui parcheggi in città. Con la sua interfaccia semplice e chiara, ti permette di visualizzare su una mappa la disponibilità dei posti in tempo reale e il loro costo approssimativo per trovare subito dove lasciare la tua auto.
MoveEasy ti offre la possibilità di prenotare il tuo posto in anticipo, garantendoti un arrivo sereno e senza sorprese. La sua integrazione con il navigatore ti guida direttamente al parcheggio, rendendo ogni spostamento più facile. E per non dimenticare nulla, potrai stampare un promemoria con tutti i dati della tua prenotazione.
MoveEasy è il tuo alleato per un parcheggio senza stress :car:

## Set-up: istruzioni
1) Clonare la repository GiHub del progetto: digitare `git clone` e l'URL della repository (si trova cliccando sul pulsante _Code_ da GitHub);
2) Aprire e configurare **MAMP**: dal menù, cliccare su _MAMP_, poi  _Preferences_ e _Server_. Selezionare il web server desiderato e la propria document rootavv, poi avviare il server;
3) Creare un database **parcheggibrescia** su _phpmyadmin_ (vi si può accedere tramite la home-page di MAMP);
4) Importare il file _parcheggibrescia.sql_;
5) Aprire il file **api.php** e configurare l'accesso al database: scorrere fino alla riga 12777 e modificare i dettagli di accesso (_username_, _password_ dovranno essere modificati in base al proprio ambiente e _database_ deve diventare _parcheggibrescia_);
6) Avviare l'applicazione cliccando sul file **parcheggi.html**.