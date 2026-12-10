# Task 047c — Applicare 046 e 047: la principale chiara nei fogli e «Entra» dell'avviso

10 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

Claude Design ha consegnato due lavori in uno zip: **046** (l'avviso di turno come nell'allegato di Andrea: «Entra» chiara, A114) e **047** (la gerarchia dei pulsanti: in un foglio con due azioni la principale è **chiara**). Nessun 046c è stato fatto: questo task applica **tutti e due**. Zip: `Import/BA_Design_13.zip` (il file ha una cartella radice `BA-progetto-047/`). `tokens.dart` è **identico** a quello del zip 12 (confrontalo per hash, non copiarlo). Leggi per primi `design/handoff/046/changelog.md`, `design/handoff/047/changelog.md`, `design/handoff/047/GLOSSARY.md`, Token T9 ter e decisioni 5.R e 5.S.

## La regola (T9 ter)

- Foglio con due azioni: la principale è **`chiara`**; la seconda è **`spenta`** (principale + servizio: «Non ora», «Chiudi») o **`attiva`** («alla pari»: K6, W1, invito, consensi). Da ora **«alla pari» = principale chiara + seconda attiva**, non più «stessa variante».
- **Eccezioni:** la revoca (037 R1, D1, D3): «Non ora» `chiara`, «Revoca l'autorizzazione» `spenta`; i gesti distruttivi (014 G3 bis «Rimuovi», G4 «Termina il DEN»); azioni sole, azioni inattive (014 G2 bis), voci di riga e barra della stanza: **non cambiano**.
- **Avviso (046):** «Entra» `chiara` in `BaAvvisoTurno` e nel banner del prototipo; l'uscita resta `spenta`; il testo resta «Entra». Nessuna notifica vera: dove l'OS disegna i pulsanti (Android, azioni standard) non c'è codice da cambiare.

## Do

1. **Piano prima di toccare il codice.** La tabella delle **54 coppie** (`docs/handoff/coppie-fogli.md`) riclassificata con T9 ter: per ogni coppia variante di oggi, variante di domani, file. I fogli del design sono 26 (014 ×1, 015 ×5, 030 ×7, 031 ×8, 037 ×1, 039 ×4) più R1, D1, D3. Se una coppia del codice non è nel changelog, dillo nel piano.
2. Documenti di design in un commit a sé (solo i file cambiati per hash: i quattro `design/system/*.dc.html`, i sei prototipi 014, 015, 030, 031, 037, 039, `039/changelog.md`, le cartelle nuove `handoff/046/` e `handoff/047/`); copie Markdown da `copie-di-lettura-md-047/` (ignora le 041–045).
3. Codice, un commit per punto: componenti dei fogli e prototipo (`fogli_*.dart`, `BaFoglioInvito`, `BaConfermaRevoca`…), `BaAvvisoTurno` e banner (`strati.dart`).
4. Test: aggiorna quelli che fissano le varianti (incluso 041d «alla pari»); `expect` per file non scendono; nessun nuovo `_test.dart`; guardia a 66 moduli.
5. Documenti: `regole.md` (BaRegole 1, la riga proposta in T9 ter), `GLOSSARY.md` («Alla pari» nuovo), `coppie-fogli.md`, `componenti.md`, `aperte.md`, `docs/tasks/README.md`, conteggi dopo l'ultimo commit di test.

## Do NOT

- Non toccare `tokens.dart` (il commento di `revocaConFiletto` dice «filetto»: vale per la riga V2, resta com'è), nessun testo, nessuna voce di riga, nessuna barra, nessuna azione sola.
- Le note dei prototipi (014, 015, 031, 037, 039) che dicono «ha il filetto» per una principale di foglio sono **superate**: prevale T9 ter. Non riscriverle; **elencale nel report**.
- Non decidere: dove T9 ter non basta, fermati e chiedi.

## Voci nuove da aprire in `aperte.md`

K3 (015, «posto libero» senza pulsanti, mentre N1 ha «Entra»); la revoca `spenta` è meno evidente di un consenso (**per il legale**, A42, art. 7 GDPR); blocchi in pagina con due azioni in Fase 2 («Riprova adesso», «Apri le impostazioni») fuori da T9 ter; Android con azioni standard (con lo sviluppo); note dei prototipi da allineare (Design). Chiudi **A114**.

## Check

`git --no-pager diff main -- app/lib/design_system/tokens.dart` vuoto · analyze pulito · suite ≤ 65 s (2ª e 3ª corsa) · 0 avvisi `would not hit test` · ricerche per «alla pari» e «filetto» in `lib/` e `docs/` con esito nel report · rileggi le frasi nuove.

Alla fine: elenco-file, report `docs/reports/047c.md`, `codice.diff`. Branch `task/047c-...`. Non fare push.
