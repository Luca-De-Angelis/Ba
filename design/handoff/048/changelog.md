# Task 048 — Tre punti rimasti aperti dopo il 047 (changelog)

10 dicembre 2026. **Nessuna variante disegnata cambia**: sono decisioni scritte e note riscritte. `tokens.dart` non modificato, T9 ter non modificata (si aggiunge solo una nota sotto), `tokens.diff.md` non rigenerato. Nessuno screenshot cambia, perché nessun frame cambia aspetto.

## Decisioni

| N. | Documento · sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| 1 (A141) | Token T9 ter, nota 048 · Inventario BaAvvisoTurno · decisioni 5.S bis · GLOSSARY · 015 K3 (nota) | K3 (notifica, schermo bloccato, nessun pulsante) e N1/N3/N5 (due pulsanti) sembravano due avvisi per lo stesso evento | **Un solo avviso, due forme.** Forma espansa (N1, N3, N5): «Entra» chiara + uscita. Forma compatta, schermo bloccato (K3): **nessun pulsante, resta così**; il tocco sul corpo apre la stanza (K4), dove «Sali sul palco» è il gesto. «Entra» salta K4 e porta sul palco, a microfono spento (N6, N7). **Regola in una riga:** i pulsanti stanno solo nella forma espansa; la forma compatta si tocca e basta | l'OS mostra i pulsanti solo a notifica espansa; dar loro a K3 vorrebbe dire disegnare una cosa che l'OS non rende; D-025 vale uguale (nessuna azione sul microfono) | **No**, se K3 è già senza pulsanti. Sì solo se il codice li ha dati a K3 |
| 2 (A143) | Token T9 ter, nota 048 · Inventario BaPillola · Fase 2 (nota sui due blocchi) · decisioni 5.S bis · GLOSSARY («Blocco in pagina») | T9 ter non diceva niente sui blocchi in pagina | **Nessun cambio nelle varianti.** Un blocco in pagina che prende il posto della barra non è un foglio: vale BaRegole 1 (chiara solo dove senza il gesto non si prosegue) e la seconda è sempre spenta, cioè principale + servizio, mai alla pari. «Microfono negato»: «Apri le impostazioni» chiara + «Resto ad ascoltare» spenta. «La linea è caduta»: «Riprova adesso» a filetto (BA riprova da sola, il gesto è solo un'accelerazione) + «Esci dalla stanza» spenta. **Una sola chiara per schermata:** il blocco prende il posto della barra (56 + 48), quindi non c'è un'altra principale | la nota di Fase 2 già diceva che «Riprova adesso» non è necessario e «Apri le impostazioni» sì; la gerarchia c'è già (56 contro 48, fondo contro niente, testo pieno contro smorzato) | **No** |
| 3 (A145) | Prototipi 015, 030, 031, 037, 039 (note); 039 e 040 `testi.md` (campo «dove») | note che dicevano «ha il filetto» o «ha lo stesso peso» per principali ora chiare | riscritte perché dicano ciò che è disegnato (elenco sotto). Nessuna variante cambia | note e disegni si contraddicevano | No |

## Note riscritte (A145)

| Prototipo · frame | Prima | Dopo |
| --- | --- | --- |
| 015 K6 | «Passa» ha il filetto, perché si può restare | «Passa» è chiara e «Resta qui» è attiva (alla pari, T9 ter) |
| 015 K3 | La notifica dice il fatto e non ha azioni | È la forma compatta dell'avviso (N1, N3, N5); regola della riga 1 |
| 030 R1 | «Non ora» è alla pari | «Consenti l'accesso» è chiara e «Non ora» è attiva (alla pari) |
| 030 I6 | Per parlare c'è il percorso del 013, con il filetto | «Sali sul palco» è a filetto, perché si può restare in ascolto |
| 031 K6 (testo) | «Passa» ha il filetto | «Passa» è chiara e «Resta qui» è attiva |
| 031 N8 | «Passa» ha il filetto, «Resta qui» chiude | «Passa» è chiara e «Resta qui» è attiva e chiude |
| 031 D2 | «Accendi» ha il filetto | «Accendi» è chiara e «Non ora» è spenta |
| 031 L2 bis | «Crea un DEN» ha il filetto | «Crea un DEN» è chiara e «Non ora» è spenta |
| 031 N1 | «Non ora» è alla pari | «Consenti gli avvisi» è chiara e «Non ora» è attiva |
| 031 Z1 | Il rifiuto è alla pari | «Usa la posizione» è chiara e «Non ora» è attiva |
| 037 G1 | «Verifica il numero ora» ha il filetto e «Non ora» ha lo stesso peso | «Verifica il numero ora» è chiara e «Non ora» è attiva |
| 039 A2 | «Mettiti in attesa» ha il filetto | chiara, «Non ora» spenta |
| 039 K1 ter | «Le tue code e attese» ha il filetto | chiara, «Chiudi» spenta |
| 039 T1 | «Mettiti in coda di nuovo» ha il filetto | chiara, «Chiudi» spenta |
| 039 N1 | «Entra» … eccezione a BaRegole 1 | «Entra» chiara: 046; dal 047 un caso di T9 ter |
| 039 M1 | «Entra nel gruppo» a filetto; «un gruppo… alla pari» | «Entra nel gruppo» chiara, «Non ora» attiva; «senza ruoli» (alla pari è ora un termine dei pulsanti) |
| 039 e 040 `testi.md`, 039 testi in pagina | «Azione del foglio (T1), a filetto» · «Azione (M1), ora a filetto» | «chiara» |

## Note controllate e lasciate, perché sono ancora vere

| Prototipo · frame | Nota | Perché resta |
| --- | --- | --- |
| 014 (2) | «Ho capito» a filetto (218); «Rimuovi» e «Togli» voci a filetto (230) | azione sola e voci di riga: non rientrano in T9 ter |
| 015 K4 e P3 | l'azione è chiara (BaRegole 1); «Mettiti in coda» a filetto, non chiara | K4: gesto necessario; P3: azione sola, si può restare fra il pubblico (015b) |
| 031 H1, 031 (233) | «Crea un DEN» con il filetto; «filetto tratteggiato» | azione sola in fondo all'elenco; il secondo è il bordo di un segnaposto |
| 037 V2, 037 (29, 261) | «Revoca» a filetto, non luminosa | riga di pagina; la revoca non si agevola (D-056) |
| 039 A1, 039 K1 ter (tetto) | «È una secondaria: non è luminosa» | barra della stanza |

I conteggi del brief (014: 2, 015: 2, 030: 2, 031: 8, 037: 4, 039: 8) contano ogni nota che contiene «filetto» o «alla pari»: ne ho riscritte 17 e controllate e lasciate le altre, come sopra.

## Cosa ho cercato

`filetto`, `stesso peso`, `alla pari`, `lo stesso aspetto`, `stessa variante`, `BaRegole`, `luminosa` nei sei prototipi; `ora a filetto` e `(T1), a filetto` in tutti i `.dc.html` e `.md` (trovati in `039/testi.md` e `040/testi.md`, corretti). Residuo: `044/changelog.md` dice che «Rimuovi» è «a filetto»: vero, non toccato (storico).

## Punti che mi hanno messo in difficoltà

1. **«Non toccare la regola T9 ter» contro «dì se la regola vale» (A143).** Ho tenuto T9 ter com'è e ho aggiunto una nota sotto che esclude i blocchi in pagina. Se vuoi invece «Riprova adesso» chiara, è una variante da cambiare in due punti (Fase 2 e codice) e una riga in T6 ter (`azione/attiva-fondo` perde «Riprova adesso»).
2. **Brief e codice non coincidono sui conteggi delle note.** Ne ho trovate di meno di quelle contate nel brief, perché molte righe con «filetto» sono ancora vere. Se contavi altro (per esempio le note in tedesco), dimmelo.
3. **K3 senza visibilità del codice.** Non so se nel codice K3 ha già i pulsanti: da lì dipende la risposta «cambia il codice?» al punto 1.
4. **`testi.md` del 040.** Ho cambiato il campo «dove» anche lì: è un documento storico, ma è la stessa tabella.
