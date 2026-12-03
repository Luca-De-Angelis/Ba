# Task 039e — I due componenti mancanti dell'autorizzazione: `BaPaginaAutorizzazioni` e `BaConfermaRevoca`

3 dicembre 2026 · chat di orchestrazione · per Claude Code

## Context

Il 037 (D-056, D-058) mette nell'Inventario due componenti che nel design system **non esistono**: `BaPaginaAutorizzazioni` (V2, V3) e `BaConfermaRevoca` (R1, D1, D3). Il prototipo (037c) li compone a mano in `lib/prototipo/pagine_autorizzazioni.dart` (`PaginaAutorizzazioni`, `PaginaRevoca`, `apriRevocaDaDentro`) con pezzi del design system: è il debito dell'handoff **A46** in `docs/handoff/aperte.md`. In più, la galleria e i test dei componenti conservano frasi vecchie come dati di prova («Torna all'ascolto» in `BaRigaImpostazione.azione`, «diventare partecipante» nei passi), che il 037 ha tolto. Partenza: `main` aggiornato (PR #44). Fonti: `design/handoff/037/` (`Autorizzazioni 037.dc.html`, schermate V2–V3, R1, D1, D3; screenshot con e senza autorizzazione a 360 e 744, tedesco a testo 2,0), `design/system/md/inventario-componenti.md` (le due righe), `tokens.dart` (`BaAutorizzazioniTokens`, già nel codice), `docs/handoff/componenti.md`.

## Do

1. **Branch** `task/039e-componenti-autorizzazioni`, da `main`. In Plan mode: proponi l'**API** dei due componenti, dì cosa del prototipo passa ai componenti e cosa resta, e segnala dove il design tace (l'Inventario cita `BaRigaImpostazione · azioneLinea`, il prototipo usa `BaPillola` «attiva» per la revoca: dì cosa c'è nel codice e cosa scegli).
2. **`BaPaginaAutorizzazioni`**: il corpo della pagina: riepilogo (autorizzazione a parlare, data, numero in parte nascosto) con e senza autorizzazione, le frasi, «Revoca» a filetto (mai la pillola chiara: `revocaConFiletto`); senza autorizzazione una frase e **nessun tasto**, mai un invito a darla qui.
3. **`BaConfermaRevoca`**: **un solo passo** di conferma (`revocaPassiDiConferma`, con `assert`), «Revoca l'autorizzazione» a filetto e «Non ora» alla pari; il contenuto serve la pagina (R1) e il foglio (D1, D3, sopra `BaFoglio.richiesta`). La frase in più della revoca da dentro un DEN **arriva dal chiamante**: il componente non sceglie A o B (A38 è di Andrea).
4. **Regole dei componenti**: testi e callback dal chiamante, **nessuna traduzione importata**, niente `StatoProto`, niente Material o Cupertino, niente `Timer`, valori solo da `tokens.dart`; area minima 44 ed etichette per lo screen reader.
5. **Il prototipo** compone i due componenti al posto del codice a mano: stessi percorsi (37 e seguenti), stessi testi, stesso comportamento; i test `prototipo_*` restano verdi.
6. **Frasi vecchie**: togli «Torna all'ascolto», «diventare partecipante» e «ascoltatore a partecipante» da galleria e test come dati di prova, con frasi neutre del 037; ogni test toccato conserva i suoi `expect`.
7. **Galleria**: sezione «Autorizzazioni» con i due componenti (con e senza autorizzazione; conferma come pagina e come foglio; da dentro con una frase di prova per A e una per B), a 360 e 744.
8. **Test**: piccoli, in `app/test/moduli/` e nei loro gruppi (regola 038d; se aggiungi moduli, aggiorna il numero nel test guardia di `documentazione_test.dart`); `toccaIlBersaglio` per i tocchi. Misura con il **font vero** a 360 dp, testo 1,0 / 1,3 / 2,0, it e de, in `moduli/misure_font_vero.dart`: le stringhe da `Autorizzazioni 037.dc.html`, non inventate, e `expect` incondizionati (il layout misurato, senza `if`).
9. **Documenti**: `componenti.md` (due righe: file, test), `architettura.md` e README dell'handoff (i conteggi), `schermate.md` e `prototipo.md` se cambiano, `aperte.md` (A46 chiusa; A38 resta aperta), `avvio.md` e `regole.md` (numero di test), elenco dei task (039d «Concluso», 039e «In corso»), report.

## Do NOT

- Non decidere A o B della revoca da dentro un DEN, né il numero di passi di conferma, né i testi sui dati (legale: nessun testo promette la cancellazione). Non toccare `tokens.dart`.
- Nessun nuovo file `_test.dart`; nessun `expect` tolto o indebolito; mai `warnIfMissed: false`.
- Non cambiare il filetto delle azioni (A78 è aperta: la decide il consolidamento 4) né altre schermate.

## Acceptance check

- [ ] `flutter analyze` pulito; `flutter test` verde, suite entro 65 s (riferimento: 34 s sulla macchina di Luca), **`expect` per file non in calo**; CI verde.
- [ ] `grep -rn "Torna all.ascolto\|diventare partecipante\|a partecipante" app/` vuoto (salvo un test che verifichi l'assenza).
- [ ] I due componenti non importano `l10n` né `prototipo`; `git diff main -- app/lib/design_system/tokens.dart` vuoto.
- [ ] Confronto con gli screenshot del 037 (360, 744, tedesco a 2,0); dì cosa non hai potuto verificare (l'aspetto vero).

## Cosa restituire

Branch `task/039e-componenti-autorizzazioni` e `docs/reports/039e.md` (massimo 25 righe: l'API, cosa è passato dal prototipo, i test toccati con gli `expect` per file, i secondi, le misure del font vero, i punti dove il design tace e la riga «Impatto sull'handoff»). **Push e pull request li faccio io.**
