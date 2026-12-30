# 059r · L'elenco delle schermate d'ingresso e del profilo (per Claude Code)

**Data:** 30/12/2026 · **Da:** Luca · **Branch:** `task/059r-schermate` da `main` · **Solo lettura del codice:** si scrive **un documento**, nessuna riga di `app/` cambia · **Decisioni:** non ne prendi

## Perché
Chiederò a Design di portare lo stile «Sipario» (home, stanza, splash, barra) alle schermate che ne mancano: **059** dal login alla pagina prima della home, **060** la sezione «Io». Design non vede il prototipo: gli serve l'elenco vero di cosa c'è, schermata per schermata.

## Regole
**Prima il piano, poi il mio OK.** Un commit per punto; il brief è il primo commit in `docs/tasks/`. **Non fai push, nemmeno se scrivo «fai il push»: lo faccio io.** `tokens.dart` e `Import/` non si toccano. Nessuna modifica a codice e test.

## Cosa scrivere: `docs/handoff/schermate-ingresso-e-profilo.md`
Due sezioni, con una tabella ciascuna.
- **A · Dal login alla pagina prima della home:** ogni schermata e ogni **stato** che il prototipo ha (errore, attesa, codice sbagliato, primo avvio, conferma…), nell'ordine in cui le incontra chi apre l'app.
- **B · La sezione «Io»:** la pagina Io, le Impostazioni, Account e controlli, Autorizzazioni (con la revoca), i fogli collegati e i loro stati (compreso l'account chiuso).

Per ogni riga: **nome della schermata** (come lo dice il codice e come lo dice l'utente), **file** in `app/lib/` (prototipo e componenti del design system), **come ci si arriva** (i tocchi, il codice di login `123456`, gli interruttori dello strumento), **cosa mostra oggi** (titoli, componenti `Ba…`, quante azioni chiare e filetti), **se ha già qualcosa di Sipario** (logo, titolo `titoloScheda`, fondo, movimento) **e cosa no**, il **documento di Design** che l'ha disegnata (013, 027, 037…) o «nessuno», e se sta nella **galleria**.
In fondo: l'elenco dei **componenti condivisi** da queste schermate, e le **schermate fuori dai due perimetri** che incontri (così non si perdono).

## Chiusura
`docs/reports/059r.md` (≤ 12 righe), `elenco-file`, `codice.diff` su `main...HEAD`. L'ultimo commit tocca solo `docs/handoff/avvio.md` **solo se cambia qualcosa che vi sta scritto**; se no, nessun ultimo commit. Il documento lo allegherò ai brief per Design.
