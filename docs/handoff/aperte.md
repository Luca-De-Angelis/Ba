# Le ipotesi e le domande aperte

**Una sola lista.** Ogni ipotesi segnata nelle schermate, nei token e nel prototipo, ogni domanda agli stakeholder e ogni voce ancora da chiudere sta qui, in una riga, con: **(a)** la domanda agli stakeholder, **(b)** dove sta nel codice o nei documenti, **(c)** che cosa cambia se la risposta è diversa, **(d)** lo **stato**.

Torna all'[indice](README.md). Le regole già decise sono in [regole](regole.md); le schermate in cui compaiono le ipotesi in [schermate](schermate.md); il prototipo in [prototipo](prototipo.md).

**Gli stati** (la prima parola della colonna «Stato»; il resto dice come e perché):
- **risposta ricevuta**: Andrea ha risposto (il 20 novembre D-035…D-054; il 24 D-055; il 28 e il 30 novembre D-056, D-057, D-058) e la decisione è nel registro [`DECISIONS.md`](../DECISIONS.md). **Una risposta non chiude l'ipotesi finché il design e il codice non sono stati aggiornati:** dove serve, la riga lo dice.
- **aperta**: nessuna risposta, o risposta solo in parte; si chiede a Andrea, ai soci, allo sviluppo o a Claude Design.
- **per il legale**: la risposta è del legale (D-052, D-058); non è un parere, qui sono ipotesi.
- **senza domanda**: scelta di design o di prototipo per cui nessuna domanda è la risposta; da confermare o da lasciare com'è.

**Come si legge.** Un'**ipotesi** è una scelta che il design o il prototipo ha fatto senza una risposta: nei prototipi di design porta un segno tratteggiato «ipotesi» (si toglie con la proprietà `segniIpotesi`); nel codice non c'è nessun segno, ma i valori sono quelli usati finché la risposta non arriva (e i token hanno il commento «ipotesi»). I numeri **D-xxx** sono le decisioni di [`DECISIONS.md`](../DECISIONS.md); le **domande 1–19** sono quelle della mail agli stakeholder del novembre 2026 (**non è nella repo**: le domande sono riassunte in fondo, una riga ciascuna; l'associazione fra ipotesi e domanda è una lettura mia, e dove è incerta c'è scritto). Quando una risposta arriva si apre una **decisione nuova** in `DECISIONS.md` (una decisione non si cambia: se ne aggiunge una che la supera) e l'assistente di codice si ferma e chiede, non decide.

**Il consolidamento 3 di Claude Design (038) è stato portato nel codice e nei documenti dal task 038c** (2 dicembre 2026): le sue note (sezione D) hanno una risposta del design e il suo registro è D-059.

Le voci **superate** restano con la nota «superata da…» (D-040, ipotesi A2, A7 e A17: non si cancella la storia).

## A. Le ipotesi dei prototipi di design 013, 014, 015 e dei token

| # | Voce | (a) Domanda | (b) Dove | (c) Se la risposta è diversa | (d) Stato |
| --- | --- | --- | --- | --- | --- |
| A1 | **Nessun DEN privato su invito per chi ascolta** | **6** | 013: elenco A6; `BaRigaDen` («su invito») | Nell'elenco compaiono i privati su invito: contraddice D-031, serve una decisione nuova | **risposta ricevuta** (D-041): si entra nei privati solo se invitati. Recepita nel design 027 (A6 senza il segno; il privato si apre solo su invito) e nel prototipo 024c |
| A2 | **Dopo «Torna ascoltatore» il numero resta verificato**; per riparlare basta il consenso | **7** | 013: P6, T1, T2 | Cambiano P6, la riga di T1, T2; se il numero non resta, si rifà P2–P4 | **risposta ricevuta** (D-040: il consenso cambia il tipo di account), poi **superata da D-056 (037c)**: non c'è più un tipo di account né «Torna ascoltatore»; si revoca in un solo passo e per riavere l'autorizzazione si rifà il flusso completo (A45) |
| A3 | **Il passo del nome** (nickname) | — | 013: A5 e A5 bis | Il passo si disegna o si toglie (`BaCampoTesto`) | **risposta ricevuta** (D-052: nickname obbligatorio, «ho almeno 18 anni»); recepita nel design 027. Resta l'età minima (A36, per il legale) |
| A4 | **Chi crea un DEN entra sul palco a microfono spento** | — | 014: C5, C6; D-007 | Cambiano il testo del riepilogo (C5) e lo stato iniziale della stanza (C6) | **aperta** (nessuna decisione; coerente con D-007) |
| A5 | **La fonte degli invitati** | **8** | 014: C4, G2; `BaCreazioneTokens.aggancio*`; `BaSelettorePersone` | Il punto d'aggancio diventa un elenco o un campo veri; i passi «Invita» e G2 si rifanno attorno alla fonte | **risposta ricevuta** in parte (D-039: modi indicati, flusso da definire); costruita dal 030/033 e dal 024c su persone **finte** (`ganci.dart`); il flusso vero resta **aperta** |
| A6 | **La lista dei temi è di prova** | **13** | 014: C3; prototipo 024d (Cucina, Musica, Notte, Sport) | Cambia il contenuto dei chip e le chiavi di traduzione in cinque lingue; nessun token | **aperta** (D-045: temi = argomenti, lingue dinamiche; la lista resta di prova) |
| A7 | **Il numero di DEN attivi insieme** | **9** | 014: S1 «Limite di DEN attivi» | S1 diventa un valore, un controllo e un testo per Free e Pro | **risposta ricevuta** (D-042: nessun limite in alpha e beta; eventuale solo con il Pro). S1 è uno stato futuro del Pro: **non attivo, non si costruisce** |
| A8 | **Chi può terminare o modificare un DEN pubblico** | **10** | 014: G; `BaFoglioGestisci` | Se qualcuno potesse, «Gestisci» servirebbe anche ai pubblici (D-011 da rivedere) | **risposta ricevuta** (D-043: creato da un utente ha un amministratore; creato dal sistema no). Recepita nel design 027 e nel prototipo (024b) |
| A9 | **Che cosa succede dopo la rimozione di una persona** | — | 014: G3 bis; D-005 | Cambia lo stato che segue la rimozione | **aperta** (nessuna decisione) |
| A10 | **Chi crea il DEN crea i sotto-DEN; nome e membri dedotti** | — | 014: D1; `BaFoglioSottoDen` | Cambia il foglio D1: chi lo crea e come si scelgono i membri | **aperta** (nessuna decisione) |
| A11 | **Il sotto-DEN d'attesa è a scelta, non predefinito** | **4** (solo il rilascio) | 015: K2 ter, W1; `BaInterruttoreRiga`, `BaFasciaAttesa` | Se predefinito, «Aspetta con altri» è acceso di partenza; se non c'è, W1–W3 e `BaFasciaAttesa` non servono; è legata al piano (Pro) | **aperta**: D-035 lo prevede dalla prima beta; se sia a scelta o predefinito non è deciso. Nel prototipo la capacità è un tasto del pannello (A96) |
| A12 | **Posto conservato: Free 30 s, Pro 3 minuti** (la mail dice «3 o 5») | **11** | 015: P1 bis; `BaCodaTokens.postoConservatoPro` e `postoConservatoFree` | `postoConservatoPro` passa a 5 minuti (valore e test in `moduli/tokens.dart`); il segno «ipotesi · per il Pro» nomina il piano e va tolto prima del codice | **aperta**: D-044 («ci sta», tempi da definire) e D-042 (finestra di 30 secondi, recepita nel design 027) |
| A13 | **La permanenza massima (B05) vale anche per chi sta fra il pubblico; «in revisione»** | **11** | 015: M1; `BaCodaTokens.permanenzaMassima` (60 min), `bandaBordo` | Se non vale, M1 e la variante tratteggiata di `BaBandaPosto` spariscono | **risposta ricevuta** in parte (D-044: vale per ascoltatori e parlatori, leva Pro); recepita nel design 027; i tempi restano **aperta** |
| A14 | **Il numero massimo di code contemporanee** | **9** | 015: K1, S1, S2 | Un valore, un controllo e il testo di «Coda piena» | **risposta ricevuta** (D-042: nessun limite in alpha e beta); recepita nel design 027 |
| A15 | **Al ritorno della linea con il posto passato: suono senza vibrazione** | — | [`suono-e-vibrazione.md`](../../design/handoff/015/suono-e-vibrazione.md) (evento «Posto passato»); nessun codice | Se servisse la vibrazione si userebbe `connessioneRipresa`, che qui sarebbe «una promessa a vuoto» | **aperta** (nessuna decisione) |
| A16 | **Nuovo stato della stanza «Si è liberato un posto»** | — | 015: K4; `DECISIONS.md` «Aperte» | Aggiunge uno stato che il 002 non prevede | **aperta**: toccata da D-042, recepita nel design 027 (K3, K4); K4 bis «il posto è passato alla persona dopo di te» è un'ipotesi nuova |
| A17 | **Nuovo accesso dopo il cambio di tipo di account** | — | D-040; design 027 (013: P4, T3) | — | **risposta ricevuta**: ~~segnata nel design 027~~ **superata da D-056 (037c)**: l'ipotesi del nuovo accesso è tolta; l'autorizzazione si dà al volo |
| A18 | **Richiamo e scadenza del posto** | — | D-042; design 027: K3, K4, K6, K7, K8; `BaCodaTokens.postoOffertoFinestra` | Testo, quando compare, che cosa succede a chi passa; il valore dei 30 secondi è variabile | **aperta**: segnata nel design 027 |
| A19 | **La fonte del «next»** (zapping fra i DEN dai controlli a schermo bloccato) | — | D-050; design 027: L1–L4 | Da dove viene il prossimo DEN (elenco, suggerimento, cronologia); aggiorna IP-3 | **aperta** (D-050: controlli disegnati, etichetta «Prossimo DEN» provvisoria; la fonte da definire) |

## B. Le persone, gli inviti e il richiamo (030, 033, 024c)

| # | Voce | (a) Domanda | (b) Dove | (c) Se la risposta è diversa | (d) Stato |
| --- | --- | --- | --- | --- | --- |
| A20 | **Il nome «Aggiungi» e l'aggiunta privata** (l'altra persona non riceve un avviso) | **8** | `BaRigaPersona`; [`GLOSSARY.md`](../GLOSSARY.md) | Un altro nome per l'azione e, se l'altra persona è avvisata, un testo e un foglio in più | **aperta**: proposta di Luca (D-055); D-039 lascia «segui/aggiungi» da decidere |
| A21 | **L'alias unico** per due persone con lo stesso nickname | — | `BaRigaPersona.alias`; 030 (P2) | Senza alias due «Sara» si confondono | **aperta**: proposta di Luca (D-055); D-052 lascia i nickname ripetibili |
| A22 | **«Chi può trovarmi»**: nessuno, chi conosco, tutti; parte da «Chi conosco» | — | `BaRigaImpostazione`; 030 (V1, V2); D-038 | Cambia il valore di partenza e la conseguenza scritta | **aperta**: proposta di Luca (D-055); il profilo «pubblico» è del task di scoperta |
| A23 | **La ricerca si filtra da due caratteri** | — | `BaPersoneTokens.ricercaCaratteriMin`; `BaRicercaPersone` | Cambia un token | **aperta**: proposta di Luca (D-055), è un token con il commento «ipotesi» |
| A24 | **Il richiamo**: spento di partenza, un consenso per persona, solo per i DEN pubblici | — | `BaRigaConsenso`; 030 (C1–C5); D-042 | Cambiano i valori di partenza e il testo dei consensi | **aperta**: proposta di Luca (D-055) |
| A25 | **Il richiamo solo fra persone aggiunte** | — | `BaRigaConsenso`; 030 (C5) | Il consenso varrebbe anche per chi non è nella lista | **aperta**: il 030 lascia aperto se chi riceve debba aver aggiunto chi avvisa |
| A26 | **La pagina d'arrivo web dell'invito**, fuori dall'app; l'invito scade dopo 7 giorni (l'interfaccia non mostra il numero) | — | `BaFoglioInvito`; `BaPersoneTokens.invitoScadenza`; 030 (I3–I6); D-030, D-041 | Cambia il token e, se serve, una pagina fuori dall'app | **aperta**: proposta di Luca (D-055); la mail e la pagina non sono componenti dell'app |
| A27 | **L'ordine dei suggeriti** («chi hai frequentato di più») potrebbe esporre chi ha fatto cosa e quando | — | `BaRicercaPersone`; 030 (P1) | L'ordine dei suggeriti andrebbe cambiato o tolto | **aperta**: da verificare con lo sviluppo; il principio del 030 è che nessuna schermata lasci dedurre che una persona è online o in un DEN senza il suo consenso |
| A28 | **Un invito ricevuto già dentro un DEN** usa «Vuoi passare di qua?» (D-042); una **coda in un DEN privato pieno** usa «Mettiti in coda» | — | `BaFoglioPassaDiQua`, `BaFoglioMettitiInCoda`; 030 | Servirebbero schermate nuove | **senza domanda**: proposta, il 030 non lo disegna |
| A29 | **I3 e I3 bis** (invito scaduto e annullato) sono schermate a titolo 28 nel design e fogli nel codice | — | `BaFoglioInvito`; `lib/prototipo/fuori_app.dart`; design 030 | Diventerebbero schermate (non cambiati dal 036c) | **aperta**: da decidere con Claude Design |

## C. La scoperta e il 037 (autorizzazione a parlare)

| # | Voce | (a) Domanda | (b) Dove | (c) Se la risposta è diversa | (d) Stato |
| --- | --- | --- | --- | --- | --- |
| A30 | **«Trovabile e invitabile»** per chi è «Disponibile a chiacchierare», e l'interazione con «Chi può trovarmi» (non si allarga da sola) | **3** | `BaRigaPersona.disponibile`; 031 (D1–D6, L1–L3) | Cambiano la riga, la conseguenza scritta e la schermata D5 | **aperta**: proposta di Luca (D-055); D-038 «da definire (modalità di ingaggio)» |
| A31 | **La disponibilità si spegne da sola entrando in un DEN**, da qualunque via, senza timer | — | `BaScopertaTokens.disponibileSiSpegneAdIngresso`; `StatoProto._alIngressoInUnDen`; 031 | Cambia un token e lo stato | **aperta**: proposta di Luca (D-055) |
| A32 | **Tema e lingua come memorie**, **zona abituale**, **lista dei temi di prova** | **14** | 031 (H1, N4, Z4); `BaRigaDen.motivo` | Da dichiarare nell'informativa; cambiano le liste | **aperta**: proposta di Luca (D-055); D-046 (si vedono con la beta) |
| A33 | **Numero di proposte e di avvisi**; la posizione è una zona; il raggio fisso (G05) è annotato | **12** | 031 (H1, N1–N7, Z1–Z4) | Valori nei componenti (oggi nessuno) | **aperta**: proposta di Luca (D-055); D-035 («non decisa, dopo il lancio») |
| A34 | **«Aggiungi persone» e «Impostazioni»** nella home: restano due righe in fondo all'elenco | — | 031 (H1–H5); `lib/prototipo/pagina_elenco.dart` | Un'intestazione con azioni | **aperta**: proposta di Luca (D-055), 024d |
| A35 | **L'invito da chi non è in un DEN** propone «Crea un DEN» con la persona già scelta | — | 031 (L2); `lib/prototipo/fogli_scoperta.dart` | Cambia il foglio e il testo | **aperta**: proposta di Luca (D-055) |
| A36 | **Età minima**: si parte da 18, l'obiettivo è 16; la frase «ho almeno 18 anni» sopra «Accetto» | — | D-052; 013 A4 | Se serve una casella da spuntare, un passo a sé | **per il legale** (D-052) |
| A37 | **Posto per «Zona abituale» e «Temi»**: valgono subito, senza «Salva» e «Non ora» del 031; la zona è a scelta singola con ricerca; le zone dei DEN di prova sono inventate | — | `PaginaZona`; 031 (N4, Z2, Z4) | — | **risposta ricevuta dal design** (038, punto 4): valgono subito, con «Chiudi»; vedi A50 |
| A38 | **Revoca da dentro un DEN: A (resta in ascolto) contro B (esce)** | — | `StatoProto.revocaLAutorizzazione`; `BaAutorizzazioniTokens.revocaDaDentroRestaInAscolto`; D-056; 037 (D1–D4). Il tasto del pannello «revoca da dentro: esce dal DEN» accende la B; con la A si esce anche dalle code (**proposta del 037c, il design tace**) | Cambia il valore di un token; con la B si esce all'elenco con «Hai revocato l'autorizzazione.»; la A serve far scendere dal palco e fermare la voce, la B è più semplice (si chiude la connessione) ma brusca | **aperta**: decide Andrea con lo sviluppo |
| A39 | **La lista dei nomi di Andrea**: «ascoltatore» e «parlatore» sono termini provvisori | — | `lib/prototipo/testi.dart`; D-056; [`GLOSSARY.md`](../GLOSSARY.md) | Si cambiano i testi in un posto solo (`testi.dart`) e il glossario | **aperta**: da attendere (Andrea redigerà la lista); nel frattempo «puoi parlare», «in ascolto», «autorizzazione a parlare» |
| A40 | **Retention dei dati**: per quanto tempo restano dopo l'elaborazione per moderazione e profilazione | — | D-058; 037 (R1) | Cambiano i testi del consenso e della revoca | **per il legale** (D-058) |
| A41 | **Cosa resta dopo «Elimina account»** (per esempio per segnalazioni alle forze dell'ordine) | — | D-058; 037 | Cambia il testo dell'eliminazione dell'account; **nessun testo dell'app deve promettere cancellazioni** | **per il legale** (D-058) |
| A42 | **Revocare deve essere facile quanto dare il consenso** (GDPR, art. 7, comma 3): la revoca ha un solo passo di conferma, invece delle due di «Torna ascoltatore»; l'azione sta a filetto e non si agevola. **Ipotesi di Luca, non un parere legale** | — | `BaAutorizzazioniTokens.revocaPassiDiConferma` e `revocaConFiletto`; D-058; 037 (R1) | Con più passi serve una pagina in più (un `assert` nel prototipo lo dice) | **per il legale** (D-058) |
| A43 | **Due frasi sui dati incoerenti**: la revoca dice «Quello che hai già detto resta fino a quando è stato elaborato per la moderazione, poi si cancella.» (`T.revocaP2`), P1 e P4 dicono «il testo resta per un periodo» (`T.paAvviso3`); il 037 e il brief vietavano di cambiarle | — | `testi.dart`; 013 (P1 `par3`, A3), 014, 002 | Un testo solo, d'accordo col legale | **per il legale** (D-058) |
| A44 | **La validità dei testi del consenso e della revoca** | — | D-058 | Cambiano i testi | **per il legale** (D-058) |
| A45 | **La pagina «Autorizzazioni» sta in Impostazioni → «Privacy e autorizzazioni»** (il profilo non esiste); **il passo facoltativo «Vuoi poter parlare?» viene sempre dopo il nickname** (anche con un invito); le frasi ferme dopo la revoca restano senza timer | — | `PaginaAutorizzazioni`, `PaginaVuoiParlare`; 037 (V1, G1); D-057 | Si sposta la pagina quando il profilo c'è | **aperta**: proposta (037c); il passo facoltativo è deciso (D-057, 30 novembre), i suoi testi sono nostri |
| A46 | **Debito dell'handoff: `BaPaginaAutorizzazioni` e `BaConfermaRevoca`** sono nell'Inventario 037 ma non sono costruiti | — | `lib/prototipo/pagine_autorizzazioni.dart` (compone `BaRigaImpostazione`, `BaFoglio.richiesta`, `BaPillola`); [componenti](componenti.md) | Si costruiscono in un task sul design system; la galleria e i test dei componenti conservano frasi vecchie come dati di prova («Torna all'ascolto» in `BaRigaImpostazione.azione`, «diventare partecipante» nei passi) | **aperta** (il 037c non tocca `design_system/`) |

## D. Le note di Design del consolidamento 3 (038)

Il consolidamento 3 è stato consegnato il 2 dicembre 2026 (`design/handoff/038/changelog.md`) e portato nel codice dal task 038c: ogni nota ha ora la risposta del design, con il numero del punto del changelog. Il nome delle note era provvisorio nelle versioni precedenti di questo file (il testo non era nella repo).


| # | Voce | (a) Domanda | (b) Dove | (c) Se la risposta è diversa | (d) Stato |
| --- | --- | --- | --- | --- | --- |
| A47 | **«Marta sta parlando»**: la frase sotto una riga dell'elenco arriva già composta | Claude Design | `BaRigaDen` (`riga_den.dart`); D-059 | — | **risposta ricevuta dal design** (038, punto 1) e **decisa (D-059)**: l'elenco, «Aperti ora» e «Proposti per te» dicono solo i numeri; i nomi restano nella stanza, nel richiamo e nell'invito. Portata nel codice dal 038c. Resta aperta A104 (il richiamo nomina una persona) |
| A48 | **Il titolo della riga di stato a 360 dp** | Claude Design | `BaRigaImpostazione.stato` (nell'Inventario del design si chiama `BaRigaStato`: vedi A107); `testi.dart` | — | **risposta ricevuta dal design** (038, punto 2): titolo «● Disponibile» e la frase nel sottotitolo; «Spegni» sotto da 1,3. Portata nel codice dal 038c, con test a 1,0, 1,4 e 2,0 (anche in tedesco) |
| A49 | **Aggancio 56 contro 48**: `BaScopertaTokens.aggancioAltezzaMin` (56) non era l'altezza di `BaPuntoAggancio` (48) | Claude Design | `BaPuntoAggancio`; `tokens.dart` | — | **risposta ricevuta dal design** (038, punto 3): vale 56 (il minimo di una riga di lista). Portata nel codice dal 038c: il componente usa il token, anche nel passo «Invita» di «Crea un DEN»; nessun valore di `tokens.dart` cambia (solo il commento) |
| A50 | **«Zona abituale» e «Temi» con «Salva» e «Non ora»** (31, N4 e Z4) contro il prototipo, dove valgono subito | Claude Design | `PaginaZona`, `PaginaScelta`; vedi A37 | — | **risposta ricevuta dal design** (038, punto 4): valgono subito, azione in fondo «Chiudi», frase «Le scelte valgono subito.» (Zona: «La scelta vale subito.»). Il changelog diceva «il codice è già così»: **non lo era** («Indietro» e nessuna frase); corretto dal 038c. Resta A106 |
| A51 | **«Lingue dei DEN»**: il 031 disegna i temi ma non la scelta delle lingue; il prototipo ha una pagina uguale a «Temi» e la chiama così perché «Lingua» è quella dell'app | Claude Design | `PaginaScelta`; 031 (N3) | — | **risposta ricevuta dal design** (038, punto 5): il nome è «Lingue dei DEN»; la pagina è uguale a «Temi». Il codice era già così (verificato con un test sull'albero) |

## E. Le altre voci aperte (decisioni, catalogo, tecnica)

| # | Voce | (a) Domanda | (b) Dove | (c) Se la risposta è diversa | (d) Stato |
| --- | --- | --- | --- | --- | --- |
| A52 | In quale rilascio arrivano home, connessioni, ascolto condiviso e radio | **1**, **4** | `DECISIONS.md` «Aperte» | Cambia la roadmap | **risposta ricevuta** (D-035, D-054: tutto gratuito in uscita, beta a uso interno); roadmap da definire |
| A53 | Come ci si connette con una persona (D-014); E06 «Essere seguiti» | **2**, **8** | `DECISIONS.md`; `FEATURES.md` (E06) | Il nome dell'azione e il flusso | **aperta**: D-039 indica i modi (link, mail, telefono, «segui/aggiungi», storico); flusso da definire |
| A54 | D07 «DEN programmati con orario», in conflitto con D-016 | **2** | `FEATURES.md` (D07) | Se solo creator o tutti | **aperta**: D-037 (opzione pensata per i creator, funzioni da valutare) |
| A55 | G02 «Disponibile a chiacchierare»: «serve la descrizione del ciclo» | **3** | `FEATURES.md` (G02) | La modalità di ingaggio | **aperta**: D-038 (da definire) |
| A56 | H01–H04, E11, B06 (IP-2: spot, abbonamento, ascolti dei creator); H03 in tensione con «mai un ascolto peggiorato per chi non paga» | **4**, **5** | `FEATURES.md` | — | **risposta ricevuta**: H03 escluso (D-036); sulle altre IP-2 nessuna risposta, in uscita tutto è gratuito (D-035) |
| A57 | G10 «Widget e Live Activity» (IP-3); D-025 (il microfono da blocco schermo si può solo spegnere) | **18** | `FEATURES.md` (G10) | Il meccanismo in produzione | **risposta ricevuta** (D-050: almeno mute/pausa, stop e next; non bloccanti in alpha e beta) |
| A58 | G11 «Scambio linguistico» (IP-5): dipende dalla politica sui minori | — | `FEATURES.md` (G11) | — | **aperta** (nessuna decisione) |
| A59 | Licenze per podcast e musica (D-017); sincronizzazione e microfono | **16**, **19** | `DECISIONS.md` | — | **risposta ricevuta** (D-048: Spotify e Apple Music lontani anni; D-051: podcast solo per i creator, non da subito) |
| A60 | Revisione umana dei passaggi segnalati (D-011); soglie della moderazione | **17** | `DECISIONS.md`; B1, B2 del design 027 | Le soglie | **risposta ricevuta** (D-049: avvisi al team sopra una soglia); soglie **aperta** |
| A61 | Le tre memorie dichiarate in alpha (regola 3 di `BaRegole`): tema, lingua, posizione | **14** | [regole](regole.md) | — | **risposta ricevuta** (D-046: si vedono con la beta; da definire) |
| A62 | L'avviso «nessuna conversazione si può riascoltare» e la registrazione del palco | **15** | D-004 | — | **risposta ricevuta** (D-047: solo post-produzione per i creator; l'avviso resta vero per gli utenti) |
| A63 | Quante proposte e quanti avvisi per Base e per Pro | **12** | nessun punto nel codice né nei prototipi | — | **aperta** (spiegata ma non decisa, dopo il lancio: D-035) |
| A64 | Dove si trascrive e con chi (team e legale, scadenze della sintesi tecnica) | — | `DECISIONS.md` «Aperte» | — | **aperta** |
| A65 | Tablet Android: con target 36 il blocco in verticale viene ignorato dai 600 dp in su; deroga fino al target 37 | — | `DECISIONS.md` «Aperte» | — | **aperta** (da decidere con lo sviluppo) |
| A66 | Regola del limiter oltre le due voci (`BaPresenzaTokens.limiterFattore` 1,12): provvisoria | — | `DECISIONS.md` «Aperte»; `tokens.dart` | Il valore | **aperta** (prova tecnica con tre o più voci vere) |
| A67 | Vibrazione: i pattern vanno provati su un iPhone e su un Android veri | — | `DECISIONS.md` «Aperte»; [produzione](produzione.md) | — | **aperta** |
| A68 | Suoni: `ba_mic_spento`, `ba_conn_persa`, `ba_conn_ripresa` esistono solo come specifica; chi li realizza non è deciso | — | `DECISIONS.md` «Aperte» | — | **aperta** |
| A69 | Traduzioni da far rivedere a madrelingua (inglese, francese, spagnolo, bozze tedesche) | — | `DECISIONS.md` «Aperte»; [produzione](produzione.md); [`docs/traduzioni/`](../traduzioni/README.md) | — | **aperta**; **da verificare** lo stato delle altre lingue per le chiavi nuove (vedi [produzione](produzione.md)) |
| A70 | Aggiornamento di Flutter: i delegati Material e Cupertino del file di traduzioni; i test sensibili ai tempi | — | `DECISIONS.md` «Aperte» | — | **aperta** |
| A71 | Il passo SMS (P3) è tratteggiato e rimovibile con la verifica tramite operatore | — | 013: P3 | — | **aperta**: **da verificare** se è un'ipotesi o una nota di design |
| A72 | La sostenibilità fino a 50.000 utenti attivi al mese non va verificata (rischio accettato) | — | D-012 | — | **senza domanda** |
| A73 | Palette chiaro e scuro (forse una terza con i colori del marchio): il design è solo scuro | **13** (fraintesa) | D-045; `tokens.dart` | — | **aperta** (D-045: da riallineare; da verificare con il design) |
| A74 | Nome visibile del sotto-DEN: «gruppo» e «Aspetta con altri» | — | D-054; [`GLOSSARY.md`](../GLOSSARY.md) | I testi | **aperta** (D-054: da approvare) |
| A75 | Blocco temporaneo dell'account (B1 bis): la durata e il testo | **17** | design 027: B1 bis; D-049 | La durata | **aperta**: D-049 prevede blocchi di 1 e 7 giorni; la schermata è un'ipotesi del 027 |
| A76 | Fasi: alpha con creazione dei DEN per chiunque, beta a uso interno con coda, sotto-DEN e alzata di mano | — | D-054 | — | **risposta ricevuta** (D-054) |

## F. I componenti e i test: voci tecniche delle consegne di codice

| # | Voce | (a) Domanda | (b) Dove | (c) Se la risposta è diversa | (d) Stato |
| --- | --- | --- | --- | --- | --- |
| A77 | Il foglio a più passi: focus sul titolo e regione viva possono far leggere il titolo due volte con TalkBack e VoiceOver (e lo stesso la pagina del prototipo: nome e titolo a fuoco) | — | `BaFoglioPassi`; `lib/prototipo/pagina_base.dart`; [produzione](produzione.md) | Si toglie una delle due | **aperta**: **da verificare** su dispositivo, non si può da qui (023a, 024a) |
| A78 | La primaria chiara di «Entra nel gruppo» (W1) e «Ho capito» (S1): il prototipo la vuole chiara; per `BaRegole` 1 «Entra nel gruppo» dovrebbe essere a filetto | — | `BaFoglioAspettaConAltri`, `BaFoglioCodaPiena`; [regole](regole.md) | Cambia la variante della pillola | **aperta**: da confermare con il design (023a, 032) |
| A79 | «Gestisci»: che cosa fa «Chiudi» in una sotto-vista e dove va il focus quando una riga sparisce | — | `BaFoglioGestisci`; [produzione](produzione.md) | Il comportamento | **senza domanda** (023b: lo decide chi usa il foglio; il prototipo torna al menu) |
| A80 | Gli invitati e i co-amministratori sono un `Widget` del chiamante: un elenco con ricerca in un foglio che scorre deve decidere come scorrere | **8** | `BaPassiCreazione.invitati`, `BaFoglioGestisci.coAmministratori` | Un elenco virtualizzato | **aperta**: oggi solo il punto d'aggancio, il problema è del pacchetto «persone e inviti» |
| A81 | «Persone bloccate»: la sagoma ha 44 nel 001, 32 nel codice; «sblocco in corso» e «sbloccata» non sono disegnati | — | `BaRigaBloccata`; 001 (5j) | Il diametro e i due stati | **aperta** (029: da disegnare) |
| A82 | Il permesso del microfono negato come riga di impostazione: nei prototipi è un foglio in stanza (Fase 2); la riga negata è ricavata dalle Notifiche del 004 | — | `BaRigaImpostazione.negata` e `.interruttore`; 004 | La riga del microfono e il suo testo | **aperta**: da confermare con il design (029) |
| A83 | Stati della struttura della stanza: si distinguono per il testo, non per l'aspetto (solo «disconnessa» è spenta); la riga di stato vuota non lascia spazio; il campione di presenze nella riga dell'elenco è fra i tagli | — | `BaIntestazione`, `BaRigaStato`, `BaRigaDen` | L'aspetto degli stati | **senza domanda** (029: proposte; l'anello su chi parla nell'elenco non c'è) |
| A84 | «Persona bloccata: {nome}» è l'etichetta per lo screen reader (il changelog 032 dice «Dario V.: bloccata»; quella stringa non esiste nel codice) | — | `lib/l10n/app_it.arb` (`presenzaBloccata`) | L'etichetta, solo in italiano | **senza domanda**: proposta (032c) |
| A85 | Sei etichette della galleria si leggono ancora come nomi nel codice (`${_statoCodice.name}`…): sono i nomi dei pulsanti che `galleria_test.dart` tocca | — | `lib/galleria/`; `galleria_test.dart` | Cambiarle vuol dire cambiare quei test | **senza domanda** (035: non cambiate) |
| A86 | Il foglio di revisione delle traduzioni è un CSV con «;» come separatore | — | `app/tool/revisione_traduzioni.dart`; [`docs/traduzioni/`](../traduzioni/README.md) | Il separatore | **senza domanda**: proposta (035; il brief dice solo «apribile in Excel») |
| A87 | «Aggiungi un co-amministratore» ha ancora il genere; il 036 lo dichiara eccezione dei nomi di ruolo e propone «Aggiungi chi amministra con te» | — | `BaRigaPersona`, `BaFoglioGestisci`; [`GLOSSARY.md`](../GLOSSARY.md) | Il testo | **aperta**: non applicata, decisione di Luca (036c) |
| A88 | Le secondarie della barra hanno 12 dp di riempimento orizzontale nel design, `BaPillola` ne ha 20 per tutte | — | `BaBarraAzioni`, `BaPillola.riempimento`; design 036 | Il riempimento | **senza domanda**: proposta (036c: parametro `riempimento`, default 20, la barra dà 12 alle secondarie) |
| A89 | In tedesco la barra del palco con «Altro» è già ripiegata a 1,0: 321,8 dp su 320 (misura con il font vero); il design dice «da 1,2» | — | `BaBarraAzioni`; `moduli/misure_font_vero.dart`; design 036 | Più spazio al tedesco | **aperta**: misura, non un valore; da guardare con il design |
| A90 | `BaMovimentoTokens.statico` usa `MediaQuery.of(context)` (tutti gli aspetti): ogni componente che lo chiama si ricostruisce anche per tastiera e dimensione | — | `tokens.dart`; `BaTouchable`, `BaAnello`, `BaGlifo`, `BaPresenza`, `showBaFoglio` | Usare `disableAnimationsOf` e `accessibleNavigationOf` | **aperta**: voce per il design (036c: `tokens.dart` non è stato cambiato) |
| A91 | `BaRichiestaPermesso` ha una frase sul perché e, facoltativa, una seconda più piccola (`fraseOpzionale`; dopo il rifiuto `fraseSeCambiIdea`) | — | `BaRichiestaPermesso`; 031 (N1, N2, Z1, Z2) | — | **senza domanda**: proposta (034) |
| A92 | Il tablet: a 744 dp la colonna della home resta di 512 e le sezioni non cambiano disposizione | — | 031 (a 744) | La disposizione | **aperta**: come nel design; da rivedere con le pagine (034) |
| A93 | Il menu della galleria è una riga che scorre | — | `lib/galleria/main_galleria.dart` | — | **senza domanda**: strumento di sviluppo, non prodotto (034) |

## G. Le proposte del prototipo navigabile dove i documenti tacciono

| # | Voce | (a) Domanda | (b) Dove | (c) Se la risposta è diversa | (d) Stato |
| --- | --- | --- | --- | --- | --- |
| A94 | **024a**: le impostazioni si aprono da una riga «Impostazioni ›» in fondo all'elenco e dall'«Altro» della stanza; «Esci» → l'elenco; «Esci da BA» → il login; il tocco di una riga entra come pubblico (D-006); il marcatore dice «PUOI PARLARE» o «IN ASCOLTO» (037c) | — | `lib/prototipo/`; [prototipo](prototipo.md) | I punti d'ingresso | **senza domanda**: proposte da confermare con il design |
| A95 | **024a**: il codice di prova (`123456` giusto, `000000` scaduto), il nuovo invio in attesa finché si scrive, «sto salendo» che non c'è, «Sblocca» immediato | — | `lib/prototipo/`; 013 (A2), 002 (1 bis), 001 (5j) | — | **senza domanda**: semplificazioni per non avere timer |
| A96 | **024b**: il palco pieno e la coda piena in due DEN diversi; la capacità di «Aspetta con altri» è un tasto del pannello; «Apri» simula il permesso dato; la creazione armata fallisce una volta; il DEN creato parte con due persone di prova; «Prossimo DEN» inattivo; l'ora fissa del posto conservato (P1 bis) non c'è; il banner non scompare da solo | — | `lib/prototipo/`; 015, 014, 027, 001 | — | **senza domanda**: proposte (024b) |
| A97 | **024c**: l'ingresso di «Aggiungi persone» è una riga nell'elenco; email e numeri di prova (`@example.it`, `320 000 000N`); «Invita con un link» apre un foglio di prova; chi manda il richiamo è chi ho scelto e io accetto (C5); il banner dell'invito è la notifica I1; chi non ha BA riparte dall'accesso intero; le frasi del 030 con «online» e «in un DEN» restano e il test le ammette una per una; P3 non si raggiunge | — | `lib/prototipo/`; 030 | — | **senza domanda**: proposte (024c) |
| A98 | **024d**: di partenza nessun tema e nessuna lingua sono scelti («Proposti per te» vuoto); un DEN non sta in due liste; il motivo è il tema, altrimenti la lingua | — | `lib/prototipo/stato.dart`; 031 (H1–H3) | — | **senza domanda**: proposta (024d) |
| A99 | **024d**: la disponibilità si spegne entrando in una stanza da qualunque via, con un cambio di stato | — | `StatoProto._alIngressoInUnDen` | — | vedi A31 |
| A100 | **024e**: di partenza i permessi sono «non chiesti» e «Non ora» vale come rifiuto; la richiesta della posizione parte dalla riga «Posizione attuale» e dal tasto «la home chiede la posizione» | — | `lib/prototipo/stato.dart`, `fogli_avvisi.dart`; 031 (N1, N2, Z1, Z2) | — | **senza domanda**: proposta (024e) |
| A101 | **024e**: l’avviso copre il tema e, dal 038c, la lingua; mai per un DEN privato su invito né per una persona | — | `StatoProto.denPerAvviso`; 031 (N3, N6, N6 bis) | — | **risposta ricevuta dal design** (038, punto 7): titolo il nome del DEN, frase «Si è aperto un DEN in italiano.», senza azioni; il numero di avvisi resta in A33 |
| A102 | **024e**: il «Vuoi passare di qua?» di un avviso da una stanza ha titolo «Si è aperto <DEN>» e nessuna finestra di secondi (D-042 la prevede solo per il posto liberato) | — | `lib/prototipo/strati.dart`; 015 (K6, K7) | — | **risposta ricevuta dal design** (038, punto 7, K6 confermato: titolo, frase «Vuoi passare di qua? Entri ad ascoltare.», nessuna finestra di secondi) |
| A103 | **037c**: le frasi ferme dopo la revoca restano finché non cambia lo stato (nessun timer); con la A si esce anche dalle code; la variante B dal tasto del pannello | — | `StatoProto`; `cornice.dart` | — | vedi A38 e A45 |
| A104 | **Il richiamo nomina una persona** («In Famiglia c'è Ciccio», D-059): resta perché Ciccio l'ha scelto (consenso per persona), ma è l'unico punto in cui un nome esce dalla stanza | Andrea, il legale | `testi.dart` (`bannerRichiamo`, `richiamoTitolo`); 031/038 | Il richiamo dice «Una persona che hai scelto è in Famiglia» | **aperta**: ipotesi di partenza, **resta il nome**, da riconfermare con Andrea (task 038, nota del design) |
| A105 | **038c**: un DEN dà **un solo avviso**: se corrispondono tema e lingua scelti, vale la frase del tema; la frase della lingua solo se corrisponde la lingua e non il tema | — | `StatoProto.avvisoPerTema`, `avvisoPerLingua`; `strati.dart` | La regola per i DEN che corrispondono a tutti e due | **senza domanda**: ipotesi di Luca; il design non la dice |
| A106 | **038c**: la frase introduttiva di «Temi» e «Lingue dei DEN» resta quella del prototipo («Scegli i temi che ti interessano: i DEN su quei temi compaiono in «Proposti per te».»); il design 031 N4 ha «Scegli i temi per cui vuoi un avviso.» | Claude Design | `testi.dart` (`temiFrase`, `lingueFrase`); 031 N4 | Si usa la frase del design | **senza domanda**: scelta di Luca, da segnalare al design; la frase «Le scelte valgono subito.» è come nel design |
| A107 | **Il nome `BaRigaStato`**: nell'Inventario del design è la riga «● Disponibile · Spegni»; nel codice è `BaRigaImpostazione.stato`, e `BaRigaStato` è un'altra cosa (la coppia «fatti / mie preferenze» della stanza, C2). Nessuna rinomina | Claude Design | `riga_impostazione.dart`, `riga_stato.dart`; Inventario | Si rinomina un lato o si dà un nome nuovo | **senza domanda**: discordanza di nome da tenere presente, vedi [componenti](componenti.md) |
| A108 | **038c**: nel K6 il changelog dice «Passa» a filetto e «Resta qui» alla pari; il codice ha «Passa» `attiva` e «Resta qui» `spenta` (hairline), come il 015 | Claude Design | `BaFoglioPassaDiQua`; `fogli_coda_test` | Si cambiano le varianti | **senza domanda**: da chiarire che cosa vuol dire «alla pari» |

## H. Il debito dei test: l'avviso `warnIfMissed` di flutter_test

L'avviso «pass `warnIfMissed: false` to `tap()`» compare **13 volte in otto file** nella suite di oggi (`flutter test` su `main` a `80f5530`); il numero e le righe si leggono dallo stack trace dell'avviso, non dalle chiamate che già passano `warnIfMissed: false` (quelle sono **silenziate** e non sono debito: sono 12, in nove file, tre in `prototipo_aiuti.dart`). Nessun avviso compare nei test del prototipo (`prototipo_*_test.dart`). I test passano e verificano l'effetto del tocco: il tocco arriva alla riga toccabile, ma **il centro del testo cercato non cade sul testo stesso** (misurato con `hitTestOnBinding` in `galleria_test.dart`: sotto il centro c'è la descrizione della stessa riga o il bersaglio che la contiene). Non è un buco di sicurezza. Nel task 034 furono corretti `moduli/galleria_stato_font_vero.dart`, `galleria_moduli/scoperta.dart` e, con una sola modifica all'aiuto condiviso `_tocca`, i 13 di `galleria_test.dart`. **Restano 13**, in otto file che non hanno un aiuto condiviso (ognuno chiama `tester.tap(find.text(...))`); non modificati:

| File:riga | Bersaglio cercato | Il test verifica l'effetto dopo il tocco? |
|---|---|---|
| `moduli/fogli_coda.dart:169`, `:172` | «Fammi entrare automaticamente», «Aspetta con altri» | sì: «ACCESO» compare 1 e 2 volte |
| `moduli/interruttore_riga.dart:85`, `:87` | testo «Fammi entrare automaticamente» (non il toccabile); parola «SPENTO» | sì: `valori == [true]` e `[true, true]` |
| `moduli/riga_consenso.dart:63`, `:71` | nome «Marta» | sì: `onCambia(true)` / `(false)` |
| `moduli/riga_persona_persone.dart:212`, `:215` | nome «Marta» | sì: `ultimo` vero / falso |
| `moduli/riga_valore.dart:59` | «Descrizione» | sì: `tocchi == 1` |
| `moduli/scelta_den.dart:88` | «Pubblico» | sì: `scelte == [1, 0]` |
| `moduli/scheda_persona.dart:88`, `:89` | «Blocca», «Segnala» | sì: `(blocca, segnala) == (1, 1)` |
| `moduli/touchable.dart:271` | `SizedBox` con la chiave `contenuto` | sì: nessun anello di focus, nessun focus |

**Dal task 038d i file che li contengono stanno in `app/test/moduli/` (i nomi sono già aggiornati qui, le righe sono le stesse; il numero resta 13: stessi file e stesse righe, riletti dallo stack trace prima e dopo lo spostamento).** La causa è dedotta dallo stesso schema (stessi componenti di `galleria_test.dart`), **non misurata uno per uno**. **Proposta** (task a parte, nessun `expect` tolto): un aiuto condiviso `test/aiuti_tocco.dart` con `tocca(tester, finder)` che tocca il `BaTouchable` antenato se c'è; mai `warnIfMissed: false` per tacere l'avviso. **Stato: aperta.**

## Da tenere presente

- **La suite ha un tetto di 65 s** sulla macchina di Luca (era 50, poi 60: oltre mille test servono circa +40 s ogni cento; 53 s con 1016 test, 40 s con 967 prima del 034). Se lo supera, le misure con il font vero (`misure_font_vero_test`, `galleria_stato_font_vero_test`) si separano in un secondo comando, con l'OK di Luca, e non si tolgono. Vedi [regole](regole.md). **Dal 038d** il costo da controllare è il numero di file, non i test: vedi [regole](regole.md).
- **Le ipotesi si tolgono prima del codice.** Il segno «ipotesi» sta nei prototipi; nel codice non c'è nessun segno. Il segno «ipotesi · da confermare» ha un token (`BaAccessoTokens.segno*`) ma nessun componente lo disegna.
- **Le risposte che cambiano un valore** lo cambiano in `tokens.dart` e nel suo test, in un task: vedi «Come si aggiunge un token» in [architettura](architettura.md).
- **Le risposte che contraddicono una decisione** (la 6 contro D-031 e la 10 contro D-011 sono ora D-041 e D-043; la 2 contro D-016 è ancora da definire, D-037; D-056 supera D-040) aprono una decisione nuova: l'assistente di codice si ferma e chiede, non decide.

## Appendice: le 19 domande della mail del novembre 2026

Gruppo **A** (1–5) serviva per proseguire; **B** (6–14): il lavoro procede con un'ipotesi ma una risposta evita rifacimenti; **C** (15–19): non blocca il prototipo ma serve prima della beta e dell'handoff. Le risposte di Andrea del 20 novembre sono D-035…D-054.

| N. | Gruppo | Di che cosa chiede | Risposta |
| --- | --- | --- | --- |
| 1 | A | Ordine di priorità dei pacchetti (scoperta, creator, podcast, abbonamento Pro con pubblicità) | In uscita tutto è gratuito, abbonamento e pagamenti sono post-produzione (D-035) |
| 2 | A | Creator: chi programma un DEN; le connessioni restano o sono dei creator | Programmare è per i creator, funzioni da valutare una a una (D-037); le connessioni restano (D-039) |
| 3 | A | «Disponibile a chiacchierare»: come funziona il matchmaking | Ti rende cercabile e invitabile; ingaggio da ragionare (D-038) |
| 4 | A | Abbonamento e sotto-DEN d'attesa: in quale rilascio; spot durante l'ascolto | Sotto-DEN d'attesa dalla prima beta, Pro dopo (D-035); spot escluso (D-036) |
| 5 | A | I documenti citati dal catalogo che non ci sono | Risposta con l'invio dei documenti; non tutti arrivati ([`docs/origine/`](../origine/README.md)) |
| 6 | B | L'ascoltatore entra in un DEN privato se invitato? | Sì, solo se invitato (D-041) |
| 7 | B | «Torna ascoltatore»: il numero resta verificato? | No (D-040); **superata da D-056** |
| 8 | B | Invitati di un DEN privato: da dove si scelgono | Link, mail, telefono, «segui/aggiungi», storico; «+» con suggeriti e ricerca (D-039) |
| 9 | B | Tetti: DEN aperti insieme, code contemporanee | Un solo DEN attivo; nessun limite di code in alpha e beta (D-042) |
| 10 | B | DEN pubblici senza amministratore: chi può terminarli | Due scenari (D-043) |
| 11 | B | Posto conservato e permanenza massima | «Ci sta», tempi da definire (D-044) |
| 12 | B | Quante proposte e quanti avvisi per Base e per Pro | Spiegata, non decisa (D-035) |
| 13 | B | La lista dei temi e delle lingue | Temi = argomenti, lingue dinamiche (D-045) |
| 14 | B | Memorie: tema, lingua e posizione abituale | Con la beta (D-046) |
| 15 | C | Registrazione del palco e avviso «nessuna conversazione si può riascoltare» | Solo post-produzione per i creator (D-047) |
| 16 | C | Spotify e Apple Music: ascolto sincronizzato | Lontano anni (D-048) |
| 17 | C | Moderazione: corsia veloce e revisione umana | Agente con punteggio e avviso al team; «Richiedi revisione» (D-049) |
| 18 | C | (Sviluppo) Live Activity su iPhone per spegnere il microfono a schermo bloccato | Non bloccante in alpha e beta (D-050) |
| 19 | C | (Sviluppo) Ascolto condiviso dei podcast | Solo per i creator, non da subito (D-051) |
