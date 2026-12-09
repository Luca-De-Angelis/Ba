# Task 042c — Portare il consolidamento 6 (042) nel codice e nei documenti

9 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

Claude Design ha consegnato il 042: decisioni su A126, A127, A129 e A130, nessuna schermata né componente nuovo. Lo zip è in `Import/BA_Design_9.zip` (cartella ignorata da git; non committarlo; estrailo in `Import/BA_Design_9/`). Dentro lo zip c'è anche la vecchia `copie-di-lettura-md-041/`: **ignorala**, serve solo `BA_Design/copie-di-lettura-md-042/`. **`tokens.dart` non cambia**: quello dello zip è identico a quello di `main` (verificalo per hash; nessun commit su quel file). Fonti: `design/handoff/042/changelog.md` (tabella con «cambia il codice?»), `testi.md`, `GLOSSARY.md`, `Consolidamento 042.dc.html`, `docs/handoff/aperte.md`, `docs/handoff/coppie-fogli.md`. Per `bloccate.intro` vale `042/testi.md`, non quello del 041. Partenza: `main` aggiornato (PR #49). Dove un documento tace, **proponi nel piano e segnala nel report**.

## Do

1. **Branch** `task/042c-applicare-042`, da `main`. In Plan mode: per ogni punto dì cosa cambia nel codice e dove, e dove il design tace.
2. **Documenti di design** (commit a sé): confronta per hash e copia ciò che cambia: `design/system/*.dc.html` (Token, Inventario componenti, Fase 2 schermate, decisioni consolidate e **Stanza DEN**, nuova rispetto al 041), i `.dc.html` di `013` e `014`, di `design/handoff/041/` il solo `changelog.md` e `Consolidamento 041.dc.html` (corretti dal 042), e **`design/handoff/042/`** (nuova). Non copiare `tokens.dart` in `design/`. Dimmi nel piano cosa copi e cosa no.
3. **Copie Markdown** (commit a sé): le quattro di `copie-di-lettura-md-042/` in `design/system/md/`.
4. **Il codice, punto per punto** (un commit ciascuno, con test; nel piano elenca componenti e test toccati):
   - **(1) A126 «Ho capito».** Regola: a filetto (`attiva`) se il foglio si chiude anche toccando fuori; chiara solo dove la pagina non si supera senza il gesto. `BaFoglioInvito.scaduto` e `.annullato` (030 I3, I3 bis): da `chiara` a `attiva`; S1 (`BaFoglioCodaPiena`) è già `attiva`. **Prima di cambiare verifica che quei fogli si chiudano toccando fuori** (come per S1 nel 040c): se no, non cambiarli e dillo. 014 S1 (limite di DEN attivi): dì nel piano dove sta nel codice; se è un foglio che si chiude toccando fuori, `attiva`; se è una pagina, resta chiara. 013 A3 (onboarding) resta chiara: verifica.
   - **(2) A127.** (a) La nota del prototipo «Persone bloccate» diventa l'introduzione di Fase 2: «Non le senti in nessun DEN, e le vedi marcate se le incontri. Restano finché non le sblocchi.» (`bloccate.intro` di `042/testi.md`; il tedesco è lì). (b) «Sblocco in corso»: nessun cambio nel codice. (c) **Stato di errore di `BaRigaBloccata`**: al posto della data «! Sblocco non riuscito» (de «! Entsperren fehlgeschlagen») in `BaColorTokens.erroreTesto` (verifica che il token esista), segno «!» e parole; la voce diventa «Riprova» (de «Wiederholen»); la persona **resta bloccata**; un nuovo tocco rimette «Sblocco in corso». I testi arrivano dal chiamante; niente `Timer`, niente spinner. Disposizione come gli altri stati: voce a destra fino a 1,2, sotto da 1,3. Nome dello stato e dei parametri: proponili nel piano. Galleria e test; il prototipo non cambia (non ha rete). **«Riprova» ha la stessa variante di «Sblocca» nel codice di oggi (`spenta`)**: il design scrive «a filetto, come Sblocca» ma nello screenshot il testo è a piena luce, che non è la `spenta`. Non scegliere: dillo nel report (nuova voce in `aperte.md`).
   - **(3) Stanza DEN.** Cerca nel codice «bloccato da te» (etichette per lo screen reader): dove è accanto al nome di una persona diventa «persona bloccata da te». Il tedesco non c'è ancora («da tradurre»): dillo nel report. Se non c'è nessuna occorrenza, dillo.
   - **(4) A130.** Il codice non cambia (014 G2 bis resta `attiva`: vale il codice). Nel test di `moduli/foglio_gestisci.dart` cambia il commento «A130: diverge dal design» in «come il design (042): a filetto, un'azione inattiva non è chiara»; l'asserzione resta.
5. **Misure con il font vero** (360 dp, it e de, `expect` incondizionati): la riga in errore a 1,0 / 1,2 / 1,3 / 2,0, nessuna parola spezzata. **Se a 1,2 il tedesco non sta accanto, scrivilo con i numeri e non spostare la soglia** (è un valore di `tokens.dart`).
6. **Documenti dell'handoff:** `coppie-fogli.md` corretto: G2 bis passa fra «principale a filetto + servizio» (ok), i titoli delle sezioni da 22 a 21 e da 19 a 20, le righe di «Ho capito» secondo l'elenco del 042 e dopo il tuo controllo; `docs/GLOSSARY.md` con le righe cambiate di `042/GLOSSARY.md` (confronto riga per riga, non si sostituisce il file); `regole.md` (BaRegole 1: la regola di «Ho capito» e dell'azione inattiva); `componenti.md` e `prototipo.md`; `aperte.md`: chiudi A126, A127, A129 e A130 con le decisioni, apri le voci nuove (la variante di «Sblocca» e «Riprova»; 014 S1 foglio o pagina, se serve); `docs/tasks/README.md` (041d «Concluso», 042c «In corso»).
7. **Report** `docs/reports/042c.md` (massimo 25 righe) con «Impatto sull'handoff».

## Do NOT

- Nessun valore di `tokens.dart` (`git diff main` su quel file deve essere vuoto); nessun nuovo `_test.dart` (il guard conta 66 moduli); mai `warnIfMissed: false`; nessun componente nuovo; nessun `Timer`.
- Non toccare A38, A104, A114, A115, A117 né i punti per il legale. Non correggere a mano i documenti di design.

## Acceptance check

- [ ] `flutter analyze` pulito; `flutter test` verde, suite entro 65 s (riferimento `main` 41–48 s), **`expect` per file non in calo**; CI verde.
- [ ] `git diff main -- app/lib/design_system/tokens.dart` vuoto.
- [ ] Ogni «Ho capito» è nell'elenco con la variante di oggi e il motivo; `coppie-fogli.md` conta 54 coppie (13 + 21 + 20).
- [ ] La riga in errore è provata con il font vero a 1,0 / 1,2 / 1,3 / 2,0, it e de.

## Cosa restituire

Branch `task/042c-applicare-042` e `docs/reports/042c.md` (massimo 25 righe: cosa copiato e cosa no, i punti applicati, le misure, i test toccati con gli `expect`, i secondi, dove il design tace, voci di glossario riportate, «Impatto sull'handoff»). **Push e pull request li faccio io.**
