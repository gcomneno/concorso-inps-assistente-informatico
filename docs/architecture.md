# Architettura didattica canonica

Questo repository prepara il percorso di studio per il concorso INPS Assistente Informatico.

## Stato canonico del repository

Il repository distingue sempre tra:

- materiale preparato;
- materiale studiato;
- quiz disponibili;
- quiz realmente svolti;
- simulazioni preparate;
- simulazioni realmente affrontate.

`Prepared` non significa `Studied`.

## Lingua canonica

La lingua canonica è l'italiano.

Motivazione:

- il concorso è italiano;
- le fonti principali sono normative e amministrative italiane o europee;
- il learner deve ridurre il rumore cognitivo;
- il repository è già impostato in italiano.

Eventuali termini tecnici inglesi sono ammessi quando sono lo standard reale dell'argomento.

## Percorso canonico

Il percorso canonico attivo è sotto `docs/`.

Struttura prevista:

- `docs/lessons/`: unità didattiche già presenti o legacy da normalizzare;
- `docs/quiz/`: quiz esistenti da migrare verso quiz senza soluzioni incorporate;
- `docs/answer-keys/`: chiavi di correzione separate;
- `docs/source-coverage/`: mappa delle fonti e dei confini di pubblicazione;
- `docs/study-map/`: ordine di studio e dipendenze;
- `docs/progress/`: tracking separato tra preparazione repository e attività learner;
- `docs/glossary/`: acronimi e concetti brevi;
- `simulations/`: simulazioni complete, con correzioni separate;
- `sources/`: riferimenti pubblicabili e note sulle fonti.

Non viene introdotta una directory `sessions/` perché il repository possiede già una struttura `docs/` semplice e coerente.

## Materiale legacy

I file esistenti non vengono cancellati automaticamente.

Il materiale legacy deve essere:

- mantenuto se ancora utile;
- classificato se parzialmente valido;
- migrato se viola le nuove regole;
- esplicitamente deprecato se resta solo come storico.

## Quiz e soluzioni

I quiz non devono contenere risposte corrette, spiegazioni risolutive o answer key.

Le chiavi di correzione devono vivere in file separati e includere almeno:

- risposta attesa;
- motivazione;
- riferimento alla fonte o all'unità;
- errore mentale tipico;
- takeaway.

## Simulazioni

Una simulazione preparata non è una simulazione svolta.

Le simulazioni devono distinguere:

- file della prova;
- chiave di correzione;
- eventuale tentativo reale;
- punteggio reale;
- review degli errori.

## Fonti e pubblicabilità

Il repository può pubblicare:

- spiegazioni originali;
- schemi originali;
- riassunti originali;
- quiz originali;
- riferimenti e link;
- estratti minimi quando consentiti.

Non deve pubblicare automaticamente:

- PDF commerciali;
- libri;
- dispense acquistate;
- scansioni;
- trascrizioni integrali;
- banche dati proprietarie;
- materiale di corsi privati;
- materiale personale non destinato al repository.

Il materiale privato deve restare fuori dal tracciamento Git.
