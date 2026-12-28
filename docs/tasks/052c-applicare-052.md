# 052c · Applicare il 052 nel codice: la splash all'avvio (per Claude Code)

**Data:** 28/12/2026 · **Da:** Luca · **Branch:** nuova, `task/052c-splash`, da `main` aggiornato (dopo la PR #58) · Il brief è il primo commit, in `docs/tasks/052c-applicare-052.md`

## Prima di tutto: il piano
Piano breve (≤12 righe) e **aspetta il mio OK**. I documenti di Design (`design/handoff/052`, il passo A0 del 013) sono **già in repo** dalla 053c: non servono altre copie. Le specifiche sono in `design/handoff/052/changelog_052.md` e `Splash 052.html`.

## Decisioni di Luca (A161)
- **Fondo: il fondo dell'app** (`fondoApp`, #0A0A09), non #0D0C0B. Nessun colore nuovo.
- **I sette valori di Design** (picco 106%, durate 1500 · 3000 · 600 ms, logo 128 dp con tablet 168, barra 160×4 con tablet 200×4, curva della barra simulata) sono **costanti in un solo punto**, nel file della splash, commentate e dichiarate **provvisorie**. **`tokens.dart` non si tocca** (sha256 `371b17c5…84e3`).
- Direzione **A «Onda con pulsazione»**; B e C sono scartate.

## Cosa fare (un commit per punto, se i file lo permettono)
1. **La splash** (passo A0, prima del login): logo C22 su fondo app; i 28 raggi si accendono dall'alto in senso orario (da 30% a 100%, spostamento di 5 unità in fuori e ritorno, 320 ms, `curvaAssestamento`, il primo parte a 120 ms, passo 27,4 ms); il logo pulsa a 106% e torna a 100%, due volte da 590 ms; il segno «ba» compare in 180 ms; sotto, la barra (traccia `pietra600`, riempimento `giallo300`). Uscita da 1180 a 1500 ms: splash e barra svaniscono in 180 ms, il login sale di 8 dp e compare in 320 ms. Se `BaLogo` non permette di animare i raggi uno a uno, **dillo nel piano**: la strada è un parametro facoltativo, non un componente nuovo.
2. **Nessun `Timer`:** un solo controllo di animazione da 1180 ms pilota tutto (un `Interval` per raggio, due tratti per la pulsazione, `AnimatedOpacity` e `AnimatedSlide` per l'uscita). Il test già esistente «nessun timer» nel prototipo deve restare verde.
3. **Quando compare:** solo all'avvio dall'icona, mai da un avviso o da un invito; circa 1,5 s, minimo 600 ms, massimo 3000 ms. Nel prototipo la barra è **simulata** (curva a quattro tratti, vedi il changelog); non esiste avanzamento reale.
4. **«Riduci movimento»:** logo fermo con i raggi accesi, nessuna onda e nessuna pulsazione; la barra avanza a quattro scatti con lo stesso orologio; uscita immediata (durate 0, D-066).
5. **Accessibilità:** un solo elemento, nome «BA», ruolo barra di avanzamento, valore «Sto aprendo BA», che diventa «A metà» (da 50%) e «Quasi pronto» (da 90%), annunciati in modo cortese; raggi e barra decorativi; nessuna percentuale. All'uscita il focus va al primo elemento del login.
6. **Prototipo e test:** il prototipo parte dalla splash; i test esistenti partono dal login, quindi servono una via per saltarla (per esempio un parametro con valore di default per i test) senza cambiare il comportamento reale. Spiegala nel piano.
7. **Galleria «Sipario»** (o una voce a parte): la splash ripetibile su comando, a 1,0 e con «riduci movimento».

## Registro e documenti
**D-070:** splash direzione A, fondo = fondo dell'app, valori come costanti provvisorie nel file. `aperte.md`: **chiudi A161**; apri una voce per i sette valori (da promuovere a token se serviranno altrove) e una per **l'avanzamento reale** (oggi simulato). Il logo resta provvisorio (A150). `componenti.md`, `prototipo.md`. La schermata di avvio **nativa** non è in questo task (l'app vera non esiste ancora).

## Test e regole
Nessun nuovo `_test.dart` (attese cambiate o aggiunte in file esistenti, gli `expect` per file non scendono), 66 moduli, suite ≤65 s (2ª/3ª corsa), base **1269 + 1**, **0** «would not hit test», mai `warnIfMissed: false`, `analyze` pulito. Nessun push. Alla fine: `docs/reports/052c.md` (≤12 righe), `codice.diff` ed `elenco-file` su `main...HEAD`, ultimo commit solo `docs/handoff/avvio.md` (le misure le do io).
