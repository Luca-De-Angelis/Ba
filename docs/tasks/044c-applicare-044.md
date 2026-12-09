# Task 044c — Portare il consolidamento 8 (044) nel codice e nei documenti

9 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

Claude Design ha consegnato il 044: decisioni su A136, A137 e A138, nessuna schermata né componente nuovo. Lo zip è in `Import/BA_Design_11.zip` (cartella ignorata da git; non committarlo; estrailo in `Import/BA_Design_11/`). Dentro ci sono anche `copie-di-lettura-md-041/`, `-042/` e `-043/`: **ignorale**, serve solo `BA_Design/copie-di-lettura-md-044/`. **`tokens.dart` non cambia**: quello dello zip è identico a quello di `main` (verificalo per hash; nessun commit su quel file; la soglia `azioneSottoDa` non si tocca). Fonti: `design/handoff/044/changelog.md` (tabella con «cambia il codice?»), `testi.md`, `GLOSSARY.md`, `Consolidamento 044.dc.html`, `docs/handoff/aperte.md` (A136–A138). Partenza: `main` aggiornato (PR #51). Dove un documento tace, **proponi nel piano e segnala nel report**.

## Do

1. **Branch** `task/044c-applicare-044`, da `main`. In Plan mode: per ogni punto dì cosa cambia nel codice e dove, e dove il design tace.
2. **Documenti di design** (commit a sé): confronta per hash e copia ciò che cambia rispetto allo zip 10: `design/system/` (Token, Inventario componenti, Fase 2 schermate, decisioni consolidate), `design/handoff/014/Creare DEN 014.dc.html` e **`design/handoff/044/`** (nuova). Stanza DEN, 042 e 043 non cambiano. Non copiare `tokens.dart`. Dimmi nel piano cosa copi e cosa no.
3. **Copie Markdown** (commit a sé): le quattro di `copie-di-lettura-md-044/` in `design/system/md/`.
4. **Il codice, punto per punto** (un commit ciascuno, con test; nel piano elenca componenti e test toccati):
   - **(1) A136 · voci uniche di riga `attiva`.** «Apri» (`BaRigaImpostazione.negata`) da `spenta` ad `attiva`. «Rimuovi» (014 G3) e «Togli» (014 G2 bis) in `BaRigaPersona`: da solo testo ad `attiva`, cioè **contorno e tocco di 44 dp come «Aggiungi», «Invita», «Scegli»** (riusa la stessa forma, `_AzioneContorno`, se il piano lo conferma), **sotto il nome da testo 1,3** (`BaPersoneTokens.azioneSottoDa`). Nel piano dì dove compaiono nel codice (quali fogli e righe) e come cambia il layout. **Controlla ogni voce dell'elenco del design** (`044/changelog.md`, riga 1 bis: «Sblocca», «Riprova», «Aggiungi», «Invita», «Scegli», «Spegni», «Cambia», «Esci dalla coda / dall'attesa», «Apri», «Rimuovi», «Togli», e «Revoca», che il design dice azione di pagina `attiva`): variante di oggi per ognuna, e cambia solo «Apri», «Rimuovi» e «Togli». **«Esci dalla coda» (`BaRigaCoda`, oggi `spenta`) il design la elenca `attiva` «da controllare», ma il suo stesso glossario dice che `spenta` vale per «Esci»: contraddizione. Non cambiarla: dì nel piano la variante di oggi e apri una voce per il design.** Se un'altra voce diverge, stessa cosa: non cambiare, elenca.
   - **(2) A137 · «persona bloccata».** `presenzaBloccata` a prefisso in tutte le lingue: de «Blockierte Person: {nome}», en «Blocked person: {name}», es «Persona bloqueada: {nombre}», fr «Personne bloquée : {nom}» (spazio prima dei due punti; se pensi a uno spazio non separabile, dillo nel piano, non deciderlo). L'italiano è già «Persona bloccata: {nome}». **Mantieni i nomi dei segnaposto come sono nei file `.arb`** (il design scrive `{name}`, `{nombre}`, `{nom}` per leggibilità). Aggiorna i test che fissano le forme vecchie (`moduli/l10n_palco.dart`, «Marta B., blockiert»; `moduli/genere.dart` se c'entra). **Le quattro traduzioni vanno nel report come «da rivedere ai madrelingua»**, e dì in `docs/handoff/produzione.md` o dove sta la lista delle traduzioni da rivedere.
   - **(3) A138 · errore in tedesco.** «! Entsperren misslungen» → **«! Nicht entsperrt»** (italiano invariato; nel codice la stringa sta solo in test e commenti). **Misura con il font vero** (360 dp, it e de, 1,0 / 1,2 / 1,3 / 2,0, `expect` incondizionati), aggiornando `erroreMisure`. Il design si aspetta, per «! Nicht entsperrt»: 1,0 una riga (104,3 dp nella colonna da 112,9); **1,2 due righe**, il «!» con «Nicht» («! Nicht» 49,4 dp, «entsperrt» 72,4, colonna 93,4); 1,3 una riga (135,6, voce sotto); 2,0 una riga (208,6). Se la misura del codice differisce, **scrivi quella vera nel test e nel report e non spostare la soglia**.
5. **Documenti dell'handoff:** `docs/GLOSSARY.md` con le righe cambiate di `044/GLOSSARY.md` (confronto riga per riga, non si sostituisce il file; la riga «Voce di riga» ha ora l'elenco lungo, «Entsperren misslungen» diventa «Nicht entsperrt», «Persona bloccata: {nome}» ha le cinque forme); `regole.md` (BaRegole 1: elenco delle voci uniche); `componenti.md` (`BaRigaImpostazione`, `BaRigaPersona`, `BaRigaBloccata`, e dove compare `presenzaBloccata`); `aperte.md`: chiudi A136, A137 e A138 con le decisioni e apri le voci nuove (la contraddizione su «Esci» di `BaRigaCoda`, e altre se servono); `docs/tasks/README.md` (043c «Concluso», 044c «In corso»). **Il conteggio dei test**: contalo dopo l'ultimo commit di test e riportalo in `avvio.md` e `regole.md`. **Prima di consegnare cerca per testo in tutto `docs/` e in `app/` e correggi:** `Entsperren misslungen`, `blockiert`, `1220`, e ogni riga che dice «Apri», «Rimuovi» o «Togli» `spenta` o «solo testo». Nel report scrivi cosa hai cercato. **Rileggi ogni frase di documento che hai toccato** (parentesi, concordanze: nella 043c una parentesi è rimasta aperta).
6. **Report** `docs/reports/044c.md` (massimo 25 righe) con «Impatto sull'handoff» e le traduzioni da rivedere.

## Do NOT

- Nessun valore di `tokens.dart` (`git diff main` su quel file deve essere vuoto), soglia `azioneSottoDa` compresa; nessun nuovo `_test.dart` (il guard conta 66 moduli); mai `warnIfMissed: false`; nessun componente nuovo; nessun `Timer`.
- Non toccare A38, A104, A114, A115, A117 né i punti per il legale. Non correggere a mano i documenti di design.

## Acceptance check

- [ ] `flutter analyze` pulito; `flutter test` verde, suite entro 65 s (riferimento `main` 40–48 s), **`expect` per file non in calo**; CI verde.
- [ ] `git diff main -- app/lib/design_system/tokens.dart` vuoto.
- [ ] Ogni voce unica di riga è nell'elenco con la variante di oggi; «Rimuovi» e «Togli» provate a 1,0, 1,3 e 2,0, it e de, con il font vero, senza parole spezzate; la riga in errore provata con il font vero con la stringa nuova.
- [ ] Le ricerche per testo di `docs/` e `app/` sono vuote (o spiegate) e il report le elenca.

## Cosa restituire

Branch `task/044c-applicare-044` e `docs/reports/044c.md` (massimo 25 righe: cosa copiato e cosa no, i punti applicati, le misure, i test toccati con gli `expect`, i secondi, dove il design tace o si contraddice, voci di glossario riportate, traduzioni da rivedere, «Impatto sull'handoff»). **Push e pull request li faccio io.**
