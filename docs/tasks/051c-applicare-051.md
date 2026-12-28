# 051c · Applicare il 051 nel codice (per Claude Code)

**Data:** 28/12/2026 · **Da:** Luca · **Branch:** `task/051c-allinea-sipario` da `main` · **Prima il piano, poi il mio OK**

## Cosa si fa
Design ha allineato i documenti al codice del 050c e ha chiuso i punti lasciati aperti. Qui si portano nel codice i punti che differiscono. **`tokens.dart` non si tocca** (l'eccezione D-064 vale solo per il 050c): se serve un token nuovo, fermati e dimmelo nel piano.

## Documenti di design
Consegna `BA-051.zip` (in `Import/`, non si committa). Copia **per hash, solo ciò che cambia**; non cancellare nulla (lo zip non contiene i vecchi screenshot). Cambiano: `design/system/` (Token, Inventario componenti, decisioni consolidate, Fase 2 schermate), `031` e `039`, `handoff/050/` (pagina, `changelog_050.md`, copia md), le copie md 051 e `handoff/051/`. `tokens.dart` dello zip ha lo stesso sha256 della repo (`371b17c5…84e3`): non va copiato. **Non copiare** `handoff/050/Personalita 050.dc.html`, `changelog.md` e `support.js`: sono la versione vecchia (tre direzioni, hash vecchio) e Design non li ha dichiarati. Dimmi se li hai trovati. Un commit.

## Codice
1. **Galleria:** una pagina per i sei componenti nuovi del 050c (barra in basso, icone, logo, scheda DEN, punto «in corso», arrivo avviso). Era nel piano del 050c e non è stata fatta.
2. **Titoli:** impostazioni in `titoloScheda` (Bricolage 24), fogli in `titoloSchedaPiccola` (22). Le righe restano Instrument Sans 600 a 17. Dimmi cosa cambia davvero nel codice.
3. **Movimento (A151):** salire sul palco = assestamento 320 ms, barra con scheda 180 ms; microfono = glifo 140 ms; filtro = ricompattamento 200 ms; scorrimento = nessuna durata nostra. Solo durate già nei token, senza `Timer`.
4. **«Riduci movimento»:** per Design tutte le durate diventano **0**. Il codice oggi ha 120 ms di dissolvenza (arrivo avviso, pillola): portale a 0 e tieni fermo il punto «in corso». Se questa scelta richiede una decisione, registrala dopo D-064.
5. **Palco a testo grande:** il compatto dura da 1,6 a 2,0 (titolo fino a 48, blob da 72 su quattro colonne, riga meta a capo, tre azioni impilate alte almeno 64 dp e ancorate; scorrono i blob, non le azioni). Confrontalo con quello che c'è e adegualo, con un test a 2,0 senza overflow.
6. **Docs:** chiudi A151 in `aperte.md` solo per ciò che è fatto; aggiorna `componenti.md`, `prototipo.md`, `regole.md`.

## Nel piano dimmi
Cosa cambia nei test e come tieni i `expect`; dove il compatto attuale differisce da quello di Design; se la galleria richiede altro oltre alle pagine.

## Regole di sempre
Un commit per punto, nessun push. Suite ≤65 s (2ª/3ª corsa), base **1254 + 1** (può salire), **0** «would not hit test», 66 moduli, nessun nuovo `_test.dart`, mai `warnIfMissed: false`, `analyze` pulito. Alla fine: `docs/reports/051c.md`, `codice.diff` ed `elenco-file` **su tutta la branch** (`main...HEAD`, il 050c li aveva incompleti), ultimo commit solo `avvio.md`.
