# Task 041d — Le coppie di azioni dei fogli: controllo nel codice e allineamento

9 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

La 041c è in `main` (PR #48, CI verde). Il design (041) ha classificato **54 coppie di azioni** dei fogli: 13 «alla pari» (`attiva` + `attiva`) e 41 «principale + servizio» (la seconda, «Non ora» o «Chiudi», è `spenta`), più la «Ho capito» sola. La 041c ha controllato **solo le 13 alla pari** e per caso ha trovato tre discordanze nelle altre (A128: nel prototipo 031 D2, L2 e L2 bis sono `attiva` + `attiva`, il design vuole la seconda `spenta`). Le altre 38 non sono state guardate. L'elenco completo è in `design/handoff/041/changelog.md` (sezione «Le 54 coppie dei fogli») e in `docs/GLOSSARY.md` («Coppie di azioni»). Partenza: `main` aggiornato. Dove un documento tace, **proponi nel piano e segnala nel report**.

## Do

1. **Branch** `task/041d-coppie-nel-codice`, da `main`. In Plan mode: dove vive ogni coppia (componente o file del prototipo) e come pensi di provarla.
2. **La tabella** (documento nuovo `docs/handoff/coppie-fogli.md`, collegato da `docs/handoff/README.md`): una riga per coppia dell'elenco del design, più «Ho capito». Colonne: coppia (es. «031 D2»), dove sta nel codice (file e widget), **varianti oggi** (prima · seconda), **varianti attese** dalla classificazione, esito (ok · diverge). Se un guard dei documenti protesta per il file nuovo, adeguati e dimmelo.
3. **Allineamento**, un commit per gruppo, con test: dove la **seconda azione** di una coppia «principale + servizio» è oggi `attiva` o `chiara`, portala a `spenta` (A128: 031 D2, L2, L2 bis, e ogni altra che trovi). Il test sta nei moduli esistenti, con un aiuto accanto a `allaPari` in `prototipo_aiuti.dart` (principale e servizio).
4. **Non cambiare**, ma elenca nella tabella e nel report: la **variante della principale** (`chiara` o `attiva`) se diverge dal design; le coppie di consenso e revoca (R1, D1, D3) e i consensi in flusso (P4, R2, G2), da validare con il legale; «Ho capito» (A126, aperta).
5. **Documenti:** in `aperte.md` chiudi A128 con l'esito (quante coppie controllate, quante cambiate); `docs/tasks/README.md` (041c «Concluso», 041d «In corso»); `regole.md` e `componenti.md` solo se un componente cambia.
6. **Report** `docs/reports/041d.md` (massimo 25 righe) con «Impatto sull'handoff».

## Do NOT

- Nessun valore di `tokens.dart` (`git diff main` su quel file deve essere vuoto); nessun componente nuovo; nessun nuovo `_test.dart` (il guard conta 66 moduli); mai `warnIfMissed: false`; nessun `Timer`.
- Non toccare A126 («Ho capito»), A127 (intro, stato e errore di sblocco), A38, A104, A114, A115, A117 né i punti per il legale.
- Non cambiare una coppia «alla pari» né il peso della principale: la regola è solo sulla seconda azione delle 41.

## Acceptance check

- [ ] La tabella ha una riga per ognuna delle 54 coppie e per «Ho capito»; ogni «diverge» ha un esito (cambiata, o elencata con il motivo).
- [ ] Ogni coppia cambiata ha un test; **`expect` per file non in calo**.
- [ ] `flutter analyze` pulito; `flutter test` verde, suite entro 65 s (riferimento `main` 41–48 s sulla macchina di Luca); CI verde.
- [ ] `git diff main -- app/lib/design_system/tokens.dart` vuoto.

## Cosa restituire

Branch `task/041d-coppie-nel-codice`, `docs/handoff/coppie-fogli.md` e `docs/reports/041d.md`. **Push e pull request li faccio io.**
