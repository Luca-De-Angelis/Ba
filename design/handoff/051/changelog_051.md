# Task 051 · Allineare i documenti di design al codice Sipario

Data: 28/12/2026 · Direzione Sipario (D-064) · Solo design, nessun codice Flutter.

## Verifica di `tokens.dart`

`design/system/tokens.dart` è il file della branch `task/050c-sipario`, copiato così com'è e **non modificato da me**. L'hash è stato calcolato sul file dentro lo zip:

`sha256 371b17c58ca982ab9166d63eaa5e2af182735ce5e8a0daaf51652549da0884e3`

Differenze rispetto al 049 (sei voci): `azioneChiara` e `azioneChiaraPiena` (#FCD34D pieno), titoli (T5), `den/lavaggio`, `azione/chiara-ombra`, `focusAnello` (avorio #F4EFE8).

## Che cosa è cambiato, file per file

| File | Punti modificati |
| --- | --- |
| `design/system/BA - Token.dc.html` | Nota in testa con il task e l'hash. T2: riga `den/lavaggio`. T3: `azione/chiara` = #FCD34D pieno (giallo300), riga `azione/chiara-ombra`, nota su `attiva-fondo`. T5: tre famiglie (Bricolage Grotesque OFL 1.1, variabile, 700), cinque stili titolo (home 40, stanza 36, hero 34, scheda 24, scheda piccola 22), interlinea 1,05 e tracking -0,03 em. T6 ter: `mic-spento-io`, `parola-tacca`, `ascolto-tutti` su giallo300. T7 bis: `focus/anello` avorio. T8: nota sul movimento (proposta). Palette: righe `giallo300` e `avorio`. I valori non sono più una proposta: sono applicati. |
| `design/system/BA - Inventario componenti.dc.html` | Nuova sezione «C4 bis Sipario» con `BaBarraNavigazione`, `BaIcona`, `BaLogo`, `BaSchedaDen`, `BaPuntoInCorso`, `BaArrivoAvviso`. Conteggio C0 aggiornato (39 widget). Riga `BaPillola` estesa. |
| `design/system/BA - decisioni consolidate.dc.html` | Nuova sezione 5.T: D-064 (un solo giallo, titoli Bricolage, lavaggio, focus avorio, token toccati per eccezione), decisioni sulla home (A147, A148), «Di chi segui» come **decisione di prodotto aperta** (A146), elenco A146–A153. |
| `design/system/BA - Fase 2 schermate.dc.html` | Avviso in testa. Le 6 pillole chiare e i due blocchi di 5f (Apri le impostazioni, Riprova adesso) passano a #FCD34D pieno con luce leggera. Le 7 intestazioni di stanza (5c, 5f e le due viste vicine) usano Bricolage 700 a 36 e l'icona davanti al marcatore. 5b segnato come superato dalla home Sipario. |
| `design/handoff/031/Scoperta 031.dc.html` | H1 sostituita dalla home Sipario (iframe su `home-h1-375.html` e `home-h1-744.html`): barra di sole icone, Cerca non disponibile, Persone → Aggiungi persone, Io → Impostazioni, nessuna riga in fondo, nessun titolo «DEN». Pillole chiare e disco `micSpentoIo` in giallo. H2–H5 restano. |
| `design/handoff/039/Code e attesa 039.dc.html` | N1 (isola) e N3 (Android): «Entra» giallo pieno, titolo in Bricolage 700, icona ed etichetta BA gialle. Testi invariati. Nota sull'arrivo a 320 ms. |
| `design/handoff/050/*` | Riallineato a «Riprovo io fra 8 secondi» (pagina, changelog, copia md). La pagina su claude.ai è stata aggiornata allo stesso modo. |
| `design/handoff/051/GLOSSARY.md` | Nuovi: «Barra in basso», «In primo piano», «Di chi segui» (aperto), «Logo C22», «Torna in stanza» (confermato). «Persone» rimanda a «Aggiungi persone». |
| `design/handoff/051/Sipario 051.html` | Palco a 2,0, decisioni sul movimento, proposta titoli. |

## Risposte ai punti del brief

1. **Documenti allineati**: sì, tutti quelli elencati, tranne il glossario che è un file nuovo (049 resta com'è).
2. **Come è stato deciso**: barra a sole icone; Cerca non disponibile (A147); Persone → «Aggiungi persone», Io → impostazioni, nessun profilo (A148); niente righe in fondo; niente titolo «DEN»; «Torna in stanza» confermato (nel codice nessuna azione lo usa ancora).
3. **«Riprovo io fra 8 secondi»** resta, come in Fase 2 5f. Riallineati la pagina 050, il suo changelog, la copia md e l'artefatto.
4. **Testo al 200%**: ho disegnato il palco a 2,0 in due layout. **Voglio il compatto**, già da 1,6: titolo fino a 48, blob da 72 su quattro colonne, riga meta a capo, tre azioni impilate alte almeno 64 dp e ancorate; scorrono i blob, non le azioni. Il layout pieno sfora di 99 pt.
5. **Movimento (A151)**, tutto con token già presenti: salire sul palco = assestamento 320 ms (barra con scheda 180 ms); microfono = glifo 140 ms; filtro = ricompattamento 200 ms; scorrimento = nessuna durata nostra. Con «riduci movimento» tutto a 0.
6. **Titoli**: impostazioni = `titoloScheda` (Bricolage 24); fogli = `titoloSchedaPiccola` (Bricolage 22); righe restano Instrument Sans 600 a 17. Nel codice cambia solo il carattere di due stili.
7. **Logo e font**: serve ancora il file originale del logo (A149). Bricolage Grotesque è OFL 1.1, verificato nel codice (A150).

## Da sapere

- **Anello del focus e anello della voce**: `focusAnello` (#F4EFE8) e l'anello della voce (pietra50 #F5F1EC) differiscono di una sola unità di colore. Li distinguono solo forma e movimento (doppio / singolo, aderente / staccato di 3 pt, fermo / in movimento). L'ho scritto in Token T7 bis.
- **Tratto di `BaIcona`**: nel design 2,25; nel codice `BaGlifoTokens.tratto` = 2. Vale il codice; nei documenti l'ho segnalato.
- **Documenti che mantengono ancora la chiara color sabbia** (non toccati, fuori perimetro del 051): 001, 002, 004, 013, 014, 015, 027, 030, 036, 037, 040–044, 047 e lo storico «Stanza DEN» (Fase 1, non si tocca). Posso fare un passaggio a parte con lo stesso criterio.
- **Frame fuori scala**: la home in 031 H1 usa 375 dp (il codice) invece di 360; le altre schermate del 031 restano a 360.
- **Copie md**: in `copie-di-lettura-md-051` sono rigenerate da zero dai documenti (testo e tabelle, senza stili); le copie del 048 restano per confronto.
