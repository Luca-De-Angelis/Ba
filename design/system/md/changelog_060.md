# changelog 060 · lo stile Sipario nella sezione «Io»

`tokens.dart` non è toccato. sha256 nel file dello zip: `5f1643da306b6782e33f5167fe670e3e11dffb1c907d5d7a64b2f8e85a0dbfee` (uguale a quello del 059).

Correzioni di Luca (30/12/2026, sul file; ultima: in «Esci da BA» il secondario è «Esci da BA» e la chiara è «Non ora»): logo a 64 dp come all'ingresso; interruttore senza etichetta e con lo stato acceso in giallo, come nel resto del sistema (anche segno e cerchio delle scelte); «Dario V.» su una riga; tolte le frasi di B5 e di B9; meno spazio sotto il titolo di B9; «Indietro» di B9 «con autorizzazione» è la chiara (negli altri due stati di B9 resta secondario). Nei fogli tolte le frasi finali di F1 («Si spegne con un tocco…»), F3 («Se cambi idea…»), F4 («Nessuno la vede…») e di F6 («Quello che hai già detto…», in A e in B).

Perimetro (sezione B di Code): Impostazioni (B1), Chi può trovarmi (B2), Persone bloccate (B3), Chi puoi avvisare (B4), Chi può avvisarti (B5), Temi e Lingue dei DEN (B7), Zona abituale (B8), Privacy e autorizzazioni (B9), Revoca (B10), l'account chiuso, sospeso e in revisione (B11), i fogli F1–F6, più «Esci da BA» (nuovo). **Non toccati:** lo schermo bloccato (B12, superficie di sistema), l'ingresso A0–A8, home, stanza, splash, barra in basso (nelle Impostazioni è disegnata com'è nella home). B6 (Richiamo) non è una pagina: è la riga di B1 con l'interruttore.

File: `design/handoff/060/Io 060.html` (tutti gli stati a 360 × 640 e 744 × 1133, testo 1,0 e 2,0; B1 e i fogli a inizio e a fine scorrimento) e `screenshots/` (140 fotogrammi e un foglio di contatto per schermata e per dimensione: `foglio-B1-tel.png`, `foglio-B1-tab.png`, …). Il formato è `.html`, come nel 059. I testi sono presi, parola per parola, dai documenti 001, 027, 030, 031, 037, 041 e 053; dove non esistevano, sono segnati sotto come proposta.

## Il linguaggio, più sobrio dell'ingresso

- Lo stesso del 059 (fondo `fondoApp`, lavaggio indaco, giallo solo sulla chiara, secondari a filetto neutro `filettoMarcato` in colonna, caso «inattiva» a filetto spento), **con meno**: lavaggio a grado 0,4 (opacità circa .17) e non 1,0; logo a 64 dp come all'ingresso; titolo `titoloScheda` (24, Bricolage) su **tutte** le pagine, anche B2 e B8 (prima 22); nessun colore oltre al giallo (della chiara e dello stato acceso/scelto, come nelle icone dei temi del 053) e al corallo degli errori.
- **Liste.** Una colonna, senza scatole: etichetta 16 in `testoPrimo`, frase di aiuto 14 in `testoSecondo`, valore a destra, filetto `filettoDivisorio` fra le righe. I raggruppamenti sono fatti **solo con lo spazio** (24 dp fra un gruppo e l'altro, nessun titolo di sezione perché sarebbero testi nuovi): Lingua · Microfono / Chi può trovarmi · Disponibile / Avvisi · Temi · Lingue / Posizione · Zona / Richiamo / Persone bloccate / Parlare · Privacy / Esci. L'ordine delle righe è quello di Code.
- **Righe ferme** («Parlare», «Esci da BA») in `testoSecondo`: non sono azioni.
- **Interruttore:** un solo disegno, **senza etichetta**: spento = filetto e pallino a sinistra; acceso = pista piena gialla (`azioneChiara`) e pallino scuro a destra. Lo stato non è solo colore: cambiano posizione del pallino e riempimento.
- **Scelta** (Chi può trovarmi, zona, temi, lingue): selezionata = bordo spesso giallo e cerchio pieno; nelle liste di temi, lingue e zone la spunta gialla e la parola «Scelto» / «Scelta». Mai solo colore.
- **Persone:** la sagoma irregolare di `BaSagomaTokens` (44 dp) con le iniziali e la tinta del mazzo.
- **Azioni delicate** (D-056): «Revoca» e «Revoca l'autorizzazione» sono sempre a filetto (in B9 «con autorizzazione» la chiara è «Indietro»); nelle conferme la chiara è **«Non ora»**, come già deciso (047). Nessuna chiara in Impostazioni (la sola chiara sulla pagina è il «+» della barra, che non si tocca).
- **Movimento.** Nessuna transizione di pagina. I fogli salgono con `foglio` 240 ms e `curvaFoglio`, l'interruttore cambia con `glifo` 140 ms, il segno di spunta compare con `glifo`. «Riduci movimento»: tutte le durate 0 (D-066). Nessun timer.
- **Misure.** Da 600 dp la colonna è `BaLayout.colonna` (512 dp) al centro, come nel 059. Il foglio ha altezza massima 0,8 (telefono) e 0,62 (tablet). Le pagine, a 360 × 640 e testo 2,0, si allungano e scorrono (restano a 640: B1 e i fogli, che hanno il loro scorrimento).

## Schermata → cosa cambia → token usati → stati disegnati

| Schermata | Cosa cambia | Token usati | Stati disegnati |
|---|---|---|---|
| **B1 · Impostazioni** | Titolo Bricolage 24 con il logo (64) sopra; la lista di 13 righe (15 con il richiamo) in otto gruppi separati dallo spazio; i valori a destra, le frasi sotto; le due segnalazioni («!» e frase) con l'azione a filetto sotto la riga a cui appartengono, non accanto all'interruttore (a 2,0 non c'è abbastanza larghezza). In fondo «Indietro» a filetto e la barra in basso com'è. | `fondoApp`, `BaLavaggioTokens`, `titoloScheda`, `BaRigaImpostazione` (valore, freccia, interruttore, negata), `azioneChiara` (interruttore acceso), `filettoDivisorio`, `testoPrimo/Secondo/Terzo`, `erroreTesto`, `erroreSegnoLato/Tratto`, `BaSpazioTokens`, `BaMovimentoTokens.glifo` | senza autorizzazione, tutto spento · con autorizzazione, tutto acceso (richiamo con le sue due righe) · segnalazioni: microfono negato con «Apri», avvisi spenti dal telefono con «Apri le impostazioni del telefono», «Nessuno» con «Disponibile» acceso |
| **B2 · Chi può trovarmi** | Titolo da 22 a `titoloScheda`. Tre scelte a scatola con la conseguenza scritta (bordo spesso e cerchio pieno per la scelta). «Salva» chiara, «Non ora» a filetto. | `BaCreazioneTokens.scelta*`, `azioneChiara`, `filettoMarcato` | base («Chi conosco» scelto) |
| **B3 · Persone bloccate** | Nota in `testoSecondo`, marcatore «bloccate da te» in Plex Mono, righe con sagoma, nome (sempre su una riga: a testo grande «Sblocca» scende sotto), data approssimata e «Sblocca» a filetto piccolo. «Sblocco fatto» sostituisce il tasto con ✓ e testo. | `BaSagomaTokens`, `BaTintaTokens.mazzo`, `BaRigaBloccata`, `testoSecondo` | bloccate · sblocco fatto · vuota |
| **B4 · Chi puoi avvisare** | Frase, poi una riga per persona con l'interruttore parlato. | come B1 + sagome | tutte spente · nessuna persona |
| **B5 · Chi può avvisarti** | Come B4, senza la frase iniziale (tolta); resta la nota finale. | come B4 | base (una acceso, una spento) |
| **B7 · Temi · Lingue dei DEN** | Righe a tutta larghezza con l'icona del tema (053, 24 dp) e, se scelto, spunta e «Scelto». **Lingue dei DEN è nuova**: stessa pagina di Temi, senza icone. «Chiudi» a filetto. | icone 053, `filettoDivisorio`, `testoPrimo`, `BaChipScelta` (stato scelto) | Temi (otto, Musica e Cucina scelti) · Lingue (Italiano scelto) |
| **B8 · Zona abituale** | Titolo da 22 a `titoloScheda`; campo a riga sotto, tre zone a riga con «Scelta». | `campoLinea`, `campoAltezza`, `BaChipScelta` | base (ricerca «mil», Milano nord scelta) |
| **B9 · Privacy e autorizzazioni** | Marcatore in Plex Mono sopra il titolo; la riga «Autorizzazione a parlare» con il riepilogo, subito sotto il titolo (le due frasi «Se ascolti soltanto…» e «La registrazione e la trascrizione…» sono tolte); «Indietro» **chiara** e «Revoca» a filetto sotto (solo nello stato «con autorizzazione»: negli altri due «Indietro» è secondario, a filetto); la revoca resta a filetto (D-056). | `titoloScheda`, `filettoMarcato`, `testoPrimo/Secondo` | con autorizzazione · senza (nessun tasto) · dopo la revoca (frase ferma) |
| **B10 · Revoca** | Due frasi e una piccola; «Non ora» chiara, «Revoca l'autorizzazione» a filetto (gerarchia invertita come da 047). | `azioneChiara`, `filettoMarcato` | base |
| **B11 · Account chiuso / sospeso / in revisione** | Titolo Bricolage (da 28 a `titoloScheda` 24, vedi «da chiarire»), logo piccolo, lavaggio basso; il corpo centrato; una sola chiara «Richiedi revisione» (D-049). In revisione l'azione diventa «Richiesta inviata», inattiva, a filetto spento. Nessun «Esci». | `azioneChiara`, `testoInattivo`, `filettoBase` | chiuso · sospeso (con «Potrai rientrare il 21 novembre alle 21:40.») · revisione richiesta |
| **F1 · Essere disponibile a chiacchierare** | Foglio di Sipario: «Accendi» chiara, «Non ora» a filetto. | `BaFoglio`, `veloSipario`, `superficieFoglio`, `titoloScheda` | base (sopra Impostazioni) |
| **F2 · Avvisi sui DEN, permesso** | «Consenti gli avvisi» chiara, «Non ora» a filetto (alla pari). | come F1 | base |
| **F3 · Avvisi spenti** | Frase di rassicurazione, «Apri le impostazioni del telefono» chiara, «Chiudi». | come F1 | base |
| **F4 · I DEN vicino a te** | «Usa la posizione» chiara, «Non ora» a filetto. | come F1 | base |
| **F5 · Avvisare Marta?** | «Avvisa Marta» chiara, «Non ora» a filetto. | come F1 | base |
| **F6 · Revoca da dentro un DEN** | Foglio con «Non ora» chiara e «Revoca l'autorizzazione» a filetto; sfondo neutro (la stanza non si tocca). | come F1 | variante A («scendi dal palco, resti in ascolto») · variante B («uscirai da questo DEN») |
| **Esci da BA · conferma (nuovo)** | Un foglio di conferma, proposta: «Uscire da BA?» con una frase, «Non ora» chiara, «Esci da BA» a filetto (come le altre conferme delicate). Porta ad A1. | come F1 | base |

## Da chiarire

1. **A178 («Salirai a microfono spento.»).** Mi basta l'ultimo passo (il consenso): è il passo che precede il gesto di salire e lo dice subito prima del tasto «Acconsento e salgo». L'avviso non deve dirlo. Una cosa però resta scoperta: **chi ha già l'autorizzazione e sale non vede nessun foglio**, quindi nessuna frase dice «a microfono spento» prima di entrare. Se la riga tolta nel 058 dalla stanza deve comparire da qualche parte per loro, va deciso dove (non l'ho disegnato).
2. **I tre gradi dei secondari.** Nel 060 mi bastano **due**: la chiara e il filetto neutro. Le azioni delicate non hanno bisogno di un terzo aspetto: si riconoscono dalla posizione (sotto la chiara) e dall'inversione già decisa (la chiara è «Non ora»). Quindi la distinzione «spenta/attiva» nel codice può cadere, anche per l'ingresso. Se serve distinguere «Revoca» da «Indietro» a vista, si può dare a «Revoca» il bordo `erroreFiletto` (non l'ho fatto: è colore, e io qui lo tengo per gli errori).
3. **Nota di «Persone bloccate».** Code scrive «Non le senti in nessun DEN…»; il 041 dice «Chi blocchi non ti trova e non ti invita. Puoi sbloccare quando vuoi.». Ho usato il 041. Quale vale?
4. **Stato vuoto di «Chi puoi avvisare».** Il testo non esiste nei documenti; ho messo «nessuna persona» (come l'ha scritto Code), in minuscolo. Serve il testo vero.
5. **«Lingue dei DEN» (nuova).** Frase **proposta**: «Scegli le lingue dei DEN per cui vuoi un avviso.», poi «Le scelte valgono subito.». Le lingue sono quelle di prova (italiano, inglese, tedesco). Il nome «Lingue dei DEN» è del prototipo.
6. **«Esci da BA» (nuovo).** Proposta: **c'è una conferma** (foglio «Uscire da BA?», frase «Torni alla pagina dell'email. Per rientrare ti mandiamo un nuovo codice.») e si va ad A1. I testi sono miei. Senza conferma, la riga porta direttamente ad A1: dice qual è la strada giusta.
7. **Riga «Lingua».** Disegnata ferma (valore a destra, nessuna freccia, nessun interruttore, in `testoPrimo` come le altre righe di valore): è di sola lettura. Il selettore non esiste e non l'ho inventato. Se la riga deve sembrare meno cliccabile (testo secondario), è un cambio di una riga.
8. **Titolo di B11 a 24.** Il 28 di `titoloSchermata` non è Bricolage e non esiste nella famiglia di Sipario; ho usato `titoloScheda` (24). Se queste schermate devono avere un titolo più grande (34, `titoloHero`) perché coprono tutto, si cambia.
9. **Intestazioni di gruppo.** Non ne ho messe (sarebbero testi nuovi). Se servono, vanno scritte da voi.
10. **Marcatore «Impostazioni · Privacy» di B9.** Resta, in Plex Mono sopra il titolo, perché è un testo esistente.
11. **Sfondo di F6** (stanza, non toccata) e **barra in basso** (disegnata come nella home, con «Cerca» spenta): la barra ha il «+» giallo, e in Impostazioni è l'unico giallo della pagina, perché la pagina non ha chiare. Va bene così?
12. **Frasi tolte in B5 e B9.** «Solo chi ha scelto di avvisarti. Tu decidi se ricevere l'avviso.» (B5), «Se ascolti soltanto, non registriamo niente.» e «La registrazione e la trascrizione esistono solo quando parli.» (B9, tutti gli stati: ho tolto anche quella di «dopo la revoca») sono tolte come chiesto. Sono testi di 030 e 037 (D-056 chiede che chi ascolta soltanto sia detto non registrato): il legale lo sa?
13. **Frasi tolte nei fogli.** Quelle di F1, F3, F4 e F6 (sopra) sono testi di 031 e 037; «Quello che hai già detto resta fino a quando è stato elaborato…» è la frase sui dati della revoca (provvisoria, da validare con il legale): resta in B10 (la pagina di revoca), perché la correzione era sul foglio F6; va tolta anche lì?
14. **Interruttore senza parola.** Senza «Spento»/«Acceso» lo stato è dato dal riempimento giallo e dal pallino a destra; per lo screen reader resta il nome dello stato («acceso»/«spento»).
15. **Voci di ingresso ancora aperte del 059:** invariate (testi SMS, stati assenti, «Leggi i termini»).

## Token proposti (insieme a quelli del 059, un solo intervento)

| Nome | Valore | Dove | Da |
|---|---|---|---|
| `logoIngresso` | 64 dp | logo di A1–A6 e sfondo di A7, e di tutte le pagine di «Io» | 059 e 060 |
| `lavaggioIngresso` | indaco, grado 1,0 (opacità `opacitaMax`) | `PaginaProto` dell'ingresso | 059 |
| `ingressoAltezzaLavaggio` | 0,92 dell'altezza della pagina | lavaggio | 059 |
| `lavaggioProfilo` | indaco, grado 0,4 | `PaginaProto` delle Impostazioni e sottopagine | 060 |
| `interruttore` (larghezza 44, altezza 26, pallino 16) | misure nel disegno | **se `BaRigaImpostazione` ha già le sue, valgono quelle** | 060 |

Le altre misure (spazio, raggio, bordo, sagome, durate) sono tutte già nei token.

## Cosa è cambiato nei documenti di sistema

`BA - decisioni consolidate`: nuova voce 5.AB (numero da assegnare dal registro del codice). `BA - Token` e `BA - Inventario componenti`: nessun cambio (nessun token e nessun componente nuovo, a parte la pagina «Lingue dei DEN» e il foglio «Esci da BA», che riusano componenti esistenti). Copie di lettura in `copie-di-lettura-md-060`.
