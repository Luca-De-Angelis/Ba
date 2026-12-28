# 054c · Applicare il 054 nel codice: il palco a testo 2,0 senza scorrimento (per Claude Code)

**Data:** 28/12/2026 · **Da:** Luca · **Branch:** nuova, `task/054c-palco-grande`, da `main` aggiornato (dopo la PR #59) · Il brief è il primo commit, in `docs/tasks/054c-applicare-054.md`

## Prima di tutto: il piano
Piano breve (≤12 righe) e **aspetta il mio OK**. Il file è `BA-054.zip` in `Import/` (non si committa). Confrontalo per hash con l'albero di `design/` già in repo: sono cambiati **14 file**, ne mancano 7 (tolti di proposito) e ne sono nuovi 10. Copia solo quelli cambiati o nuovi in `design/`, **togli** i 7 (`051/screenshots/palco-2-0-compatto.png` e `palco-2-0-pieno.png`; i quattro `053/icone/lucchetto-*-A/B.svg` e `053/screenshots/lucchetti-A-B.png`, sostituiti da `lucchetto-aperto.svg`, `lucchetto-chiuso.svg`, `lucchetti.png`). `tokens.dart` è **invariato** (sha256 `371b17c5…84e3`): **non si tocca e non si aggiungono token**. Le specifiche sono in `design/handoff/054/changelog_054.md` e `Palco 054.html`.

## Decisioni di Luca (D-068)
- **Il palco a 2,0 non scorre mai** (regola 8, nessuna deroga). Il compatto che scorre del 051 resta ritirato.
- **Altezza minima supportata: 640 dp** (360 × 640). Design lo aveva solo ipotizzato: l'ho confermato io. Scrivilo in D-068.
- **Le iniziali a 2,0 sono più piccole che a 1,0** (18 dp contro 26 con 8 persone: seguono il diametro): accettato. Annotalo come aperta.

## Cosa fare (un commit per punto, se i file lo permettono)
1. **Titolo della stanza:** cresce con il testo fino a 1,6 (36 × scala, al massimo 57,6); da 1,6 smette di crescere (`BaScalaTokens.maxTitolo`) e usa `titoloScheda` (24): 38,4. Una riga per «Cucina di notte». Il marcatore «in corso» **resta** anche a 2,0 (tetto `maxMarcatore`). Oggi il prototipo torna «compatto» da 1,6 (titolo a 22, senza «in corso»): **cambia**.
2. **Sagome:** tutte a schermo, fino a **8**, mai scorrimento: il diametro è quello che la scatola concede secondo la catena di cessione già in `tokens.dart` (non inventare misure). Misure attese con 8 persone a 2,0: **62 dp su 360 × 640, 71 su 375 × 667, 132 su 744 × 1133**, righe 3 + 3 + 2 (`perRigaMax` 3 sul telefono); a 1,0 restano 88 e 132.
3. **Azioni fisse in basso, in colonna a 2,0:** il microfono sopra a tutta larghezza, «Scendi dal palco» ed «Esci» una sotto l'altra; nessun bersaglio sotto 56 (primario) e 48 (coppia). Sotto 1,0 non cambia niente (microfono sopra, due azioni affiancate).
4. **Riga delle informazioni:** lucchetto · persone con il numero, senza parole, icone a 28 dp da 1,8 (già del 053c: verifica, non rifare). **Lucchetto: nessuna modifica** (l'aperto classico e il chiuso A sono già nel codice e coincidono con gli SVG del 054); «Viaggi» è già «Lavoro»: nessuna modifica.
5. **Prova:** test (in file esistenti) che a 2,0 e con 8 persone, a **360 × 640, 375 × 667 e 744 × 1133**, il palco non ha niente che scorra, ogni sagoma è ≥ 32 dp, titolo, riga info e tre azioni stanno dentro lo schermo, e le misure sopra (±1); idem con 2 e 5 persone. Spiega nel piano come si vede il caso con 8 persone nel prototipo e nella galleria.
6. **Dubbio:** se una misura non esce dai token, **fermati e dimmelo**: non si crea un valore libero.

## Registro e documenti
**D-068** in `DECISIONS.md` (palco a 2,0 senza scorrimento, altezza minima 640, iniziali accettate). **Chiudi A157**; apri (numeri dopo A166): l'**altezza 640** è una scelta mia da rivedere se arriva un telefono più basso; la **fascia «chi mi sente» (sotto-DEN) a 2,0** vale ≥ 72 dp in più (622 dp con titolo su una riga) e Design **non l'ha disegnata** (se il prototipo ce l'ha, dillo nel piano); il **nome del DEN senza limite di caratteri**: oltre tre righe di titolo il palco non regge a 640 (un tetto alla creazione, 014, lo chiuderebbe); **tedesco non provato**; le **iniziali a 2,0**. In **A158** annota che i documenti di Design dicono ancora «Aperto»/«Chiuso» come nome accessibile: nel codice resta **D-069** («Aperto: entra chiunque», «Su invito»). Aggiorna `componenti.md` (`BaPalco`) e `prototipo.md` (togli «torna compatta»).

## Test e regole
Nessun nuovo `_test.dart` (66 moduli), gli `expect` per file non scendono, suite ≤65 s (2ª/3ª corsa), base **1277 + 1**, **0** «would not hit test», mai `warnIfMissed: false`, nessun `Timer`, `analyze` pulito. Nessun push. Alla fine: `docs/reports/054c.md` (≤12 righe), `codice.diff` ed `elenco-file` su `main...HEAD`, ultimo commit solo `docs/handoff/avvio.md` (le misure le do io).
