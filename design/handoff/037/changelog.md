# Task 037 — Autorizzazione a parlare al volo (changelog)

1 dicembre 2026. Schermate in `design/handoff/037/Autorizzazioni 037.dc.html` (17 schermate, 360 e 744 dp, italiano e tedesco, testo fino a 2,0). Screenshot in `screenshots/` (360 e 744 dp) e `screenshots/de-testo-2/` (tedesco a testo 2,0, inizio e fine). Il flusso al volo (013 P1–P4, 014 R1–R2) non è ridisegnato: cambiano solo i testi, con gli screenshot `013-P*` e `014-R*`. `tokens.dart`: solo righe aggiunte (classe `BaAutorizzazioniTokens`); nessun valore esistente cambia. `tokens.diff.md` non rigenerato. Il glossario aggiornato è `GLOSSARY.md` in questa cartella (va in `docs/GLOSSARY.md`).

| Documento | Sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| handoff/037 | V1–V3 | — | Pagina «Autorizzazioni» in Impostazioni → Privacy (ipotesi: il profilo non esiste): riepilogo (autorizzazione a parlare, data, numero «+39 ••• ••• 0000») e «Revoca» a filetto; senza autorizzazione una frase e nessun tasto | punto 1 | Sì: la pagina |
| handoff/037 | R1–R3 | 013 T1–T4: «Torna all’ascolto», due conferme | Revoca con **un solo passo** (frase, «Revoca l’autorizzazione» a filetto, «Non ora» alla pari); stato dopo = «senza autorizzazione»; il rientro rifà il flusso completo | punto 2; D-056, D-058 | Sì: sostituisce il flusso T1–T4 |
| handoff/037 | D1–D4 | — | Revoca da dentro un DEN, **A** resta dentro in ascolto (principale) e **B** esce, con pro e contro nelle note | punto 2; D-056 (aperto) | Dipende da A o B |
| 013 | P1, P4, A4 e note; gruppi T1–T4 | «Per parlare bisogna diventare partecipante»; «Con il consenso il tuo account passa da ascoltatore a partecipante»; ipotesi «può servire un nuovo accesso» | «Per parlare serve l’autorizzazione…»; «Con il consenso puoi parlare. Se ascolti soltanto, non registriamo niente.»; ipotesi del nuovo accesso tolta; gruppo «Torna all’ascolto» tolto | punti 3 e 6 | Sì: testi in `lib/l10n`; si toglie «Torna all’ascolto» |
| 014 | E1, R1, R2 | «Per creare un DEN bisogna diventare partecipante»; «account passa da ascoltatore a partecipante» | «Per creare un DEN serve l’autorizzazione a parlare»; «Con il consenso puoi parlare. Se ascolti soltanto, non registriamo niente.» | punti 3 e 6 | Sì: testi |
| 002 | par1 (stato 5) | «Per parlare bisogna diventare partecipante. Serve un secondo consenso.» | «Per parlare serve il consenso a parlare.» | punto 6 | Sì: testo |
| handoff/037 | N1–N4 | marcatore «SEI PARTECIPANTE» / «in ascolto»; riga «Sei ascoltatore» | «PUOI PARLARE» con autorizzazione e «IN ASCOLTO» senza; riga «Parlare» con una frase senza «ascoltatore»/«partecipante». Nessun nome nuovo | punto 4 | Sì: testi |
| handoff/037 | G1–G3 | — | Passo facoltativo a fine registrazione: «Vuoi poter parlare?», «Verifica il numero ora» a filetto e «Non ora» alla pari; il consenso con «Acconsento e continuo»; «Non ora» porta all’elenco in ascolto | punto 5; D-057 | Sì: il passo |
| tokens.dart · T6 ter | `BaAutorizzazioniTokens`; riga `autorizzazioni/revoca` | — | `revocaPassiDiConferma = 1` (eccezione, ipotesi, legale), `revocaDaDentroRestaInAscolto = true` (eccezione, ipotesi, A o B), `revocaConFiletto = true` (eccezione): scelte di prodotto, nessun valore numerico | punto 8; D-019 | Sì: costanti da leggere |
| decisioni consolidate | 5.I (nuova) | D-040 | D-056, D-057, D-058 | punto 8 | No |
| Inventario | dopo BaRichiestaPermesso; BaRigaImpostazione, BaTestoTokens | «Torna all’ascolto» | BaPaginaAutorizzazioni, BaConfermaRevoca; «Revoca» al posto di «Torna all’ascolto» | punto 8 | Sì |
| Fase 2 schermate; Token | in testa; ipotesi | «si ritira con Torna all’ascolto (5d)»; ipotesi «nuovo accesso» | rimando al 037; frase aggiornata; ipotesi del nuovo accesso tolta | punti 6 e 8 | No |
| GLOSSARY.md | Ascoltatore, Partecipante, Tipo di account, Revoca, Genere grammaticale | tipo di account che cambia con il consenso; «Torna ascoltatore» | termini provvisori; autorizzazione a parlare; «Revoca» | punti 4 e 6 | No |

## Punto 6 · nessun passaggio di tipo di account: ogni caso e la correzione

| Dove | Caso | Correzione |
| --- | --- | --- |
| 013 intestazione | «cambia tipo di account per parlare», «Torna all’ascolto … doppia conferma», «nuovo accesso» | riscritta: D-056, la revoca in Privacy con un solo passo |
| 013 P1 (`par1`) | «bisogna diventare partecipante» | «Per parlare serve l’autorizzazione…» |
| 013 P4 + nota | «passa da ascoltatore a partecipante»; «può servire un nuovo accesso» | «Con il consenso puoi parlare. Se ascolti soltanto, non registriamo niente.»; ipotesi tolta |
| 013 T1–T4 | «Torna all’ascolto», doppia conferma, nuovo accesso | tolti; sostituiti da 037 R1–R3 |
| 014 E1, R1, R2 | «diventa partecipante»; «account passa a partecipante» | «serve l’autorizzazione a parlare»; «puoi parlare» |
| 002 stato 5 | «diventare partecipante. Serve un secondo consenso» | «serve il consenso a parlare» |
| 015, 027 | nessun caso | — |
| decisioni consolidate 5.A, 5.D e Fase 2 | «D-040», «Torna all’ascolto (5d)» | 5.I dice che vale questo; frase di Fase 2 aggiornata |

## Punto 6 bis · dati ed «Elimina account»

Nessun prototipo ha una schermata di eliminazione dell'account (013, 027). Frasi sulla cancellazione dei dati, **da definire con il legale** (D-058), non toccate: 013 A3 «Poi si cancella» e P1 `par3` «La voce si cancella dopo la trascrizione, il testo resta per un periodo», 014 e 002 (`par3`, stesso testo), 037 R1 «poi si cancella» (testo di Andrea: dopo l'elaborazione, non alla revoca). Nessuna promette la cancellazione alla revoca né dopo «Elimina account». Il testo della revoca è segnato «ipotesi · testo provvisorio, da validare con il legale».

## Revoca da dentro un DEN: A e B in una riga

- **A resta dentro in ascolto** (principale). Pro: nessuna espulsione, il gesto è lo stesso dentro e fuori. Contro: serve far scendere dal palco e fermare la voce, un passaggio in più.
- **B esce.** Pro: come nella mail di Andrea e più semplice (si chiude la connessione). Contro: uscita brusca, e chi revoca per sbaglio perde il DEN.

## Ipotesi segnate

La pagina sta in Impostazioni → Privacy → Autorizzazioni (il profilo non esiste); un solo passo di conferma (legale, GDPR art. 7 comma 3); testo sui dati provvisorio (legale); revoca da dentro un DEN A o B; passo facoltativo a fine registrazione (confermato da Andrea; i testi sono nostri); nomi «puoi parlare» e «in ascolto» provvisori.

## Dove il brief ostacola

- **«Sei partecipante» nell'elenco non c'è.** I prototipi hanno solo «in ascolto» e «Sei ascoltatore» nelle impostazioni: ho disegnato i due stati nuovi (N1–N4) e la tabella dice cosa sostituiscono.
- **Dove si apre la revoca da dentro un DEN.** Il brief non dice come si arriva alle Impostazioni da dentro un DEN: ho mostrato il foglio sopra la stanza, senza disegnare il percorso.
- **Il «tipo di account» resta nel catalogo e nel codice.** Se il codice ha un campo «tipo di account», va tolto: è una conseguenza, non l'ho vista.
- **«Ascoltatore» e «parlatore».** Non fissati. I documenti li chiamano «termini provvisori».
- **La revoca per chi non ha mai parlato** (dato il consenso ma sempre in ascolto): il riepilogo c'è comunque; non ho disegnato un caso a parte.
- **Documenti della repo** (`aperte.md`, `schermate.md`, `componenti.md`): fuori dal progetto, non aggiornati.
