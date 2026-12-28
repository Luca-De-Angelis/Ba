# 053c · Applicare il 053 nel codice: icone dei temi, lucchetto, icone che crescono (per Claude Code)

**Data:** 28/12/2026 · **Da:** Luca · **Branch:** nuova, `task/053c-icone-temi`, da `main` aggiornato (dopo la PR #57) · Il brief è il primo commit, in `docs/tasks/053c-applicare-053.md`

## Prima di tutto: il piano
Piano breve (≤12 righe) e **aspetta il mio OK** prima di scrivere codice. Il pacchetto di Design è in `Import/` (non si committa): confrontalo per hash con quello che hai già e copia **solo i documenti di design cambiati** (`design/handoff/053`, `031`, Inventario, decisioni consolidate, copie md). Il pacchetto contiene anche la **splash 052 e il 013**: copiali come documenti, ma **la splash non è in questo task**.

## Decisioni di Luca
- **Lucchetto: variante A** (aperto con l'arco staccato sopra il corpo, chiuso tutto a tratto), dai file `icone/lucchetto-aperto-A.svg` e `lucchetto-chiuso-A.svg`. Differenza misurata a 20 dp: circa 40 pixel (oggi 6).
- **Nomi accessibili: non cambiano**: «Aperto: entra chiunque» e «Su invito». **Non** adottare «Chiuso» (era una proposta di Design, non confermata).
- **Il tema «Viaggi» esce dal prototipo.** Restano gli otto del 014; sostituisci la tessera e i DEN di esempio con uno degli otto e dimmi quale.
- **`tokens.dart` non si tocca** (sha256 `371b17c5…84e3`). Nessun colore nuovo.

## Cosa fare (un commit per punto, se i file lo permettono)
1. **Le otto icone dei temi** (Chiacchiere, Musica, Libri, Cucina, Notte, Sport, Lavoro, Imparare) come nuovi `BaTipoIcona`, dai file `icone/tema-*.svg` (griglia 24, tratto del codice, non 2,25). Nome accessibile = nome del tema. Dove servono stringhe nuove, segui il modo in cui il codice le gestisce ora e dimmi se c'è un'altra lingua da rivedere.
2. **Lucchetto A** al posto dei due glifi attuali. Il test sulla forma a 20 dp, a parità di colore: **almeno 30 pixel** di differenza.
3. **La scheda DEN:** riga delle informazioni = lucchetto · persone con numero · **icona del tema**, senza parole. Sparisce il «Perché: tema …»; «In italiano» e «Vicino a te» tengono la loro riga. Il nome della scheda per lo screen reader aggiunge il tema («…, Cucina»). Tutte le schede che usano `BaInfoScheda`.
4. **Icone che crescono con il testo (A160), a gradini:** 20 dp (`xl`) sotto la scala 1,3 · 24 (`sp6`) da 1,3 · 28 (`sp7`) da 1,8. Vale per lucchetto, persone, tema e segnaposto. Resta l'allineamento sulla linea di centro (051c). Test a 1,0, 1,5 e 2,0: dimensioni, centri entro 0,5 dp, nessun overflow.
5. **Dove il prototipo mostra i temi con il nome** (tessere nella home, scelta in «Creare un DEN», pagina Temi): l'icona accanto al nome, come nella tavola 053. Se un elenco non esiste nel prototipo, non aggiungerlo.
6. **Galleria «Sipario»:** otto icone, i due lucchetti, la scheda a tre scale.

## Registro e documenti
**D-069:** lucchetto A, icone dei metadati a gradini, nomi accessibili invariati. `aperte.md`: chiudi A158, A159, A160; aggiorna `componenti.md` e `prototipo.md`. **Splash: non toccarla.** Apri una voce nuova (A161): *fondo della splash (#0D0C0B o fondo dell'app) e dove stanno i sette valori di Design: Luca decide prima della 052c.*

## Test e regole
Nessun nuovo `_test.dart` (attese cambiate o aggiunte in file esistenti, gli `expect` per file non scendono), 66 moduli, suite ≤65 s (2ª/3ª corsa), base **1263 + 1**, **0** «would not hit test», mai `warnIfMissed: false`, nessun `Timer`, `analyze` pulito. Nessun push. Alla fine: `docs/reports/053c.md` (≤12 righe), `codice.diff` ed `elenco-file` su `main...HEAD`, ultimo commit solo `docs/handoff/avvio.md` (le misure le do io).
