# Progress tracking

Questo tracker separa lo stato del repository dall'attività reale del learner.

## Repository preparation

Stato corrente: Prepared

Significato:

- l'architettura didattica è in preparazione;
- i contenuti possono esistere ma non sono ancora normalizzati;
- il validator finale non è ancora presente o non è ancora completo;
- il repository è stato preparato e validato dal gate locale.

Stati ammessi:

- Preparation in progress
- Prepared

## Learner activity

Stato corrente: not studied

Significato:

- nessuna unità viene marcata come studiata solo perché il file esiste;
- nessun quiz viene marcato come svolto solo perché è stato preparato;
- nessuna simulazione viene marcata come affrontata senza un tentativo reale.

Stati ammessi per unità didattiche:

- not studied;
- in progress;
- studied/reviewed.

Stati ammessi per quiz e simulazioni:

- prepared;
- attempted;
- reviewed.

## Registro iniziale

| Elemento | Tipo | Stato preparazione | Stato learner | Note |
|---|---|---:|---:|---|
| LL01 - GDPR: ruoli fondamentali | lesson legacy | present | not studied | Da normalizzare con fonti esplicite |
| Q01 - GDPR: ruoli fondamentali | quiz legacy | prepared | not attempted | Risposte separate in `docs/answer-keys/q01-gdpr-ruoli-base.md` |
| Simulazioni | area | planned | not attempted | Nessuna simulazione reale registrata |
