# changelog 059 · lo stile Sipario dal login alla pagina prima della home

`tokens.dart` non è toccato. sha256 nel file dello zip: `5f1643da306b6782e33f5167fe670e3e11dffb1c907d5d7a64b2f8e85a0dbfee` (uguale a quello della 058).

Correzioni di Luca (30/12/2026, sul file): sfondo di A1 su tutte le schermate; tolto il punto d'aggancio «Continua con…»; bottoni secondari tutti a filetto, in colonna; tolte due frasi dall'avviso A7; il numero a 2,0 sta su una riga; logo sempre a 64 dp; anche l'email sta su una riga a 2,0.

Perimetro: A1–A7 (email, codice, «Prima di entrare», termini, nickname, «Vuoi poter parlare?», foglio numero · codice · consenso). **Non toccati:** splash A0, A8 (mail e pagina web d'invito), home, stanza, barra in basso, Temi/Lingue/Zona. Testi, ordine delle schermate e flusso sono quelli di `schermate-ingresso-e-profilo.md` (Code); le frasi di A3, A4, A6, A7 sono prese parola per parola dai documenti 013 e 037, che le contengono (in italiano).

File: `Ingresso 059.html` (tutti gli stati, 360 × 640 e 744 × 1133, testo 1,0 e 2,0; i fogli a 2,0 anche a fine scorrimento) e `screenshots/` (un'immagine per fotogramma, più un foglio di contatto per schermata e per dimensione: `foglio-A1-tel.png`, `foglio-A1-tab.png`, …). Il formato è `.html` come nei documenti 052–058.

## Il linguaggio comune

- **Fondo** `fondoApp`. **Lavaggio di tinta** in alto, la stessa su tutte le schermate, quella di A1 (indaco, grado 1,0 = `opacitaMax` .34 in alto, che sfuma); non porta nessuna informazione.
- **Logo C22** in alto a sinistra, sempre 64 dp, anche sul tablet. **Titolo** Bricolage Grotesque `titoloHero` (34) sulle pagine, `titoloScheda` (24) nel foglio; crescono fino a 1,6.
- **Chiara** gialla `azioneChiara` (una per schermata, T9). **Secondari** (Indietro, Non ora, Mandalo di nuovo): tutti uguali, a filetto neutro `filettoMarcato`, 48 dp, testo pieno, **in colonna** sotto la chiara (anche nel foglio A7). **Inattiva** (chiara e «Mandalo di nuovo» in attesa, «Continua» di A5 vuoto): filetto `filettoBase` e testo `testoInattivo`. Non c'è più la differenza visiva fra spenta e attiva (vedi «da chiarire»).
- **Frasi che pesano di più** (la prima di A3, la dichiarazione dei 18 anni di A4, «Se ascolti soltanto…» di A6): un filo bianco a sinistra (`border2`, `testoPrimo`) e il testo in `testoPrimo`; il resto in `testoSecondo`. Il peso non è un colore: è anche la riga e la taglia.
- **Campi**: etichetta in Plex Mono, riga sotto (`campoLinea`); in errore la riga diventa `erroreTesto` **e** compare il segno «!» con la frase. Il codice a sei caselle ha il bordo spesso nella casella in scrittura e in errore.
- **Movimento (Sipario).** Non si aggiungono transizioni di pagina (`PaginaProto`). Il lavaggio è lo stesso su tutte le schermate, quindi non si muove fra l'una e l'altra (`assestamento` serve se un giorno cambia); titolo e corpo di A1 salgono di 8 dp come oggi dallo splash (`scheda` 180 ms, `curvaScheda`); il foglio A7 sale con `foglio` 240 ms (`curvaFoglio`), il passo cambia senza animazione, solo il contenuto. «Riduci movimento»: tutte le durate 0, il lavaggio compare già nella tinta finale.
- **Misure.** Da 600 dp tutto sta nella colonna `BaLayout.colonna` (512 dp) al centro; il foglio ha la stessa colonna ed è alto al massimo 0,8 (telefono) o 0,62 (tablet) dello schermo (`foglioAltezzaTelefono/Tablet`). Se il corpo è più alto della schermata, la pagina scorre e le azioni restano in fondo (T11); a 360 × 640 e testo 2,0 succede a tutte le pagine tranne A2 «scaduto» e «scrittura» (le altezze sono nel `.html`).

## Schermata → cosa cambia → token usati → stati disegnati

| Schermata | Cosa cambia | Token usati | Stati disegnati |
|---|---|---|---|
| **A1 · Email** | Logo (64, come in tutte) e lavaggio indaco. Titolo Bricolage 34, campo a riga sotto, aiuto in secondo; la chiara «Ricevi il codice» in fondo. Il punto d'aggancio «Continua con…» non è disegnato (tolto su richiesta). | `fondoApp`, `BaLavaggioTokens`, `BaTintaTokens.mazzo`, `titoloHero`, `BaAccessoTokens.campoAltezza/campoLinea`, `azioneChiara` (+ ombra), `erroreTesto`, `BaSpazioTokens` | base · errore email «Questa email non sembra giusta…» (riga corallo + «!») |
| **A2 · Codice** | Titolo e frase «Mandato a…» in alto; sei caselle grandi (56 dp) senza scatola intorno; «Mandalo di nuovo» e «Indietro» sono secondari a filetto, in colonna sotto la chiara. Nell'attesa chiara e «Mandalo di nuovo» sono inattive e una frase lo dice, senza conto alla rovescia. | `BaAccessoTokens.codice*`, `BaCampoCodice`, `titoloHero`, `azioneChiara`, `testoInattivo`, `filettoBase`, `erroreTesto`, `erroreFiletto`, `erroreSegnoLato/Tratto` | scrittura · sbagliato · scaduto (caselle spente, chiara «Manda un nuovo codice») · nuovo invio con attesa |
| **A3 · Prima di entrare** | La prima frase è il cuore: più grande (20, peso 600), con il filo bianco; sotto una linea e le altre due, in secondo. Nessuna decorazione in più. | `titoloHero`, `testoPrimo/Secondo`, `filettoDivisorio`, `azioneChiara` | base (una chiara «Ho capito» · un secondario «Indietro»; non ha stati d'errore) |
| **A4 · Termini e privacy** | Le due righe «Leggi i termini», «Leggi l'informativa» sono righe a filetto sopra e sotto, spente, con «›»: si vede che non portano da nessuna parte. La dichiarazione dei 18 anni ha il filo bianco; la frase piccola chiude. | `BaRigaAzione` (stato inattivo), `testoInattivo`, `filettoDivisorio`, `azioneChiara` | base |
| **A5 · Nickname** | Un campo solo, grande, con l'aiuto sotto. «Continua» inattiva finché è vuoto; dopo il tocco e lo svuotamento: riga corallo, «!» e la frase. | `campoAltezza/campoLinea`, `testoInattivo`, `erroreTesto`, `azioneChiara` | scritto · vuoto (inattiva, senza messaggio) · A5 bis (vuoto dopo il tocco, con errore) |
| **A6 · Vuoi poter parlare?** | Pagina prima della home: stesso lavaggio e stesso logo delle altre. «Verifica il numero ora» chiara e «Non ora» a filetto neutro, stessa taglia: alla pari, senza colpa. Nessun «Indietro». Lavaggio indaco come tutte. | `azioneChiara`, `filettoMarcato`, `titoloHero`, `BaLavaggioTokens` | base |
| **A7 · Foglio numero · codice · consenso** | Il foglio di Sipario (`superficieFoglio`, raggio `BaFoglio` 24, velo `veloSipario`) con la maniglia: un solo foglio e quattro passi che cambiano dentro. Titolo `titoloScheda` 24; il corpo scorre, le azioni restano in fondo; «Indietro» (dal secondo passo) e «Non ora» a filetto, in colonna sotto la chiara. L'avviso tiene solo la prima frase e «Se ascolti soltanto, non registriamo niente.» (tolte «Mentre parli…» e «Nessuna conversazione…»). Il numero sta su una riga anche a 2,0 (il corpo del campo cresce fino a 1,55 e non oltre, perché ci stia). | `BaFoglio`, `veloSipario`, `superficieFoglio`, `titoloScheda`, `foglioAltezzaTelefono/Tablet`, `BaMovimentoTokens.foglio/curvaFoglio`, gli stessi del campo e del codice | avviso (da stanza, ridotto) · numero · numero vuoto («Scrivi il tuo numero di telefono.») · codice scrittura · sbagliato («…Controlla gli SMS…») · scaduto · nuovo invio con attesa · consenso «Acconsento e continuo» (da A6 e da Crea un DEN) · consenso «Acconsento e salgo» (da stanza, con «Salirai a microfono spento.») |

## Da chiarire

1. **Testi dei passi SMS «scaduto» e «attesa».** Code dice «gli stessi quattro stati di A2»; ho usato le frasi di A2 («Il codice è scaduto. Te ne mandiamo uno nuovo.», «Ne puoi chiedere un altro fra poco.»), con «Nuovo codice mandato al +39 ••• ••• 0000.». Se per gli SMS sono diverse, vanno scritte.
2. **«Leggi i termini» e «Leggi l'informativa».** Sono finte: le ho disegnate spente. Che cosa legge lo screen reader («non disponibile»?) e che cosa succede al tocco (niente?) non lo so. Quando i testi esisteranno, la riga diventa attiva senza cambiare forma.
3. **Titoli a 34 e non a 22.** Code scrive che i titoli di flusso oggi usano `stanza` (22) e che `titoloScheda` (24) è quello di Sipario. Ho scelto `titoloHero` (34) per le pagine, perché sono schermate piene con un'idea sola e il titolo è il loro segno. Se preferite 24 su tutte, si cambia una riga e nulla si sposta. Impostazioni resta a 24 nel task 060.
4. **Frasi tolte dall'avviso A7.** «Mentre parli, la tua voce si registra…» e «Nessuna conversazione si può riascoltare. La voce si cancella…» sono tolte come chiesto; sono testi legali di 013 P1: il legale lo sa? Se tornano, tornano com'erano.
5. **Stati che il prototipo non ha** (non li ho disegnati): rete assente, email già registrata, numero non valido oltre al campo vuoto, troppi tentativi. Servono? Se sì, servono anche i testi.
6. **A7 «avviso».** Si raggiunge solo dalla stanza («Vuoi salire sul palco?»): lo sfondo non è disegnato (la stanza non si tocca). Da A6 il foglio parte da «numero».
7. **Prefisso +39 fisso.** È così nel prototipo; per numeri di altri paesi non c'è un selettore. Previsto?
8. **«Indietro» di A2 e A3.** Il prototipo li ha; dove portano (A1 e A2) lo suppongo dalla pila, non da un testo.
9. **Secondari tutti uguali.** Ho unito «attiva» e «spenta» in un solo stile a filetto neutro, quindi «Non ora» di A6 (che era «attiva», alla pari) e «Indietro» (era «spenta») hanno lo stesso aspetto. Il prototipo e il glossario distinguono i tre gradi: va deciso se la distinzione resta nel codice.
10. **Punto d'aggancio «Continua con…».** Tolto dal disegno; Code lo considera un punto d'aggancio per A02: se serve ancora nel layout va detto.
11. **Il testo di A3 è un segnaposto** (lo approva il legale, come scrive il 013); l'ho disegnato com'è.

## Token proposti

Nessun token cambia per far funzionare le schermate. Per togliere i numeri dal disegno proporrei, in `BaAccessoTokens`:

| Nome | Valore | Dove |
|---|---|---|
| `logoIngresso` | 64 dp | logo di A1–A6 e dello sfondo di A7 |
| `lavaggioIngresso` | indaco, grado 1,0 (opacità `opacitaMax`), uguale su tutte | `PaginaProto` dell'ingresso |
| `ingressoAltezzaLavaggio` | 0,92 dell'altezza della pagina | lavaggio |

Le misure di spazio, raggio, bordo e movimento sono tutte già nei token.

## Cosa è cambiato nei documenti di sistema

`BA - decisioni consolidate`: nuova voce 5.AA (numero da assegnare dal registro del codice). `BA - Token` e `BA - Inventario componenti`: nessun cambio (nessun token e nessun componente nuovo). Copie di lettura in `copie-di-lettura-md-059`.
