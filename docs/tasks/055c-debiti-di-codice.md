# 055c · I debiti di codice, in un task solo (per Claude Code)

**Data:** 29/12/2026 · **Da:** Luca · **Branch:** nuova, `task/055c-debiti`, da `main` aggiornato (dopo la PR #60) · Il brief è il primo commit, in `docs/tasks/055c-debiti-di-codice.md`

## Prima di tutto: il piano
Piano breve (≤12 righe) e **aspetta il mio OK**. Nessun file di Design nuovo: tutto è già in repo. **`tokens.dart` non si tocca** (sha256 `371b17c5…84e3`), nessun token nuovo. Tre punti, un commit ciascuno, una PR sola.

## 1. La galleria con la stanza compatta (debito della 054c)
Nel report della 054c hai scritto che la stanza finta della galleria ha ancora l'intestazione vecchia e non rappresenta quella compatta, e che le altezze di prova 640 / 667 che avevi previsto non ci sono. Sistemala: la galleria deve mostrare la stanza **com'è fino a 1,29** e **compatta da 1,3** (`BaIntestazione` senza marcatore, `BaRigaInformazioni` lucchetto · persone · cuffie, `BaFasciaAttesa` con `fraseBreve`), con 8 persone, a **360 × 640** e **375 × 667**, con e senza fascia; il pannello della galleria ha già la scala del testo. Il test della galleria si aggiorna nello stesso file (gli `expect` non calano).

## 2. `avvio.md`: pulizia
- La riga di `flutter test` ha due storie incollate (la parentesi nuova della 054c e quella vecchia con 1254 → 1277): **una sola storia in ordine**, senza ripetizioni, con le misure di Luca come ora (non cambiare i numeri).
- La riga del **prototipo** dice «parte dal login» e «da verificare»: oggi **parte dalla splash** (052c), ha l'interruttore **«Telefono basso 360 × 640»** (054c) ed è **verificato da Luca** in Chrome (28–29 dicembre).
- Nient'altro in quel file.

## 3. A151: i blob del palco si assestano in 320 ms
È rimasto «non fatto» dalla 050c: quando una persona sale o scende, i blob si spostano alla nuova disposizione con le **durate e la curva della tabella 050** (§9, `BaMovimentoSipario`, curva `assestamento`, 320 ms), **a durata 0 con «riduci movimento»** (D-066). **Nessun `Timer`**: usa le animazioni implicite o un solo controllo. Nel piano dimmi **come** lo fai e **che cosa si anima** (solo la posizione e la dimensione dei blob; i nuovi compaiono senza effetti extra). **Non deve cambiare nessuna misura di arrivo:** le sagome finali sono quelle della tabella 054c (±2) e il palco non scorre mai. Se la tabella 050 non basta per decidere, **fermati e chiedimelo**.

## Registro e documenti
`aperte.md`: A151 **chiusa** se fatta; annota nella 054c che la galleria è allineata. `componenti.md` e `prototipo.md` solo dove cambia davvero (il movimento del palco). Nessuna nuova decisione, a meno che il movimento non ne chieda una: in quel caso D-071 e me lo dici nel piano.

## Test e regole
Nessun nuovo `_test.dart` (66 moduli), gli `expect` per file non scendono, base **1296 + 1**, **0** «would not hit test», mai `warnIfMissed: false`, **nessun `Timer`** (il test «nessun timer» deve restare verde), `analyze` pulito. **Tempi:** la suite è a 55–59 s su 65 (seconda e terza corsa): **questo task non deve aggiungere più di 3 s**; se li supera, dimmelo con la causa. Nessun push. Alla fine: `docs/reports/055c.md` (≤12 righe), `codice.diff` ed `elenco-file` su `main...HEAD`, ultimo commit solo `docs/handoff/avvio.md` (le misure le do io; la pulizia del punto 2 è un commit a parte, prima).
