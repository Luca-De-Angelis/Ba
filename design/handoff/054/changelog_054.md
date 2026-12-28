# Task 054 · Il palco a testo 2,0 senza scorrimento

Data: 28/12/2026 · Direzione Sipario · Solo design, nessun codice Flutter · D-068 · A157 chiusa

## Verifica di `tokens.dart`

`design/system/tokens.dart` è quello del 051, **invariato**. Hash calcolato sul file dentro lo zip: `sha256 371b17c58ca982ab9166d63eaa5e2af182735ce5e8a0daaf51652549da0884e3` (uguale a quello atteso). Nessun colore nuovo, nessuna animazione, **nessun token nuovo: non c'è `proposta-token-054.md`**.

## Il palco a 2,0

Il palco **non scorre mai** (regola 8): il compatto con le sagome che scorrono del 051 è ritirato. A 2,0 restano a schermo tutte le sagome, fino a **8 persone (il massimo del palco: 8 presenze su 12 tinte)**.

- **Titolo:** cresce come oggi fino a 1,6 (36 × scala, al massimo 57,6); da 1,6 smette di crescere (`BaScalaTokens.maxTitolo`) e usa lo stile scheda (`titoloScheda`, 24): 38,4. Una riga per «Cucina di notte».
- **Sagome:** il diametro è quello che la scatola concede, come già dice la catena di cessione in `tokens.dart` (margini, scala, iniziali). Con 8 persone: 88 a 1,0, **62 a 2,0 su 360 × 640**, 71 su 375 × 667, 132 a 744. Massimo 3 per riga sul telefono. Nessun «+N»: andrebbe contro la regola 8 e aprirebbe il problema di chi parla fuori dai primi N.
- **Azioni:** microfono sopra a tutta larghezza (101 dp a 2,0), «Scendi dal palco» ed «Esci» una sotto l'altra (54 dp), fisse in basso. Nessun bersaglio sotto 56 e 48.
- **Riga delle informazioni:** lucchetto · persone con il numero, senza parole (D-067), icone a 28 dp da 1,8 (053).
- **1,0 non cambia.**

**Misure usate** (nessuna nuova): `maxTitolo` 1,6 · `titoloScheda` · `maxMarcatore` · `sp2`, `sp2_5`, `sp3`, `sp3_5`, `sp4` · `BaControlloTokens.primario` 56 · `coppia` 48 · diametro minimo 32 · `perRigaMax` 3 · `distanzaMinima` (d + 17).

## Prove (colonna «tutto visibile: sì/no» nella pagina)

Tutte **sì**, misurate nel browser: 2, 5 e 8 persone, a 2,0, su 360 × 640, 375 × 667 e 744 × 1133; 1,0 per confronto. Altezza minima con 8 persone a 2,0: **550 dp** (titolo su una riga), **592 dp** (due righe). **Attenzione:** i documenti fissano solo la larghezza del telefono più stretto (360); l'altezza **640 è una mia ipotesi**, da confermare.

## File cambiati

| File | Che cosa |
| --- | --- |
| `design/handoff/054/Palco 054.html` | **Nuovo.** Regole, 1,0 e 2,0 a confronto, prove a 2 e 8 persone a 360, 375 e 744, altezze minime, ciò che non è coperto. |
| `design/handoff/054/screenshots/` | **Nuovo.** Confronto 1,0 / 2,0 e prove a 2 e 8 persone. |
| `design/handoff/054/GLOSSARY.md` | **Nuovo** (da 053): voce «Palco a testo grande»; «Lucchetto aperto / chiuso» riscritta. |
| `design/system/BA - decisioni consolidate.dc.html` | 5.V: D-068 riscritta (palco a 2,0 senza scorrimento, nessuna deroga alla regola 8); lucchetto «aperto classico, chiuso A»; «restano gli otto temi». |
| `design/system/BA - Fase 2 schermate.dc.html` | Il rimando al palco a 2,0 punta al 054. |
| `design/system/BA - Inventario componenti.dc.html` | `BaIcona` (lucchetto nuovo), `BaPalco` (a 2,0 non scorre). |
| `design/handoff/051/Sipario 051.html` | Sezione 1: tolti i tre frame (il compatto che scorre e il pieno); resta il rimando al 054. |
| `design/handoff/051/screenshots/` | Tolte `palco-2-0-compatto.png` e `palco-2-0-pieno.png`. |
| `design/handoff/031/home-h1-375.html`, `home-h1-744.html` | Lucchetto nuovo (aperto classico, chiuso A); **tolta la tessera «Viaggi»**: restano gli otto temi. |
| `design/handoff/053/Icone temi 053.html` | Sezione 2 rifatta: coppia scelta (aperto classico, chiuso A) a 20 e 96 dp e nella scheda a 744 e 375; tolte le varianti con l'arco staccato. |
| `design/handoff/053/icone/` | `lucchetto-aperto.svg`, `lucchetto-chiuso.svg`, `lucchetti.svg`. **Rinominati:** i quattro `lucchetto-*-A/B.svg` del secondo giro 053 sono tolti. |
| `design/handoff/053/screenshots/` | Rifatti: tavola, lucchetti (prima `lucchetti-A-B.png`), scheda, icone con il testo, pagina Temi, home H1. |
| `copie-di-lettura-md-054/` | Copie md di Inventario e decisioni. |

Non toccato: tutto il resto, compreso `tokens.dart`.

## Da sapere

- **Lucchetto:** aperto `M8 13V9a4 4 0 0 1 7.8-1` come da brief. Con la mia misura la differenza a 20 dp è di 8 pixel (la tua, circa 10; il 051 ne aveva 6). A158 resta aperta.
- **Non coperto:** la stanza con la fascia «chi mi sente» (sotto-DEN) vale almeno 72 dp in più (622 dp con il titolo su una riga), non disegnata; il nome del DEN non ha un limite di caratteri (regge fino a tre righe di titolo su 640); il tedesco non è provato.
- **Titolo:** a 1,6 passa da 57,6 a 38,4: un gradino, e a 1,6 le sagome crescono da 58 a 71 dp. Se preferisci niente gradino serve un token nuovo (tetto del titolo della stanza), che non propongo.
- **Il «Viaggi»** resta solo nella storia dei changelog 053.
