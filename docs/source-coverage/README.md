# Source coverage map

Questa mappa collega macro-argomenti, fonti e confini di pubblicazione.

Non sostituisce la verifica aggiornata delle fonti ufficiali prima dello studio attivo.

## Regole

Per ogni macro-argomento distinguere:

- fonte primaria;
- fonte di supporto;
- materiale interno originale;
- materiale non ancora coperto;
- materiale differito;
- interpretazione didattica originale;
- eventuale materiale privato;
- confine copyright/pubblicazione.

## Stato iniziale delle fonti

| Macro-argomento | Fonte primaria locale | Fonte di supporto locale | Materiale interno originale | Stato copertura | Note |
|---|---|---|---|---|---|
| GDPR - ruoli base | Non esplicitata | Non esplicitata | `docs/lessons/ll01-gdpr-ruoli-base.md`, `docs/quiz/q01-gdpr-ruoli-base.md` | Parziale | Serve indicare fonti/versione normativa prima dello studio |
| CAD | Non presente | Non presente | Solo roadmap/glossario | Non coperto | Richiede fonti ufficiali aggiornate |
| Diritto amministrativo | Non presente | Non presente | Solo roadmap | Non coperto | Richiede fonti ufficiali o manualistica pubblicabile |
| Trasparenza e anticorruzione | Non presente | Non presente | Solo roadmap | Non coperto | Da differire o coprire con fonti ufficiali |
| Ordinamento lavoro PA | Non presente | Non presente | Solo roadmap | Non coperto | Da verificare su fonti aggiornate |
| Reti, sistemi, backup e recovery | Non presente | Glossario RPO/RTO | Glossario acronimi | Minima | Area forte per il learner, ma servono quiz mirati |
| Database relazionali | Non presente | Glossario ACID | Glossario acronimi | Minima | Area forte per il learner |
| Informatica di base / SQL elementare | Non presente | Non presente | Roadmap | Differibile | Area forte o a bassa priorità |

## Confine copyright/pubblicazione

Pubblicabile:

- appunti originali;
- schemi originali;
- quiz originali;
- riferimenti bibliografici e link;
- brevi citazioni consentite con attribuzione.

Non pubblicabile automaticamente:

- PDF commerciali;
- banche dati proprietarie;
- dispense di corsi privati;
- trascrizioni integrali;
- scansioni;
- materiale personale.

## Materiale privato

Eventuale materiale privato deve stare in percorsi ignorati da Git.

Percorso consigliato:

- `sources/private/`

Il contenuto privato può essere usato solo come riferimento locale, non copiato integralmente nel repository pubblico.
