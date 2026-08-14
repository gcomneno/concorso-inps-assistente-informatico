# Coverage review

Questa review controlla lo stato di preparazione del repository prima del passaggio a `Prepared`.

Stato review: Content preparation complete

Questa dichiarazione non significa che il learner abbia studiato il materiale.

## Obiettivi

Obiettivo del repository:

- preparare un percorso didattico verificabile per il concorso INPS Assistente Informatico;
- distinguere materiale preparato da studio realmente svolto;
- supportare sessioni brevi, quiz frequenti e simulazioni progressive;
- concentrare il tempo sulle aree deboli o ad alta probabilità concorsuale.

Esito: coperto a livello architetturale.

## Source coverage

Esiste una source coverage map iniziale:

- `docs/source-coverage/README.md`

Esito: copertura iniziale presente.

Limite noto:

- le fonti normative puntuali non sono ancora esplicitate per tutti gli argomenti;
- prima dello studio attivo serve verifica aggiornata per GDPR, CAD, diritto amministrativo, trasparenza e PA.

## Unità didattiche

Materiale esistente:

- `docs/lessons/ll01-gdpr-ruoli-base.md`

Classificazione:

- unità legacy presente;
- contenuto didattico originale;
- fonti non ancora esplicitate nel file;
- non marcata come studiata.

Esito: presente ma da normalizzare in una futura slice didattica.

## Quiz

Materiale esistente:

- `docs/quiz/q01-gdpr-ruoli-base.md`

Esito:

- quiz presente;
- risposte rimosse dal file quiz;
- stato learner: not attempted.

## Answer key

Materiale esistente:

- `docs/answer-keys/q01-gdpr-ruoli-base.md`

Esito:

- answer key fisicamente separata;
- contiene risposta attesa, motivazione, riferimento, errore mentale tipico e takeaway;
- non registra punteggio reale.

## Simulazioni

Area esistente:

- `simulations/README.md`

Esito:

- struttura prevista;
- nessuna simulazione marcata come affrontata;
- nessun risultato reale inventato.

## Misconception e gap

Misconception già identificate:

- confondere responsabile del trattamento con responsabile tecnico;
- confondere DPO/RPD con titolare o Garante;
- confondere CAD del concorso con Computer-Aided Design.

Gap principali:

- fonti ufficiali puntuali;
- CAD;
- diritto amministrativo;
- trasparenza e anticorruzione;
- ordinamento lavoro PA;
- simulazioni miste;
- validator da estendere nel tempo con controlli più granulari.

## Navigation

Navigazione principale:

- `README.md`;
- `docs/README.md`;
- `docs/architecture.md`;
- `docs/progress/README.md`;
- `docs/source-coverage/README.md`;
- `docs/study-map/README.md`.

Esito: navigazione presente.

## Deferred material

Materiale differito:

- unità didattiche successive;
- quiz plan completo;
- simulazioni progressive;
- fonti normative aggiornate;
- eventuale normalizzazione di `docs/lessons/` verso una struttura più granulare.

Esito: differimento dichiarato.

## Publication boundary

Confine pubblicazione:

- `sources/README.md`;
- `.gitignore`;
- `docs/architecture.md`;
- `docs/source-coverage/README.md`.

Esito: policy presente.

Materiale privato consigliato:

- `sources/private/`

Esito: percorso ignorato da Git.

## Prepared vs Studied

Repository preparation:

- stato attuale: Prepared.

Learner activity:

- stato attuale: not studied.

Esito:

- nessuna unità marcata come studiata;
- nessun quiz marcato come tentato;
- nessuna simulazione marcata come affrontata;
- nessun punteggio reale inventato.

## Conclusione

Content preparation complete.

Il passaggio finale a `Prepared` è stato eseguito mantenendo separato lo stato learner.

Controlli richiesti:

- `scripts/check-repository.sh --require-prepared` verde;
- validator standard verde.
