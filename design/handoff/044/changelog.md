# Task 044 — Consolidamento 8 (changelog)

9 dicembre 2026. Si decide, si scrive e si allineano documenti e prototipi. Nessuna schermata o componente nuovo. Prove: `Consolidamento 044.dc.html` (360 dp; voci uniche a 1,0, 1,3 e 2,0 in it e de; il «!» in tedesco a 1,0, 1,2, 1,3 e 2,0) e `screenshots/`. `testi.md`: testi dei punti 2 e 3. Glossario aggiornato: `GLOSSARY.md`. **`tokens.dart`: nessuna modifica** (nessun valore nuovo: il 3c non serve). `tokens.diff.md` non rigenerato. Non toccati: A38, A104, A114, A115, A117, i punti per il legale.

**Nota sulle misure.** Il font del prototipo è lo stesso del codice: «misslungen» misura 74,4 dp a 1,0, come nel report. Le colonne dei frame del punto 3 sono quelle del codice (112,9 dp a 1,0 e 93,4 dp a 1,2), non una stima. Il 043 mostrava due righe a 1,2 perché usavo una colonna più larga.

| N. | Documento · sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| 1 | Token T9 bis e T6 ter `pulsanti/voce-di-riga`; Inventario (BaRigaImpostazione · negata, BaRigaPersona); decisioni 5.P; prototipo 014 (G3, G2 bis) | codice: «Apri» è una pillola spenta; «Rimuovi» e «Togli» solo testo. Fase 2: «Apri» a filetto | **La regola del 043 vale per tutte e tre, senza eccezione.** «Apri» (`BaRigaImpostazione.negata`) → **attiva**: è l'unica azione della riga e la via d'uscita di un permesso negato; non c'è una principale sopra, e BaRegole 1 non la rende di servizio. «Rimuovi» (014 G3) e «Togli» (014 G2 bis) → **attiva**: contorno e tocco di 44 dp; da 1,3 vanno sotto il nome come ogni voce di lista. Reggono a 1,3 e a 2,0 in it e de (frame del punto 1; nessuna parola spezzata); il prototipo 014 ora le mostra a filetto | l'unica azione di una riga non è di servizio; il solo testo non è un bersaglio da 44 | **Sì**: `BaRigaImpostazione.negata` da `spenta` ad `attiva`; «Rimuovi» e «Togli» da testo a `attiva` (con il layout a colonna da 1,3) |
| 1 bis | Token T9 bis; handoff/044 (pagina, tabella in fondo) | nessun elenco unico | **Elenco completo delle voci uniche di riga nei prototipi** (tabella in `Consolidamento 044.dc.html` e in T9 bis): «Sblocca», «Riprova» (042/043c), «Aggiungi», «Invita», «Scegli» (030, 031), «Spegni», «Cambia» (031, `BaRigaImpostazione.stato`), «Esci dalla coda / dall'attesa» (039 K1, `BaRigaCoda`): **`spenta`, corretto dal 045** (non voce di riga attiva: la riga informa, l'uscita è il «torna indietro»), «Apri» (Fase 2 5g, **da `spenta` ad `attiva`**), «Rimuovi» e «Togli» (014, **da testo ad `attiva`**): tutte `attiva`. «Revoca» (037 V2) è un'azione di pagina, non di riga: `attiva` (a filetto), non luminosa. Non sono voci: «✓ In lista», «✓ Sblocco fatto», «Sblocco in corso» (stati) e gli interruttori. **Le altre di `.negata`:** nei prototipi la sola riga con `.negata` è «Notifiche» (Fase 2); non ce ne sono altre | un elenco solo per controllare il codice | Sì, secondo la tabella: solo le tre voci in grassetto cambiano |
| 2 | testi.md; Token T6 ter `stanza/persona-bloccata`; Inventario (BaRigaStanza · presenzaBloccata); GLOSSARY; decisioni 5.P | it «Persona bloccata: {nome}» (già nel codice); de «{nome}, blockiert»; en «{nome}, blocked»; es «{nome}, persona bloqueada»; fr «{nom}, personne bloquée» | **Forma a prefisso in tutte le lingue.** it **«Persona bloccata: {nome}»**; de **«Blockierte Person: {nome}»** (con «, auf der Bühne» composta dal chiamante: «Blockierte Person: Dario V., auf der Bühne»); en «Blocked person: {name}»; es «Persona bloqueada: {nombre}»; fr «Personne bloquée : {nom}» (spazio prima dei due punti). Nessun «da te», nessun testo che dica chi ha bloccato: l'etichetta esiste solo per chi ha bloccato. I testi en, es e fr vanno ai madrelingua: qui si decide la forma | una sola forma in tutte le lingue; il tipo prima del nome; l'ordine tedesco con la virgola dopo il nome («{nome}, blockiert») si legge come un aggettivo staccato e cambia posizione rispetto all'italiano | **Sì**: `presenzaBloccata` in de, en, es, fr (l'italiano è già così); la chiave è usata solo in galleria |
| 3 | Token T6 ter `bloccate/errore-de`; testi.md; Inventario; decisioni 5.P; GLOSSARY | 043: «! Entsperren misslungen»: a 1,2 il blocco «! Entsperren» (94,2 dp) non sta nella colonna (93,4) e l'errore va su **tre righe** con il «!» solo; i screenshot del 043 ne mostravano due | **Scelta (d): un altro testo tedesco — «! Nicht entsperrt».** Misure del codice: a 1,0 una riga (104,3 dp in 112,9); a **1,2 due righe** (125,2 dp): «! Nicht» (49,4) e «entsperrt» (72,4) in 93,4, il «!» resta con «Nicht»; a 1,3 una riga (135,6, voce sotto); a 2,0 una riga (208,6). Fa coppia con «✓ Entsperrt». **Scartate:** (a) tre righe: il «!» solo legge come un errore di impaginazione; (b) «!» legato a «Entsperren» con uno spazio non separabile: il blocco misura 94,2 dp, **0,8 più della colonna**: sfora; (c) il segno in una colonna a parte: toglie almeno 14 dp e «misslungen» (89,3) non ci sta più. L'italiano non cambia. `azioneSottoDa` non si sposta | una forma che non lascia il segno solo, senza toccare la soglia di tutte le liste | **Sì**: la stringa tedesca; nessun valore di `tokens.dart` |

## Cosa ho cercato e dove (cambio stringa)

Cercato per testo in tutti i `.dc.html` e `.md` di `design/`: `Blockierte Person`, `blockiert`, `Entsperren misslungen`, `Nicht entsperrt`, `Apri`, `Rimuovi`, `Togli`, `Revoca`.

| Stringa | Dove | Esito |
| --- | --- | --- |
| «Entsperren misslungen» | Token (era ×3), Inventario (×2), decisioni 5.O | cambiata in «Nicht entsperrt»; restano, volute, le menzioni di confronto («andava su tre righe») in Token `errore-de`, decisioni 5.O e 5.P, GLOSSARY |
| «Entsperren misslungen» | prototipi 042 e 043 (pagine, testi, changelog, GLOSSARY) | **lasciata**: sono i documenti di quei task (storico) |
| «{nome}, blockiert» e simili (en, es, fr) | nessun `.dc.html` né `.md` del progetto | non presenti: sono nel codice (`presenzaBloccata`) |
| «Blockierte Person» | nessuna etichetta della stanza nei prototipi; «Blockierte Personen» (titolo della pagina) in 001, 030, 037, 040–043 | **lasciata**: è il titolo della lista, non l'etichetta di una presenza |
| «Apri» | Token, Inventario, Fase 2, 031 («Apri le impostazioni del telefono»), 039 | Fase 2 e Token: «Apri» ora `attiva`; 031 e 039 sono azioni di pagina |
| «Rimuovi» | 014 (11 occorrenze), decisioni | cambiata nello stile (ora a filetto); il testo non cambia |
| «Togli» | 014 (1) | come sopra |
| «Revoca» | Token, Inventario ×4, decisioni ×3, 037 ×6, 040 ×2, 041 ×3 | **lasciata**: azione di pagina, già `attiva` |

## Verifiche

- **Parole spezzate:** nessuna nei 12 frame della pagina 044 (controllo del DOM, `scrollWidth ≤ clientWidth`): voci uniche a 1,0, 1,3, 2,0 in it e de; il «!» in tedesco a 1,0, 1,2, 1,3, 2,0 più i due confronti.
- **Genere:** «Nicht entsperrt» e «Entsperrt» sono participi tedeschi che non si accordano; «Persona bloccata: {nome}» e le forme en, es e fr hanno il tipo nominato prima del nome.
- **tokens.dart:** non modificato.

## Dove il brief ostacola

- **Le tre righe del 043 erano un errore mio.** Avevo usato una colonna più larga di quella del codice: lo dico qui perché le decisioni 043 si basavano su quel numero (la scelta «testo più corto» regge, ma «misslungen» non bastava).
- **«Esci dalla coda» (BaRigaCoda)** non l'ho visto nel codice: nell'elenco c'è scritto «attiva» e «da controllare». Se è spenta, va come «Apri».
- **«Nicht entsperrt» non è una frase di errore ovvia.** Dice lo stato (la persona è ancora bloccata) e fa coppia con «✓ Entsperrt»; non dice «tentativo fallito». Se si preferisce un testo che lo dica, l'ordine di ripiego è la scelta (a) (tre righe); i madrelingua decidono.
- **en, es, fr:** ho deciso la forma, non i testi; «Personne bloquée : {nom}» presuppone lo spazio prima dei due punti, come in francese corretto.
- **Documenti della repo** (`aperte.md`, `componenti.md`): fuori dal progetto; A136, A137 e A138 si possono chiudere con queste decisioni.
