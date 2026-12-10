# Task 045c — Portare il consolidamento 9 (045) nel codice e nei documenti

9 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

Claude Design ha consegnato il 045: due decisioni, nessuna schermata né componente nuovo. **A139:** «Esci dalla coda» e «Esci dall'attesa» di `BaRigaCoda` sono **`spenta`** (il codice è già così: cambia l'elenco del design, non il codice). **A140:** in francese **U+00A0** (spazio non separabile) prima di `:` `;` `!` `?` e **dentro** le virgolette «testo»; nessuno spazio prima di virgola e punto; non U+202F; vale per ogni stringa francese, visibile o no. Lo zip è in `Import/BA_Design_12.zip` (cartella ignorata da git; non committarlo; estrailo in `Import/BA_Design_12/`). Dentro ci sono anche `copie-di-lettura-md-041/` … `-044/`: **ignorale**, serve solo `BA_Design/copie-di-lettura-md-045/`. **`tokens.dart` non cambia** (hash identico a `main`; nessun commit su quel file). Fonti: `design/handoff/045/changelog.md` (tabella), `045/GLOSSARY.md`, `docs/handoff/aperte.md` (A139, A140). Partenza: `main` aggiornato (PR #52). Dove un documento tace, **proponi nel piano e segnala nel report**.

## Do

1. **Branch** `task/045c-applicare-045`, da `main`. In Plan mode: per ogni punto dì cosa cambia nel codice e dove.
2. **Documenti di design** (commit a sé): confronta per hash e copia ciò che cambia rispetto allo zip 11: `design/system/` (Token, Inventario componenti, Fase 2 schermate, decisioni consolidate), di `design/handoff/044/` solo `Consolidamento 044.dc.html`, `changelog.md` e `testi.md` (corretti dal 045), e **`design/handoff/045/`** (nuova: `GLOSSARY.md`, `changelog.md`). Non copiare `tokens.dart`. Dimmi nel piano cosa copi e cosa no.
3. **Copie Markdown** (commit a sé): le quattro di `copie-di-lettura-md-045/` in `design/system/md/`.
4. **Il codice:**
   - **(1) A139 · nessun cambio di variante.** Verifica che `BaRigaCoda` (uscita) sia `spenta` e che «Esci» della barra sia `spenta`. Aggiorna il **commento di testata di `riga_coda.dart`** con la ragione del 045 (l'uscita di una riga di stato è di servizio: la riga informa, l'uscita è il «torna indietro» di una scelta già fatta; si rivede se «Le tue code» diventa il posto dove si gestiscono le code). Se nessun test **fissa** la variante dell'uscita, aggiungi un `expect` in `moduli/riga_coda.dart` (nessun nuovo `_test.dart`). I pulsanti dell'avviso di turno (A114) non si toccano.
   - **(2) A140 · lo spazio in francese.** **Prima, nel piano, l'elenco:** cerca in `app/lib/l10n/app_fr.arb` (e in ogni altro punto del codice con testi francesi) ogni valore con uno spazio normale prima di `:` `;` `!` `?`, e ogni `«` seguito da spazio normale o spazio normale seguito da `»`; dimmi quante e quali stringhe (`presenzaBloccata` per prima). Poi le correzioni: **scrivile come escape ` ` nell'`.arb`** (così il diff si legge: lo spazio non separabile è invisibile) e rigenera `app_localizations*.dart`. **Aggiorna i test che fissano il testo vecchio** (`moduli/l10n_palco.dart`: «Personne bloquée : Marta B.» con lo spazio vecchio): nei test scrivi `' '`, non il carattere invisibile. **Il controllo:** aggiungi in un modulo `moduli/l10n_*.dart` **esistente** (nessun nuovo `_test.dart`: il guard conta 66 moduli) un test che passa in rassegna i valori francesi e fallisce se trova uno spazio normale prima di `:` `;` `!` `?` o dentro «»; il test dice nel messaggio quale chiave. Se il controllo richiede di leggere il file `.arb`, dì nel piano come lo fai e che non rompe il guard di `test/` e `lib/`.
   - **`docs/traduzioni/`:** il foglio di revisione francese (`revisione-fr.csv`) e il suo `README.md` devono dire che lo spazio prima dei due punti è **non separabile** (invisibile: se la revisione lo toglie, il controllo se ne accorge). Rigenera il foglio come l'ultima volta.
5. **Documenti dell'handoff:** `docs/GLOSSARY.md` con le righe cambiate di `045/GLOSSARY.md` (confronto riga per riga, non si sostituisce il file: «Voce di riga» con l'eccezione dell'uscita di una riga di stato, la sezione nuova «Coda e francese»); `regole.md` (BaRegole 1: la voce unica è `attiva` **quando l'azione è lo scopo della riga**; `spenta` per le azioni di servizio e per l'uscita di una riga di stato; la regola dello spazio francese, dove sta la lista delle regole di testo, se c'è); `componenti.md` (`BaRigaCoda`: «spenta (045)» con la ragione, e dove citi `presenzaBloccata` lo spazio non separabile); `aperte.md`: chiudi A139 e A140 con le decisioni e apri le voci nuove, se servono; `docs/tasks/README.md` (044c «Concluso», 045c «In corso»). **Il conteggio dei test**: contalo dopo l'ultimo commit di test e riportalo in `avvio.md` e `regole.md` (tutte le occorrenze). **Prima di consegnare cerca per testo in `docs/` e `app/`:** `1243`, «Esci dalla coda» con «attiva» o «da controllare» nelle vicinanze, e ogni stringa francese con uno spazio normale prima di `:` `;` `!` `?`. Nel report scrivi cosa hai cercato. **Rileggi ogni frase di documento che hai toccato** (parentesi, concordanze, virgolette).
6. **Report** `docs/reports/045c.md` (massimo 25 righe) con «Impatto sull'handoff» e le traduzioni da rivedere.

## Do NOT

- Nessun valore di `tokens.dart` (`git diff main` su quel file deve essere vuoto); nessun nuovo `_test.dart`; mai `warnIfMissed: false`; nessun componente nuovo; nessun `Timer`; nessuna variante cambiata in `BaRigaCoda`.
- Non toccare A38, A104, A114, A115, A117 né i punti per il legale. Non correggere a mano i documenti di design. Non usare U+202F.

## Acceptance check

- [ ] `flutter analyze` pulito; `flutter test` verde, suite entro 65 s (riferimento `main` 40–48 s), **`expect` per file non in calo**; CI verde.
- [ ] `git diff main -- app/lib/design_system/tokens.dart` vuoto.
- [ ] Nessun valore francese con spazio normale prima di `:` `;` `!` `?` o dentro «»; il test lo prova e fallisce se si reintroduce.
- [ ] Le ricerche per testo di `docs/` e `app/` sono vuote (o spiegate) e il report le elenca.

## Cosa restituire

Branch `task/045c-applicare-045` e `docs/reports/045c.md` (massimo 25 righe: cosa copiato e cosa no, i punti applicati, quante stringhe francesi cambiate e quali, il controllo, i test toccati con gli `expect`, i secondi, dove il design tace, voci di glossario riportate, «Impatto sull'handoff»). **Push e pull request li faccio io.**
