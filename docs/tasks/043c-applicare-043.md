# Task 043c — Portare il consolidamento 7 (043) nel codice e nei documenti

9 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

Claude Design ha consegnato il 043: decisioni su A131, A132, A133, A134 e A135, nessuna schermata né componente nuovo. Lo zip è in `Import/BA_Design_10.zip` (cartella ignorata da git; non committarlo; estrailo in `Import/BA_Design_10/`). Dentro ci sono anche `copie-di-lettura-md-041/` e `-042/`: **ignorale**, serve solo `BA_Design/copie-di-lettura-md-043/`. **`tokens.dart` non cambia**: quello dello zip è identico a quello di `main` (verificalo per hash; nessun commit su quel file). Fonti: `design/handoff/043/changelog.md` (tabella con «cambia il codice?»), `testi.md`, `GLOSSARY.md`, `Consolidamento 043.dc.html`, `docs/handoff/aperte.md`. Partenza: `main` aggiornato (PR #50). Dove un documento tace, **proponi nel piano e segnala nel report**.

## Do

1. **Branch** `task/043c-applicare-043`, da `main`. In Plan mode: per ogni punto dì cosa cambia nel codice e dove, e dove il design tace.
2. **Documenti di design** (commit a sé): confronta per hash e copia ciò che cambia rispetto allo zip 9: `design/system/` (Token, Inventario componenti, Fase 2 schermate, decisioni consolidate, Stanza DEN), `design/handoff/014/Creare DEN 014.dc.html`, di `design/handoff/042/` solo `changelog.md`, `testi.md` e `Consolidamento 042.dc.html` (corretti dal 043), e **`design/handoff/043/`** (nuova). Non copiare `tokens.dart`. Dimmi nel piano cosa copi e cosa no.
3. **Copie Markdown** (commit a sé): le quattro di `copie-di-lettura-md-043/` in `design/system/md/`.
4. **Il codice, punto per punto** (un commit ciascuno, con test; nel piano elenca componenti e test toccati):
   - **(1) A131.** La voce unica di una riga di lista è **`attiva`**, non `spenta`: `BaRigaBloccata` «Sblocca» da `spenta` ad `attiva`, «Riprova» (stato errore) con lei; nell'errore la riga mostra solo «Riprova». Il test che fissa la variante si aggiorna. **Il design dice che «Spegni» di `BaRigaImpostazione.stato` segue e che «Aggiungi», «Invita», «Scegli» sono già `attiva`, ma non ha visto il codice: controlla la variante di ognuna e di ogni altra voce unica di riga.** Cambia «Spegni» solo se oggi è `spenta`; se un'altra voce unica diverge, **non cambiarla**: elencala nel piano e nel report. Cerca anche i test del prototipo che toccano «Sblocca».
   - **(2) A132.** Il tedesco dell'errore diventa «! Entsperren misslungen» (italiano invariato). Nel codice la stringa sta solo nelle misure e nei test: aggiornali. **Misura con il font vero** (360 dp, it e de, 1,0 / 1,2 / 1,3 / 2,0, `expect` incondizionati): il design ha misurato «misslungen» nel suo prototipo (circa 88 dp contro la colonna di 93,4 dp a 1,2), non col font vero. **Se a 1,2 la parola si spezza, scrivi la misura vera nel test e nel report e non spostare la soglia `azioneSottoDa`** (valore di `tokens.dart`): la riapre il design.
   - **(3) A133.** In «Persone bloccate» del prototipo l'introduzione (`bloccateNota`) sale **sotto il titolo**; a **lista vuota** non si mostra: resta solo «Non hai bloccato nessuno.»; a testo 2,0 scorre con la lista, non è sticky. Nel piano dì come è fatta oggi la pagina (dove sta il titolo, dove la nota) e proponi la modifica. Test: posizione, lista vuota, 2,0.
   - **(4) A135.** Nessun cambio atteso: il codice dice già «Persona bloccata: {nome}». Verifica che l'etichetta composta della persona sul palco corrisponda a «Persona bloccata: Dario V., sul palco» e dì se il tedesco («Blockierte Person: …») c'è o è da aggiungere (nel qual caso: da far rivedere ai madrelingua; non inventare chiavi senza dirlo).
   - **(5) A134.** Nessun codice (014 S1 non si costruisce, D-042): solo documenti. Nel piano dì se nel prototipo di `app/lib/prototipo/` 014 S1 ha qualche traccia.
5. **Documenti dell'handoff:** `coppie-fogli.md` (014 S1 foglio, riga di «Ho capito»); `docs/GLOSSARY.md` con le righe cambiate di `043/GLOSSARY.md` (confronto riga per riga, non si sostituisce il file; correggi anche «Entsperren fehlgeschlagen» nella riga «Sblocco in corso»); `regole.md` (la voce unica di riga è `attiva`); `componenti.md` (`BaRigaBloccata`, `BaRigaImpostazione.stato`); `prototipo.md` (punto 8: l'introduzione sotto il titolo, senza più «A133 è la domanda»); `aperte.md`: chiudi A131–A135 con le decisioni, apri le voci nuove se servono; `docs/tasks/README.md` (042c «Concluso», 043c «In corso»). **Prima di consegnare cerca per testo in tutto `docs/` e correggi:** `fehlgeschlagen`, `bloccata da te`, `1219` (il nuovo conteggio, in `avvio.md` **e** `regole.md` e dove compare), `domanda A133`, e ogni riga che dice «Sblocca» o «Riprova» `spenta`. Nel report scrivi cosa hai cercato.
6. **Report** `docs/reports/043c.md` (massimo 25 righe) con «Impatto sull'handoff».

## Do NOT

- Nessun valore di `tokens.dart` (`git diff main` su quel file deve essere vuoto), soglia `azioneSottoDa` compresa; nessun nuovo `_test.dart` (il guard conta 66 moduli); mai `warnIfMissed: false`; nessun componente nuovo; nessun `Timer`.
- Non toccare A38, A104, A114, A115, A117 né i punti per il legale. Non correggere a mano i documenti di design.

## Acceptance check

- [ ] `flutter analyze` pulito; `flutter test` verde, suite entro 65 s (riferimento `main` 41–48 s), **`expect` per file non in calo**; CI verde.
- [ ] `git diff main -- app/lib/design_system/tokens.dart` vuoto.
- [ ] Ogni voce unica di riga è nell'elenco con la variante di oggi; la riga in errore è provata con il font vero a 1,0 / 1,2 / 1,3 / 2,0, it e de, con la stringa nuova.
- [ ] Le ricerche per testo di `docs/` sono vuote (o spiegate) e il report le elenca.

## Cosa restituire

Branch `task/043c-applicare-043` e `docs/reports/043c.md` (massimo 25 righe: cosa copiato e cosa no, i punti applicati, le misure, i test toccati con gli `expect`, i secondi, dove il design tace, voci di glossario riportate, «Impatto sull'handoff»). **Push e pull request li faccio io.**
