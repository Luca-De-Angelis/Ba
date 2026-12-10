# Task 045 — Consolidamento 9 (changelog)

9 dicembre 2026. Si decide, si scrive e si allineano documenti. Nessuna schermata, nessun componente, nessun valore di `tokens.dart` (non modificato). Glossario aggiornato: `GLOSSARY.md`. Non toccati: A38, A104, A114 (i due pulsanti dell'avviso di turno), A115, A117, i punti per il legale. `tokens.diff.md` non rigenerato.

| N. | Documento · sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| 1 | Token T9 bis e T6 ter `pulsanti/uscita-di-coda` (nuova); GLOSSARY «Voce di riga»; Inventario (BaRigaCoda); decisioni 5.Q; 044 (pagina, changelog); 039 K1 | 044: nell'elenco delle voci uniche «Esci dalla coda / dall'attesa» era **attiva** («da controllare nel codice»); il glossario diceva `spenta` per «Esci»; il codice è `spenta` | **«Esci dalla coda» e «Esci dall'attesa» di BaRigaCoda sono `spenta`.** Il codice è già così; si corregge l'elenco del 044. **Perché «Esci dalla coda» è di servizio e «Sblocca», «Apri», «Rimuovi», «Togli» no:** in «Persone bloccate», nel permesso negato e nelle persone del DEN **l'azione è lo scopo della riga** (la pagina esiste per sbloccare, aprire le impostazioni, togliere); in «Le tue code» **la riga è uno stato** («In coda», «In attesa») che informa, e l'uscita è il **«torna indietro» di una scelta già fatta** («Mettiti in coda»), come «Esci» nella barra, che è spenta anch'essa. La prova del 041 («se si chiamasse "Annulla", il foglio funzionerebbe uguale?») dà qui «di servizio». BaRegole 1: una attiva invita a fare; non vogliamo invitare a lasciare la coda (né a restarci). **Si rivede se** la pagina «Le tue code» diventa il posto dove si gestiscono le code. «Esci» della barra della stanza è già spenta: **non cambia nulla**. I due pulsanti dell'avviso («Entra», «Esci dalla coda»: A114) non sono voci di riga e non si toccano | una regola per le voci uniche, e un'eccezione dichiarata (l'uscita di una riga di stato) con la sua ragione | **No**: `BaRigaCoda` è già `spenta` (con `uscitaAltezza` come tocco minimo) |
| 2 | Token T6 ter `francese/spazi` (nuova), `stanza/persona-bloccata`; GLOSSARY; decisioni 5.Q; testi.md (044); Inventario | «Personne bloquée : {nom}» con uno spazio normale prima dei due punti | **Spazio non separabile U+00A0** in «Personne bloquée : {nom}». **Regola per tutto il francese del progetto:** U+00A0 prima di « : », « ; », « ! » e « ? » e **dentro** le virgolette (« testo »); nessuno spazio prima di virgola e punto. **Non** U+202F (spazio stretto): non è in ogni font (rischio del glifo mancante) e a quelle dimensioni la differenza non si vede. **Vale per ogni stringa francese, visibile o no:** l'etichetta di `presenzaBloccata` è per lo screen reader e lo spazio non cambia come si legge, ma una regola sola si controlla (una ricerca di uno spazio normale prima di : ; ! ?); costa nulla | una regola sola, senza eccezione per le stringhe invisibili | **Sì**: negli `.arb` francesi, ogni stringa che ha uno spazio normale prima di : ; ! ? o dentro « » passa a U+00A0 (`presenzaBloccata` per prima); si aggiunge un controllo (test o lint) che cerca lo spazio normale |

## Le stringhe francesi a cui si applica la regola (punto 2)

- **Nel design (`.dc.html` e `.md` del progetto):** una sola: «Personne bloquée : {nom}» (`presenzaBloccata`, 044). Il design ha solo italiano e tedesco; en, es e fr stanno nel codice. Le forme es e en non hanno segni di punteggiatura con spazio («Persona bloqueada: {nombre}», «Blocked person: {name}»): la regola non le riguarda.
- **Nei `.arb` del codice:** il progetto non li contiene, quindi non li posso elencare. La regola si applica a **tutte** le stringhe francesi con un due punti, punto e virgola, punto esclamativo, punto interrogativo o virgolette. L'elenco lo produce una ricerca nel codice: `grep` di uno spazio normale prima di `:`, `;`, `!`, `?` nei valori dei `*_fr.arb`, e di `«` seguito da uno spazio normale e di uno spazio normale seguito da `»`. Non ne ho scritte di nuove.

## Cosa ho cercato e dove (cambio testo)

Cercato per testo in tutti i `.dc.html` e `.md` di `design/`: `Esci dalla coda`, `Esci dall'attesa`, `Voce di riga` / `voce unica`, `Personne bloqu`, `spenta`.

| Testo | Dove | Esito |
| --- | --- | --- |
| «Esci dalla coda / dall'attesa» come voce unica `attiva` | Token T9 bis ×1; 044 (pagina, tabella in fondo ×1; changelog riga 1 bis ×1) | **cambiato**: ora `spenta` (Token T9 bis ha un rinvio a `pulsanti/uscita-di-coda`; 044 con «corretto dal 045») |
| «Esci dalla coda» / «Esci dall'attesa» come testo di azione | 039 (pagina ×7, testi.md ×3), 015 ×2, 040 e 041 (pagine ×2 ciascuna), 040 testi ×3, Token ×1 (K1), Inventario ×3, decisioni ×4 | **lasciati**: il testo non cambia; Inventario BaRigaCoda ora dice «spenta (045)» |
| «Voce di riga» | GLOSSARY 044 ×1 (e 043 ×1), Token T9 bis, decisioni 5.O, 044 pagina | glossario 045 riscritto: `spenta` vale per le azioni di servizio **e per l'uscita di una riga di stato**; le versioni 043 e 044 restano come storico |
| «Personne bloquée : {nom}» (spazio normale) | Token ×1, Inventario ×1, decisioni 5.P ×1, GLOSSARY 044 ×1, testi.md (044) ×1, 044 changelog ×2 | **cambiato** in Token, Inventario, decisioni, GLOSSARY e testi.md (044); **lasciato** nel changelog 044 (storico) |
| «spenta» (altre occorrenze) | Token ×6, Inventario ×6, Fase 2 ×1, decisioni ×3, 015 ×2, 040 ×3, 041 ×1 | **lasciate**: parlano di «Non ora», «Chiudi», «Esci» della barra, e delle regole del 040 e del 041, che non cambiano |

## Verifiche

- **Coerenza:** elenco delle voci uniche (Token T9 bis, 044), glossario, Inventario (BaRigaCoda) e decisioni 5.Q dicono la stessa cosa su «Esci dalla coda»: `spenta`.
- **Regola francese:** scritta una volta (Token `francese/spazi`); glossario e decisioni vi rinviano.
- **tokens.dart:** non modificato.

## Dove il brief ostacola

- **«Le tue code» come pagina di gestione.** Se diventa il posto dove si gestiscono le code, «Esci dalla coda» non è più un «torna indietro» ma lo scopo della riga: la decisione va rivista. Lo scrivo in Token.
- **I `.arb` non sono nel progetto.** Non posso elencare le stringhe francesi del codice: ho scritto la regola e il controllo; l'elenco lo produce una ricerca nel codice (045c).
- **U+202F contro U+00A0.** Scelgo U+00A0 per semplicità e perché U+202F non è in ogni font; se il codice usa già U+202F in qualche stringa e il font lo ha, non è da correggere (nessun danno), ma la regola unica è U+00A0.
- **Documenti della repo** (`aperte.md`, `regole.md`, `componenti.md`): fuori dal progetto; A139 e A140 si possono chiudere con queste decisioni.
