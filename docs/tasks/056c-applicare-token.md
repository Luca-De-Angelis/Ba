# 056c · applicare i token consolidati (per Claude Code)

**Data:** 29/12/2026 · **Da:** Luca · **Branch:** `task/056c-token` da `main`, **solo dopo che la PR della 055c è mergiata** · **Zip:** `Import/BA-056.zip` (git-ignored)

## Cosa è
Design ha dato un nome nei token ai valori provvisori (changelog_056). **Nessun valore e nessun aspetto cambiano.** Qui si applica il nuovo `tokens.dart` e si sostituiscono le costanti locali con i token. Questa è **l'unica volta** in cui si tocca `tokens.dart` dopo D-064: poi torna intoccabile.

## Prima di tutto: piano, poi il mio OK
Confronta lo zip per hash con l'albero e copia **solo** i documenti di design cambiati: `design/system/tokens.dart`, `BA - Token.dc.html`, `BA - decisioni consolidate.dc.html`, `design/handoff/056/changelog_056.md` (e le copie di lettura 056 se le tieni).
**sha256 atteso di `tokens.dart`: `cd0f9217500dce8e39b3fe4a483095572e350bae3ec8957a0d3ce53eb6cded4a`** (prima: `371b17c5…84e3`). Le due copie (`design/system/` e `app/lib/design_system/`) devono restare **identiche**.

**Design non ha potuto compilare il file** (niente Dart SDK). Appena copiato, lancia `flutter analyze`: se `tokens.dart` dà un errore, **fermati e dimmelo** con l'errore: non correggerlo tu, torna a Design.

## Cosa sostituire (un solo commit, dopo l'analisi pulita)
- **28 dp:** ogni uso di `_S.sp7` / 28 dp scritto a mano nel prototipo → `BaSpazioTokens.xxl28`.
- **Splash:** `BaSplashValori` → `BaSplashTokens` (picco, durate, raggi, logo e barra telefono/tablet, curva della barra, frasi 50/90 %). Togli `BaSplashValori` e adegua i test che la citano, nello stesso file.
- **Soglie:** `sogliaStanzaCompatta` (1,3) → `BaScalaTokens.stanzaCompattaDa`; le soglie 1,3 e 1,8 delle icone informative → `iconaInfoMediaDa`, `iconaInfoGrandeDa`; i passi 20/24/28 → `iconaInfo`, `iconaInfoMedia`, `iconaInfoGrande`. **Non fondere le due 1,3**: sono due nomi voluti. `BaPersoneTokens.azioneSottoDa` resta dov'è.
- **Movimento:** durate e curve scritte a mano nel prototipo (pillola 240, avviso 320, punto «in corso» 1800, barra azioni 180, righe home 200, microfono 140, blob del palco 320 della 055c) → i token nuovi di `BaMovimentoTokens`. Sempre dentro `BaMovimentoTokens.durata(context, …)`, così «riduci movimento» (D-066) resta a 0. I nomi alias (`blobPalco = assestamento`, ecc.) **non si sciolgono**.

## Regole
- Nessun valore cambia: stessi test, stessi numeri, **base come la chiude la 055c**, 0 «would not hit test», nessun nuovo `_test.dart`, gli `expect` per file non calano, nessun `Timer`, tempo della suite invariato (±1 s).
- Un valore del codice che **non** trova il suo token (diverso di poco, o non elencato in `changelog_056`): **non forzarlo**, mettilo in un elenco nel report.
- Gli «altri valori provvisori» del changelog (Salire sul palco 420 ms, scorrimento 280, filtro 200, fondo splash `#0D0C0B`…) **non entrano nei token**: restano dove sono.
- Se grep trova ancora in `lib/prototipo` durate `Duration(milliseconds:` o soglie 1,3 / 1,8 fuori dai token, elencale nel report con il motivo.
- Il registro: nuova decisione «consolidamento dei token provvisori» (prossimo numero libero), chiudi A162, A164 e A153 (per il movimento: logo e icone restano asset); apri come voci nuove (a) microfono: la tabella 050 dice 260 ms, i token 140, (b) curve di 180/200/320 ms prese da token esistenti, da confermare su dispositivo, (c) la lista «da provare su dispositivo» del changelog. Aggiorna dove compare il vecchio hash `371b17c5…` (avvio.md, regole del controllo): **da ora vale `cd0f9217…`**.
- **Niente push** (lo faccio io).

## Chiusura
Ordine: brief · documenti di design e `tokens.dart` (analyze pulito) · sostituzioni · registro · report. Poi `docs/reports/056c.md` (≤ 12 righe), `056c-codice.diff` ed `056c-elenco-file.txt` su `main...HEAD`; **ultimo commit solo `avvio.md`** con i miei tempi.
