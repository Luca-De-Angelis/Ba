# Task 041c — Portare il consolidamento 5 (041) nel codice e nei documenti

8 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

Claude Design ha consegnato il 041: decisioni su A121–A125, nessuna schermata né componente nuovo. Lo zip è in `Import/BA_Design_8.zip` (cartella ignorata da git; non committarlo; estrailo in `Import/BA_Design_8/`). Dentro lo zip: `BA_Design/design/…` e `BA_Design/copie-di-lettura-md-041/` (le quattro copie Markdown). Il `tokens.dart` dello zip rispetto a quello di `main` ha **una sola riga diversa**: il commento di `maxTitolo`; nessun valore. Fonti: `design/handoff/041/changelog.md` (tabella con «cambia il codice?» e le 54 coppie dei fogli), `testi.md`, `GLOSSARY.md`, `Consolidamento 041.dc.html`, `docs/handoff/aperte.md`, `docs/reports/040c.md`. Partenza: `main` aggiornato (PR #47). Dove un documento tace, **proponi nel piano e segnala nel report**.

## Do

1. **Branch** `task/041c-applicare-041`, da `main`. In Plan mode: per ogni punto 1–5 dì cosa cambia nel codice, dove vive la pagina «Persone bloccate» (libreria o solo prototipo) e dove il design tace.
2. **Documenti di design** (commit a sé): confronta per hash e copia ciò che cambia: `design/system/*.dc.html` (Token, Inventario, Fase 2 schermate, decisioni consolidate), i `.dc.html` di `013`, `014`, `015`, `030`, `031`, `037`, `039` e **`design/handoff/041/`** (nuova, con `testi.md`, `GLOSSARY.md`, screenshot). Non copiare `tokens.dart` in `design/`. Dimmi nel piano cosa copi e cosa no.
3. **`tokens.dart`** (commit a sé): sostituiscilo con quello dello zip; `git diff` = **solo il commento di `maxTitolo`**. Altre righe: fermati e dimmelo.
4. **Copie Markdown** (commit a sé): copia le quattro di `BA_Design/copie-di-lettura-md-041/` in `design/system/md/`.
5. **Il codice, punto per punto** (un commit ciascuno, con test; nel piano elenca componenti e test toccati):
   - **(1) A121** — `BaRigaBloccata`: «✓ Sblocco fatto» resta finché si lascia la pagina, **niente `Timer`**. Il chiamante toglie la riga all'uscita dalla pagina; alla riapertura non c'è più e, se era l'ultima, la pagina dice «Non hai bloccato nessuno.» / «Du hast niemanden blockiert.» (`bloccate.vuota`). Il prototipo oggi la toglie subito: allinealo.
   - **(2) A122** — «alla pari» = `attiva` + `attiva`, stessa altezza (56), taglia (16), peso (500), testo a piena luce. Oggi nel codice: K6, W1, S1 (azione sola) e R1 (037). **Portare ad alla pari:** invito `030 I2` («Entra» · «Non ora»), `030 R1`, `031 N1` e `Z1` (consenso · «Non ora»), `037 G1` («Verifica il numero ora» · «Non ora»). Verifica anche che `031 H4`/`N8` (come K6) e `039 M1` (come W1) usino gli stessi widget; se no, allinea. **Le altre 41 coppie** (principale + servizio) non cambiano; K2 resta `attiva` + `spenta`. Se per una coppia fuori dalle cinque il codice diverge dall'elenco del changelog, **non cambiarla**: elencala nel report. Eccezione consenso/revoca (R1, D1, D3) e P4, R2, G2: invariate, da validare con il legale. Aggiorna `regole.md` (BaRegole 1) con la regola e la prova «se la seconda si chiamasse Annulla?» del `GLOSSARY`.
   - **(3) A123** — `BaRigaCoda`: l'uscita («Verlassen», «Warten beenden», «Esci dalla coda») sta **sempre sotto** nome e stato, a sinistra, a ogni taglia e lingua: da `Wrap` a colonna. Aggiorna il test di K1.
   - **(4) A124** — `BaRigaBloccata`: la data da mono a sans 14 smorzato (stesso colore dell'alias delle altre righe di persona); la voce a destra fino a 1,2 e sotto da 1,3 (`BaPersoneTokens.azioneSottoDa`). Stringhe it/de da `design/handoff/041/testi.md` (`bloccate.*`); la data la passa il chiamante, mai un timestamp, mai «bloccato in…».
   - **(5) A125** — non cambia i valori. Verifica nel piano che a 2,0 il titolo del foglio (600, colore pieno) e il corpo (400, smorzato) siano già distinti per peso e colore; se no, dillo.
6. **Misure con il font vero**, a 360 dp, it e de, con `expect` incondizionati: `BaRigaCoda` a 1,0 / 1,4 / 2,0 (nessuna parola spezzata); `BaRigaBloccata` a 1,0 / 1,2 / 1,3 / 2,0 (a 1,2 voce e data stanno ancora accanto al nome? dì il dato; da 1,3 voce sotto); foglio a 2,0. Dì cosa non hai potuto verificare.
7. **Glossario:** `docs/GLOSSARY.md` dopo il confronto riga per riga con `design/handoff/041/GLOSSARY.md` («Alla pari», «Principale + servizio»).
8. **Documenti dell'handoff:** in `aperte.md` chiudi A121–A125 (con le decisioni e i numeri misurati); `componenti.md`, `architettura.md`, README, `avvio.md`, `regole.md` (conteggi); `docs/tasks/README.md` (040d «Concluso», 041c «In corso»).
9. **Report** con la riga «Impatto sull'handoff».

## Do NOT

- Non toccare la revoca da dentro un DEN (A38), il richiamo col nome (A104), i pulsanti dell'avviso (A114), i nomi di Andrea (A115, A117) né i punti per il legale.
- Nessun altro valore di `tokens.dart`; nessun nuovo `_test.dart` (il guard conta 66 moduli); mai `warnIfMissed: false` (c'è il guard); nessun componente nuovo; nessun `Timer`.
- Non correggere a mano i documenti di design. **Difetto noto dello zip:** in `Fase 2 schermate` restano due righe «P. Morandi · bloccato in giugno» in mono 12 (nei due mock); il changelog parla di «bloccato in aprile», che è un'altra riga. Non normativo: copia com'è, annotalo nel report; lo correggerà Claude Design.

## Acceptance check

- [ ] `flutter analyze` pulito; `flutter test` verde, suite entro 65 s (riferimento `main` ≈48 s), **`expect` per file non in calo**; CI verde.
- [ ] `git diff main -- app/lib/design_system/tokens.dart` = solo il commento di `maxTitolo`.
- [ ] `BaRigaCoda` non usa più `Wrap` per l'uscita; `BaRigaBloccata` senza `Timer` e senza mono.
- [ ] Le coppie alla pari nel codice = le 13 del changelog (le altre non cambiate).

## Cosa restituire

Branch `task/041c-applicare-041` e `docs/reports/041c.md` (massimo 25 righe: cosa copiato e cosa no, i punti applicati, le misure, i test toccati con gli `expect`, i secondi, dove il design tace, le coppie divergenti, voci di glossario riportate, «Impatto sull'handoff»). **Push e pull request li faccio io.**
