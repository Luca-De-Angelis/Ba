# Task 049c — Applicare 048 e 049: «Sali sul palco» chiara nella stanza, i blocchi di Fase 2, le voci di Andrea

**Per:** Claude Code · **Branch:** `task/049c-applicare-048-049` da `main` · **Lingua:** italiano · **Prima il piano**, poi aspetta il mio ok.

## Contesto

Dopo la 047c, Design ha consegnato 048 (decisioni e note riscritte) e 049 (due correzioni). Lo zip da usare è uno solo: `Progetto_049_completo.zip` (048 con sopra le modifiche del 049; i file del 049 sono identici per hash a quelli consegnati). Va in `Import/` (non si committa). Regole nuove, decise da Luca:

1. **«Sali sul palco» nella barra della stanza da ascoltatore è sempre `chiara`.** Design l'ha corretto in 030 I6, 031 N7, 039 A3, A4, N1, N2.
2. **Blocchi in pagina di Fase 2** (non fogli): principale `chiara` + secondaria `spenta`, mai alla pari. «La linea è caduta»: «Riprova adesso» chiara, «Esci dalla stanza» spenta. «Microfono negato»: «Apri le impostazioni» chiara, «Resto ad ascoltare» spenta.
3. **A141:** un solo avviso, due forme. Espansa (N1, N3, N5): «Entra» chiara + uscita. Compatta, schermo bloccato (K3): **nessun pulsante**; i pulsanti stanno solo nella forma espansa.

## Da fare

1. **Piano (nessuna modifica):** per ogni punto, dove sta nel codice e con quale variante. In particolare: le barre della stanza con «Sali sul palco»; se i blocchi di Fase 2 esistono e come; se K3 ha pulsanti. Tabella delle coppie da cambiare.
2. **Design:** confronta per hash e copia solo i file cambiati, in un commit tuo: `design/handoff/` (015, 030, 031, 037, 039, `039/testi.md`, `040/testi.md`, nuove `048/` e `049/`), i 4 `design/system/*.dc.html` e le 4 copie `.md` (nello zip stanno in `copie-di-lettura-md-048/`, già aggiornate dal 049: vanno in `design/system/md/`). Non cancellare niente.
3. **Codice**, un commit per punto, solo se il piano mostra una differenza. Se K3 nel codice ha pulsanti, non toglierli: segnalalo nel piano.
4. **Test:** adegua le attese; gli `expect` per file non scendono; stesse regole delle ultime task (suite ≤ 65 s sulla mia macchina, niente nuovi `_test.dart`).
5. **Documenti:** `regole.md` (BaRegole 1: stanza e blocchi di Fase 2), GLOSSARY («Blocco in pagina», l'avviso in due forme), `coppie-fogli.md` se serve, `avvio.md`. In `aperte.md` chiudi **A141, A143, A145**.
6. **Risposta di Andrea (11 dicembre):** «1. Dovevi esserci!: confermo che è solo un claim. 2. Attesa Den vuoto: confermo che non c'è un turno […] sarà sempre un avviso a una persona. Per il resto quadra tutto, confermo.» Segna come «risposta ricevuta (11/12/2026)» le voci che coincidono con: tetto delle code (10–20, partenza 15), attesa su DEN vuoto senza turno, «ignorare» (30 s o avviso chiuso), DEN privati solo invitati, «Dovevi esserci!» solo claim. **A38** resta aperta: aggiungi che decide lo sviluppo in base alla complessità tecnica. **I nomi** (A115, A117 e il nome «attesa») restano aperti: aspettiamo la lista di Andrea. Se una voce non corrisponde con chiarezza, non chiuderla e dimmelo.
7. **Decisione:** aggiungi **D-063** (11/12/2026, Luca, task 048–049): «Sali sul palco» chiara nella stanza; blocchi in pagina di Fase 2 chiara + spenta; avviso in due forme con K3 senza pulsanti. Non toccare D-060.

## Da non fare

- Non toccare `tokens.dart`, i testi dell'app, la revoca invertita, né le altre coppie. Non decidere: se un caso è ambiguo, chiedi.
- Niente push.

## Consegna

Elenco-file, report `docs/reports/049c.md` e `codice.diff`, come per la 047c.
