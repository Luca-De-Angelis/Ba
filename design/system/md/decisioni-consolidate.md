BA · brief di design · sostituisce il §7

# Decisioni consolidate sulla rappresentazione, lo stato e il movimento

Questo documento porta le **decisioni e le motivazioni**. La fonte di verità per i valori è **tokens.dart**: i numeri citati qui sono copie di lettura e, se divergono, vince il file.

Direzione scelta: impacchettamento adattivo con sagome irregolari. Perimetro alpha, tema scuro. Ogni valore qui è destinato a tokens.dart: dove manca un valore è dichiarato mancante, non lasciato al codice.

## 5.A  Accesso: si entra per ascoltare, il numero serve per parlare · task 013 · D-031

L'account di base è da **ascoltatore**: email, codice via email, onboarding con l'avviso su voce e testo (D-013), termini e privacy, nickname obbligatorio e «ho almeno 18 anni» (task 027, D-052), elenco dei DEN pubblici. Una sola azione per schermata. L'elenco mostra solo i DEN pubblici e il marcatore fermo «in ascolto», senza invito a cambiare. Numero, SMS e consenso a parlare non si chiedono più all'ingresso: sostituiscono il flusso 5a del task 001. Il codice ha gli stati sbagliato, scaduto e nuovo invio con attesa, ciascuno in una frase e con il segno «!»; l'attesa non ha un conto alla rovescia. La schermata dell'email lascia sotto l'azione il posto per «Continua con…» (A02, dopo l'alpha), senza essere ridisegnata.

**Diventare partecipante** (D-024, A03) si fa dalla stanza, in un foglio con un passo per volta: avviso su voce e testo, numero, codice SMS, consenso a parlare; poi si sale a microfono spento. Ogni passo ha una sola azione e «Non ora», senza conseguenze. Il passo SMS può sparire (verifica tramite operatore) senza ridisegnare gli altri. Il consenso cambia il tipo di account (D-040) e «Torna all’ascolto» è il cambio inverso, con doppia conferma; il caso del numero già verificato non esiste più. Un ascoltatore entra anche in un DEN privato, se invitato (D-041). Ipotesi aperte: età minima 18 con l'obiettivo di 16, e un nuovo accesso al cambio di tipo. Schermate: design/handoff/013/.

## 5.B  Creare e gestire i DEN · task 014 · D01–D04, D08 · D-005, D-007, D-011, D-024, D-031

**Creare.** Si parte dall'elenco con l'azione «Crea un DEN» (la home non c'è ancora). L'ascoltatore passa prima dal percorso «diventa partecipante» del 013 (avviso, numero, SMS, consenso), senza schermate duplicate. Poi un passo per schermata: tipo (privato o pubblico), nome, descrizione con tema e lingua, invitati (solo il privato), riepilogo con «Crea il DEN». Il DEN pubblico non ha un amministratore e lo modera l'app (D-011): la frase lo dice come un fatto. Per chi è ancora ascoltatore, il percorso del 013 cambia in due testi: l'avviso iniziale («Per creare un DEN bisogna diventare partecipante», al posto di «Vuoi salire sul palco?») e il consenso («Acconsento e continuo», senza «Salirai a microfono spento»); dopo il consenso si prosegue con la scelta del tipo. «Crea un DEN» nell'elenco e «Aggiungi un co-amministratore» sono pillole con filetto (BaRegole 1: la chiara solo dove l'app non può proseguire senza quel gesto). Il passo del nome porta il campo «Quando», spento e tratteggiato: è il punto di aggancio per D07 e non cambia il passo quando si accenderà.

**Dopo la creazione** chi crea entra nella stanza sul palco, a microfono spento (D-007). **Gestire.** Dalla stanza, il foglio «Gestisci» si apre dall'«Altro» della barra, solo per chi ha creato un DEN privato: descrizione, co-amministratori (uno nel Free, tre nel Pro: si mostra il limite, mai il livello), rimuovere una persona (D-005), terminare il DEN. Anche il DEN pubblico creato da un utente ha il foglio (D-043). **Sotto-DEN.** Un foglio con il nome e la regola; i membri si scelgono dopo, dalla stanza.

**Stati.** Limite di DEN attivi raggiunto (una frase, senza numero e senza spinta all'acquisto), creazione non riuscita, nome vuoto, nome già usato: ciascuno con una frase e un segno «!», mai il solo colore. Quattro ipotesi in attesa dei soci portano il segno tratteggiato: chi crea entra sul palco a microfono spento; la fonte degli invitati non è decisa (D-014); la lista dei temi è di prova; il numero di DEN attivi insieme non è deciso. Dedotte e segnate: chi crea il DEN crea i sotto-DEN, cosa succede dopo la rimozione, i nomi unici. Schermate: design/handoff/014/. Token: BaCreazioneTokens.

## 5.C  Coda e attesa · task 015 · C02–C06, B05 · D-007, D-025, D-029, D-034

**Code (C02).** Le code sono un fatto di sfondo: l'app non ne parla finché non serve. Una superficie minima, «Le tue code», dall'«Altro» della barra e solo quando si è in coda: una riga per DEN, con l'uscita «Esci dalla coda». Nessuna posizione, nessun conteggio e nessun numero massimo (non è deciso). «Mettiti in coda» porta l'interruttore «Fammi entrare automaticamente» (C04), spento: spento, la notifica porta alla stanza; acceso, si sale da soli. In entrambi i casi si sale sempre a microfono spento (D-007). Dal telefono bloccato la notifica non ha azioni sul microfono (D-025).

**Sotto-DEN d'attesa (C05).** Mentre si è in coda, un gruppo di chi aspetta, fino a 8, che non è il palco: si sente il DEN e si parla al gruppo. A scelta e non predefinito (ipotesi). Chi non ha questa capacità non vede la riga, né un'etichetta o un invito, e nessun altro vede se ce l'hai. Quando il posto si libera si lascia il gruppo e si sale a microfono spento.

**Posto conservato (C06).** Dopo la linea persa il microfono è spento e resta spento (D-029). Il tempo non promette mai più del reale e non è un conto alla rovescia: sotto i due minuti la banda dice «Il posto resta tuo ancora per un momento» (30 secondi, Free); da due minuti in su, un'ora arrotondata per difetto al minuto («fino alle 21:43», 3 minuti, Pro, ipotesi). La stessa banda regge entrambi i casi. Al ritorno: il posto c'era, si è sul palco a microfono spento; oppure è passato, si è fra il pubblico e la coda è proposta con una pillola con filetto. **Permanenza massima (B05, in revisione):** solo un punto di aggancio, tratteggiato, con un messaggio calmo («fino alle 22:40. Poi puoi rientrare») per chi sta fra il pubblico (ipotesi). Schermate: design/handoff/015/. Token: BaCodaTokens.

## 5.D  Aggiornamento dopo le risposte degli stakeholder · task 027 · D-040…D-054

**Vale questo, dove diverge dalle sezioni 5.A, 5.B e 5.C.** Registrazione: nickname obbligatorio, anche ripetibile, e «ho almeno 18 anni» come frase sopra «Accetto» (età minima 18, obiettivo 16: ipotesi). Consenso: cambia il tipo di account; «Torna all’ascolto» è un cambio di tipo con doppia conferma e, se si parla, si esce dalla stanza; può servire un nuovo accesso (ipotesi). Un ascoltatore entra in un DEN privato se invitato. Un DEN pubblico creato da un utente ha come amministratore chi lo crea, e «Gestisci» c'è anche per i pubblici.

**Coda.** Si partecipa a un solo DEN alla volta. Un posto offerto dura 30 secondi, detti come «pochi secondi», senza conto alla rovescia; alla scadenza si resta in coda (ipotesi). Se si è già in un DEN, non si entra da soli: «Si è liberato un posto in X, vuoi passare di qua?» con «Passa» e «Resta qui». Il richiamo («In Famiglia c'è Ciccio · vuoi passare?») è una notifica e non un annuncio in stanza; la riga nelle impostazioni c'è e resta spenta. In alpha e beta non c'è un limite di code: lo stato «non puoi metterti in coda» non esiste. La permanenza massima (B05) vale per ascoltatori e parlatori, con tempi da definire.

**Due schermate nuove.** Account chiuso (D-049): copre tutto, «Richiedi revisione» come unica azione, nessun ban lieve; il blocco temporaneo è un'ipotesi. Controlli a schermo bloccato (D-050): sul palco «Spegni il microfono» spegne e non può accendere (D-025), fra il pubblico «Pausa» e al ritorno si riprende dal vivo, «Esci» è lo stop, «Prossimo DEN» ha una fonte da definire (ipotesi). Schermate: design/handoff/027/. Token: BaSchermoBloccatoTokens, BaCodaTokens.postoOffertoFinestra.

## 5.E  Persone, inviti e richiamo (proposta) · task 030 · D-038, D-039, D-041, D-042

**Principio che non si rompe.** Nessuna schermata mostra o lascia dedurre che una persona è online o in un DEN senza il suo consenso esplicito. Niente contatori, niente stato «online», niente «visto da». Il richiamo parte spento.

**Aggiungere persone (D-039).** Il «+» apre una superficie con un campo che filtra (nickname, alias, email, numero) e chi si è frequentato di più. Una riga: sagoma, nickname, alias e l'azione. Proposte (ipotesi): l'azione si chiama «Aggiungi» e l'aggiunta è privata (l'altra persona non riceve un avviso); i nickname uguali si distinguono con un alias unico. Stati: nessun suggerito, nessun risultato (con «Invita con un link»), persona aggiunta, errore di rete. **Rubrica:** un foglio di permesso con due azioni alla pari, il rifiuto senza colpa, e «Dalla rubrica» con chi è già su BA, solo se ha scelto di essere trovato per numero.

**Chi può trovarmi.** Una riga nelle impostazioni con tre scelte (Nessuno, Chi conosco, Tutti), ciascuna con la sua conseguenza scritta. Valore di partenza proposto: «Chi conosco». Il profilo «pubblico» di «disponibile a chiacchierare» (D-038) è di un altro task. **Selettore.** Lo stesso selettore di persone serve per gli invitati (passo «Invita») e per il co-amministratore: ricerca, persone aggiunte, stato «nell'invito». Si può creare un DEN privato senza invitati e invitare dopo (ipotesi).

**Hai un invito (D-041).** Per chi ha BA: notifica (anche a schermo bloccato, senza azioni) e foglio «Invito di Marta a… · Entra · Non ora»; si entra ad ascoltare. Per chi non ha BA: mail o link, pagina d'arrivo web (ipotesi), accesso del 013 (email, codice, onboarding, termini con i 18 anni, nickname) e ingresso diretto nel DEN, senza passare dall'elenco. Stati: invito scaduto (7 giorni, ipotesi) e annullato.

**Richiamo (D-042).** Proposta: spento di partenza; un consenso per persona (chi puoi avvisare) e, dall'altro lato, la scelta di ricevere l'avviso (chi può avvisarti). Solo DEN pubblici. L'avviso dice che una persona è entrata in un DEN pubblico e solo allora: non si vede quando è online. Il richiamo come notifica è nel 015 (K7). Schermate: design/handoff/030/. Token: BaPersoneTokens.

## 5.AB  Lo stile Sipario nella sezione «Io», più sobrio · task 060 · 30/12/2026

**Decisioni (numeri da assegnare dal registro del codice).** tokens.dart non è toccato (sha256 5f1643da…bfee). Impostazioni e sottopagine, fogli collegati e account chiuso/sospeso/in revisione portano lo stile Sipario *più sobrio dell'ingresso*: stesso fondo e lavaggio indaco (grado più basso), logo a 64 dp (come all'ingresso), titolo titoloScheda su tutte le pagine (anche Chi può trovarmi e Zona, prima a 22), liste a una colonna senza scatole, raggruppate dallo spazio, senza testi nuovi. **Azioni:** la chiara è una sola e compare solo dove c'è un gesto da fare; «Revoca» e la chiusura dell'account restano a filetto (D-056), nelle conferme la chiara è «Non ora»; i secondari sono a filetto neutro, in colonna: nella sezione «Io» bastano due gradi (chiara e filetto). **Stato mai solo colore:** interruttore senza etichetta (pista gialla piena e pallino a destra quando è acceso), scelta con bordo spesso giallo e cerchio pieno o spunta gialla e parola, errore con «!» e frase. **Nuovi:** pagina «Lingue dei DEN» (stessa forma di Temi) e conferma «Esci da BA» (proposte, testi da approvare). Non toccati: schermo bloccato (B12), ingresso, home, stanza, splash, barra. Da chiarire e token proposti: design/handoff/060/changelog_060.md. Schermate: design/handoff/060/.

## 5.AA  Lo stile Sipario dal login alla pagina prima della home · task 059 · 30/12/2026

**Decisioni (numeri da assegnare dal registro del codice).** tokens.dart non è toccato (sha256 5f1643da…bfee). Le schermate d'ingresso A1–A7 hanno lo stile Sipario: fondo fondoApp, giallo \#FCD34D solo sulla chiara (una per schermata), titoli in Bricolage Grotesque (34 sulle pagine, 24 nel foglio), logo C22 in alto a sinistra, lavaggio di tinta indaco, lo stesso su tutte le schermate (opacità fino a .34), campi a riga sotto, frasi importanti con un filo bianco a sinistra, azioni secondarie tutte a filetto neutro e in colonna sotto la chiara. Testi, ordine e flusso non cambiano; la splash A0, A8, la home, la stanza e la barra non sono toccate. **Movimento:** nessuna transizione di pagina; lavaggio con assestamento, foglio A7 con foglio; «riduci movimento» = durate 0. **Stati:** mai solo colore (errore = riga corallo, «!» e frase; inattiva = filetto spento; attesa = frase, senza conto alla rovescia). Da chiarire e token proposti: design/handoff/059/changelog_059.md. Schermate: design/handoff/059/.

## 5.Z  Le misure vere, le frasi della fascia, che cosa vuol dire «copre» · task 058 · 30/12/2026

**Decisioni (numeri da assegnare dal registro del codice).** tokens.dart non è toccato (sha256 5f1643da…bfee). **A167:** vale la misura della stanza, non della galleria (la galleria ha l'indicatore, 36 dp in più); i tre numeri del 055 e del 057 sono corretti in D-068 e in 5.X, 5.Y. **A169:** il margine di 4 dp è tolto, la regola del titolo su una riga resta. **A171, righe tolte alla vista e lette dallo screen reader (compatta):** il marcatore («entra chiunque», «su invito»), la riga di stato a parole, le tre sagome di «N in ascolto», «Salirai a microfono spento.» e la seconda frase della fascia. Il marcatore passa al nome del lucchetto, «Aperto: entra chiunque» / «Chiuso: su invito»; «Salirai a microfono spento.» resta visibile nel foglio «Sali sul palco» e nel nome del pulsante. I margini verticali del palco non sono una riga: restano nella catena di cessione. **A168:** una forma sola in cinque lingue, quella che dice chi ti sente, una riga a 2,0 su 288 dp: «Ti sente il gruppo» · «Ti sentono tutti» (it), «Your group hears you» · «Everyone hears you», «Gruppe hört dich» · «Alle hören dich», «Ton groupe t'entend» · «Tous t'entendent», «Tu grupo te oye» · «Todos te oyen». A filo è lo stato «gruppo», piena è lo stato «parola a tutti»; il gruppo con la parola è a filo con la tacca. Sostituisce «Parli al gruppo di chi aspetta.» del codice. **A177, «copre»:** il foglio copre il palco quando il suo bordo alto sta all'altezza della metà del palco o sopra; formula e valori in changelog_058.

## 5.Y  640 con la fascia, e due alias · task 057, corretto nel 058 · 30/12/2026

**Decisione (numero da assegnare dal registro del codice), A169 · strada (a).** *Condizione:* la fascia «chi mi sente» è visibile, l'altezza dell'area dell'app è sotto i 700 dp e il testo è da 1,8 in su. *Cosa cambia nella stanza:* il titolo del DEN va su **una riga con i puntini in fondo**, con lo stesso corpo; nient'altro. *Screen reader:* legge il nome intero del DEN. *Misure del codice (058), titolo lungo su una riga:* a 360 × 640 le sagome stanno a 39,4 dp (40,8 con il margine di 4 dp del 057, **tolto nel 058**: aggiungeva 1,4 dp e rompeva il ritmo; con lui cade anche il «secondo passo» del 057); a 375 × 667 a 49,3; a 1,8 su 360 × 640 a 60,6. Senza fascia, sopra i 700 dp o sotto 1,8 nulla cambia. Non è un valore nei token. **Alias:** curvaBarraAzioniStanza = curvaFoglio e curvaMicrofonoCambio = Curves.linear, secondo intervento autorizzato su tokens.dart (applicato).

## 5.X  Chiusura delle voci aperte · task 055 · 30/12/2026

**Decisioni (numeri da assegnare dal registro del codice).** tokens.dart non è toccato (sha256 cd0f9217…ded4a). **A167 (corretto nel 058):** il modello del palco è ricalibrato sulle misure della stanza intera, non della galleria; i «126 dp» non esistono: la fascia vera è alta 92 dp con la frase del codice (due righe a 2,0), con 8 dp di margine sopra. **A168 (rivista nel 058, voce 5.Z):** una forma sola in cinque lingue, su una riga; la fascia è alta 72 dp come minimo e cresce con la frase, senza tagliare mai. **A172:** con un foglio aperto il palco scatta senza animazione, finché il foglio lo copre. **A174:** il cambio del microfono dura 140 ms come nei token; la tabella 050 è allineata (260 ms non era voluto). **A175:** la barra della stanza usa curvaFoglio e il microfono è lineare; chi ha bisogno di un token diverso lo trova come proposta in changelog_055. **A163:** restano gli otto temi di D-067 e «Cinema» non compare in nessun documento. **Documenti vecchi:** i 18 documenti 001…047 che disegnano la chiara in sabbia portano un avviso («la chiara di oggi è il giallo»); gli schermi non si ridisegnano. **Aperti (da chiarire):** A169 (chiuso nel 057, voce 5.Y) e A171 da confrontare riga per riga.

## 5.W  Consolidamento dei token provvisori · task 056 · 29/12/2026

**Decisione (numero da assegnare dal registro del codice).** Luca autorizza un solo intervento su tokens.dart, il solo, dopo il quale il file torna intoccabile: dare un nome ai valori che esistevano solo in un documento o come passo privato. Regola d'oro: nessun valore e nessun aspetto cambiano; nessun token è tolto o rinominato; le sei voci di D-064 restano. Entrano il 28 dp con nome pubblico (BaSpazioTokens.xxl28, usato da BaPresenzaTokens.glifo), i valori della splash 052 in una classe nuova (BaSplashTokens), le durate e le curve del movimento di Sipario (050 §9) in BaMovimentoTokens, e le soglie 1,3 e 1,8 della scala del testo in BaScalaTokens: due soglie 1,3 con due nomi (icone informative D-069, stanza compatta D-068). I tempi di Sipario non sono provati su dispositivo: stanno nei token con la nota «da provare su dispositivo». Logo e icone restano asset. Gli altri valori provvisori trovati nei documenti non entrano nei token: sono elencati in changelog_056, con la tabella dei valori da chiarire.

## 5.V  Metadati delle schede senza parole; il tema è un'icona · task 053 · D-067, D-068

**D-067 (Luca).** Le informazioni di una scheda DEN non hanno parole: «Aperto» e «N sul palco» restano il segno (lucchetto, persone con il numero) e il nome per lo screen reader. Il motivo «tema» (prima «Perché: tema Cucina») diventa l'**icona del tema**, a 20 dp, accanto alle altre due. I motivi che non sono un tema («In italiano», «Vicino a te») tengono la loro riga di testo. In ogni riga che scorre di lato tutte le schede hanno la stessa altezza. Gli otto temi (ordine del 014): Chiacchiere, Musica, Libri, Cucina, Notte, Sport, Lavoro, Imparare; un'icona per ciascuno, il nome accessibile è il nome del tema. Restano gli otto temi (la tessera «Viaggi» è tolta dalla home H1).

**Lucchetto e misura delle icone (task 053 e 054).** Aperto classico (gamba sinistra attaccata al corpo, arco aperto verso destra), chiuso A tutto a tratto; scelta di Luca, circa 10 pixel di differenza a 20 dp (A158 resta aperta). A160: le icone dei metadati **crescono a gradini con il testo, con tetto**: 20 dp (xl) sotto la scala 1,3, 24 dp (sp6) da 1,3, 28 dp (sp7) da 1,8 in su; vale per lucchetto, persone, tema e segnaposto. Nessun token nuovo.

**D-068 (Luca).** Il palco non scorre e la stanza non scorre, a nessuna scala: nessuna deroga alla regola 8. Il layout compatto con le sagome che scorrono (task 051) è ritirato. **Da testo 1,3 la stanza è compatta** (sotto, resta com'è): il titolo smette di crescere a 1,6 e da lì usa lo stile scheda (38,4); la riga di stato («N sul palco» e il microfono) si fonde nella riga delle informazioni, lucchetto · persone con il numero · cuffie con il numero («N in ascolto», senza le bolle del pubblico), e il microfono sta solo nel testo del pulsante; le azioni restano fisse in basso, «Altro» sulla riga di «Esci»; le sagome prendono il diametro che la scatola concede, fino a 32, mai «+N». La fascia «chi mi sente» è alta 72 dp come minimo e cresce con la frase: con la frase attuale del codice, due righe a 2,0, misura 92 dp con 8 dp di margine sopra. Con 8 persone a 2,0, misure della stanza intera con il font vero (058, A167): 360 × 640 dà 76,0 dp senza fascia e 39,4 con la fascia; 375 × 667 dà 85,9 e 49,3; 744 × 1133 dà 132 (la stanza com'era: 40 e sotto 32). 640 è l'altezza dell'area dell'app, barre di sistema escluse: regge la fascia (39,4 con il titolo su una riga); con il titolo a due righe le sagome scendono a 26 e sforano, e ogni riga di titolo in più ne chiede 40 dp. Deciso nel 057 e corretto nel 058 (A169, voci 5.Y e 5.Z). A157 è chiusa. Prova in design/handoff/054/.

## 5.U  Splash all'avvio: direzione A «Onda» · task 052 · 28/12/2026

**Decisione (numero da assegnare).** Luca sceglie per la splash, passo A0 del 013, la direzione A «Onda con pulsazione»: logo C22, un'onda che gira una volta intorno ai raggi e una pulsazione del logo (due volte, picco 106%), entrambe lunghe quanto la barra (1180 ms), barra sottile continua, uscita in 320 ms. B «Battito» e C «Voce» sono scartate e tolte dal pacchetto. Specifiche in design/handoff/052. Compare solo all'avvio dall'icona, circa 1,5 s, mai oltre 3 s, minimo 600 ms. Non applicate, in attesa di decisione: scala del picco (106%), durate (1500 · 3000 · 600 ms), dimensioni di logo e barra, curva della barra simulata, e il fondo \#0D0C0B (non è tra i primitivi di tokens.dart). A1 e i passi successivi non cambiano.

## 5.T  Sipario: l'aspetto di BA · task 050, 050b, 050c, 051 · D-064

**Decisione (D-064).** La direzione A «Sipario» è l'aspetto di BA, ed è nel codice (050c). Cambiano aspetto e tono; flussi, schermate e decisioni di prodotto restano. (1) **Un solo giallo, \#FCD34D**, quello del logo C22: è l'azione chiara (piena, con una luce leggera sotto) e il logo. L'ambra \#FFC247 della proposta 050 è sparita. (2) I titoli di home, stanza, hero e schede sono in Bricolage Grotesque 700 (T5); il resto resta Instrument Sans. (3) Il colore del DEN si stende sullo sfondo di schede e stanza (lavaggio, opacità .06–.34). (4) **L'anello di focus passa ad avorio** (#F4EFE8): su un bottone giallo un anello giallo non si vede. È una voce in più rispetto alla proposta del 050, aggiunta nel 050c. (5) Il file tokens.dart è stato toccato **solo per il 050c, per eccezione di Luca**: sei voci, sha256 371b17c58ca982ab9166d63eaa5e2af182735ce5e8a0daaf51652549da0884e3 (prima cb48c0d9…9fd32a).

**Home, come è stato deciso.** Barra in basso di sole icone; «Crea un DEN» al centro è la chiara. **Cerca non disponibile** (nessuna pagina decisa, A147). Persone porta ad «Aggiungi persone», Io alle impostazioni, senza profilo (A148). Le righe in fondo alla home sono tolte. D-055 (le righe «Aggiungi persone» e «Impostazioni» nella home) erano proposte «ancora aperte», non decisioni: nessuna decisione cambia, i due ingressi restano, con gli stessi flussi e le stesse pagine. Titolo «DEN» tolto dalla home; «Torna in stanza» confermata come etichetta (nessuna azione del codice la usa). «Riprovo io fra 8 secondi» resta, come in Fase 2 5f.

**Decisione di prodotto aperta (A146): «Di chi segui».** La riga della home mostra per nome chi, fra le persone seguite, è sul palco. Non c'è nei brief e non è una scelta estetica: presuppone un «seguire» e che la presenza sul palco sia visibile a chi segue. Nel codice ha dati finti ed è un'ipotesi. **Non è decisa**: se si tiene, cambiano 031 H1, Fase 2 (home), Inventario (BaSchedaDen), Glossario («Di chi segui») e questa pagina; da verificare 030 (esiste già un «seguire»?) e 027 e 037 (chi può vedere che sei sul palco). Il test D-059 conta solo le schede dei DEN, non questa riga. Se la riga cade, si tolgono riga e frase vuota e il resto non cambia.

**Aperte dal 050c:** A146 (sopra), A147 (Cerca), A148 (Io senza profilo), A149 e A150 (file originale del logo e licenze: il font è sotto OFL 1.1, verificato nel codice), A151 (movimento non applicato: salire sul palco, microfono, scorrimento, filtro; proposta del 051 in handoff/051), A152 e A153 (nel registro del codice). Prova in design/handoff/050/ e design/handoff/051/.

## 5.S  La principale chiara nei fogli · task 047

In un foglio con due azioni la principale è chiara e la seconda resta spenta (servizio) o attiva (alla pari); le voci di riga e le azioni sole non cambiano. Nella revoca (037 R1, D1, D3) la gerarchia è invertita: «Non ora» è chiara e «Revoca l'autorizzazione» è secondaria (spenta); non è alla pari. Non sono chiari i gesti distruttivi (014 G3 bis, G4). «Alla pari» vuol dire ora: principale chiara e seconda attiva (non più «stessa variante»). L'avviso di turno (5.R) è un caso della regola. Controllati e senza fogli a due azioni da cambiare: Fase 2, Stanza DEN, 001, 002 (già chiara + spenta), 027. Dettaglio in T9 ter. Prova in design/handoff/047/.

## 5.S bis  Notifica compatta e blocchi in pagina · task 048 · A141, A143, A145

**Decisione.** (A141) 015 K3 resta una notifica a sé, senza pulsanti: è la forma compatta dell'avviso del posto libero, la stessa di N1, N3 e N5 in forma espansa. Il tocco apre la stanza (K4); «Entra» porta sul palco senza passare da K4. (A143, rivista dal 049) I blocchi in pagina di Fase 2 non sono fogli: la principale è chiara e la seconda è spenta. «Apri le impostazioni» chiara + «Resto ad ascoltare» spenta; «Riprova adesso» chiara + «Esci dalla stanza» spenta (cambia una variante: era a filetto). Una sola chiara per schermata. (A145) Le note dei prototipi dicono ora ciò che è disegnato. Testo completo in T9 ter, nota 048.

## 5.R  L'avviso di turno come nell'allegato di Andrea · task 046 · A114

**Decisione.** Nell'avviso di turno (N1–N5) «Entra» è chiara (piena e luminosa), come nell'allegato di Andrea («Entra subito»); il testo resta «Entra». Dove il design si discosta da un brief di prodotto, vince il brief. **Era l'unica eccezione a BaRegole 1** («chiara solo dove la pagina non si supera senza il gesto»); dal 047 «Entra» è un caso della regola dei fogli (5.S: la principale di una superficie a due azioni è chiara). L'uscita («Esci dalla coda», «Esci dall'attesa») resta com'è (di servizio). **Nostro e dell'OS:** la chiara si disegna dove l'interfaccia è nostra (isola e attività su iOS, banner del prototipo); su Android, con le azioni standard di una notifica, l'aspetto dei pulsanti è dell'OS (Inventario, BaAvvisoTurno). **Gli altri avvisi non cambiano**; l'elenco è nel changelog del 046. Non toccati: A38, A104, A115, A117, A139 e i punti per il legale.

## 5.Q  Consolidamento 9 · task 045 · A139, A140

**«Esci dalla coda» (A139).** In BaRigaCoda è *spenta*: la riga è uno stato che informa e l'uscita è il «torna indietro» di una scelta già fatta, come «Esci» nella barra. «Sblocca», «Apri», «Rimuovi» e «Togli» sono attiva perché l'azione è lo scopo della loro riga. Il codice è già così; si corregge l'elenco del 044. **Francese (A140).** Spazio non separabile U+00A0 prima di : ; ! ? e dentro «»; mai U+202F. Una sola stringa francese nel design: «Personne bloquée : {nom}»; le altre sono nei .arb. Non toccati: A38, A104, A114, A115, A117 e i punti per il legale.

## 5.P  Consolidamento 8 · task 044 · A136–A138

**Voci uniche di riga (A136).** La regola del 043 vale senza eccezioni: «Apri» (BaRigaImpostazione.negata), «Rimuovi» e «Togli» sono attiva (filetto, testo pieno). Elenco completo in T9 bis e in design/handoff/044/. **«Persona bloccata» (A137).** Forma a prefisso in tutte le lingue: it «Persona bloccata: {nome}», de «Blockierte Person: {nome}», en «Blocked person: {name}», es «Persona bloqueada: {nombre}», fr «Personne bloquée : {nom}». **Il «!» a 1,2 (A138).** «! Nicht entsperrt», due righe a 1,2 con il «!» insieme a «Nicht»; soglia azioneSottoDa invariata. Non toccati: A38, A104, A114, A115, A117 e i punti per il legale.

## 5.O  Consolidamento 7 · task 043 · A131–A135

**Voce di riga (A131).** «Sblocca» e «Riprova» sono attiva (filetto, testo pieno): è l'unica azione della riga e non c'è una principale sopra; anche «Spegni» di BaRigaImpostazione · stato. **Errore in tedesco (A132).** «! Nicht entsperrt» (044: «! Entsperren misslungen» a 1,2 andava su tre righe con il «!» solo); l'italiano non cambia. **Introduzione (A133).** Sotto il titolo, come in Fase 2; a lista vuota solo «Non hai bloccato nessuno.». **Stanza DEN (A135).** Senza «da te»: «Persona bloccata: Dario V., sul palco» / «Blockierte Person: Dario V., auf der Bühne». **014 S1 (A134).** Un foglio sopra il percorso, «Ho capito» a filetto; stato futuro del Pro, non si costruisce. Non toccati: A38, A104, A114, A115, A117 e i punti per il legale.

## 5.N  Consolidamento 6 · task 042 · A126, A127, A129, A130

**«Ho capito» (A126).** A filetto se il foglio si chiude anche toccando fuori: 014 S1, 015 S1, 030 I3 e I3 bis. Chiara solo dove la pagina non si supera senza il gesto: 013 A3 (onboarding). **«Persone bloccate» (A127).** Una sola introduzione, quella di Fase 2; «Sblocco in corso» dal tocco alla risposta del server; errore di sblocco: «! Sblocco non riuscito» con «Riprova», la persona resta bloccata. **Fase 2 (A129).** Le due righe «P. Morandi» dicono «in giugno», in sans 14. **014 G2 bis (A130).** «Aggiungi un co-amministratore» al limite è a filetto: vale il codice, e la tabella delle 54 coppie si corregge. Non toccati: A38, A104, A114, A115, A117 e i punti per il legale.

## 5.M  Consolidamento 5 · task 041 · A121–A125

**«✓ Sblocco fatto» (A121).** Resta finché si lascia la pagina; nessun timer. Alla riapertura la riga non c'è più e, se era l'ultima, la pagina dice «Non hai bloccato nessuno.». **Coppie di azioni (A122).** Alla pari quando l'app offre una scelta; principale + servizio quando l'utente ha già scelto (prova: «Annulla»); consenso e revoca alla pari come eccezione (T9 bis; per la revoca superato dal 047, 5.S: gerarchia invertita). **Uscita di BaRigaCoda (A123).** Sempre sotto, a ogni taglia: il codice passa da un Wrap a una colonna. **Riga di «Persone bloccate» (A124).** Data approssimativa in sans 14 (non mono); la voce sotto da 1,3. **Titolo e corpo a 2,0 (A125).** Restano così: 32 e 32, distinti da peso e colore. Non toccati: A38, A104, A114, A115, A117 e i punti per il legale.

## 5.L  Consolidamento 4 · task 040

**Misure.** I titoli smettono di crescere a 1,6 (BaScalaTokens.maxTitolo). La pagina tedesca «Autorizzazioni» resta «Berechtigungen» (265 dp a 1,6). L'uscita di «Le tue code e attese» sta sempre sotto il nome e lo stato, a ogni taglia (vale il codice). A 2,0 il corpo (16) e il titolo di un foglio (20, fermo a 1,6) fanno entrambi 32 e si distinguono solo per il peso: accettato. In tedesco «Bühne verlassen» sostituisce «Von der Bühne gehen» e la barra si ripiega quando le secondarie non stanno intere: stima con 7,35 dp per carattere, da confermare con il font vero.

**«Alla pari» (T9 bis).** Così nel 040: stessa variante e stesso aspetto, attiva e attiva per K6 («Passa», «Resta qui»), R1 («Revoca l'autorizzazione», «Non ora»), W1 («Entra nel gruppo», «Non ora»). Dal 047 (5.S): principale chiara e seconda attiva per K6 e W1; R1 non è più alla pari, la gerarchia è invertita; S1 «Ho capito» è un'azione sola, a filetto. **Schermate e nomi:** invito scaduto e annullato (I3, I3 bis) sono fogli nell'app, pagine solo sulla pagina web d'arrivo; «Persone bloccate» ha la sagoma a 32 e due stati nuovi, «Sblocco in corso» e «✓ Sblocco fatto»; statico usa disableAnimationsOf e accessibleNavigationOf; nell'Inventario la riga «● Disponibile · Spegni» si chiama BaRigaImpostazione · stato, e BaRigaStato resta la coppia «fatti / mie preferenze» della stanza. Non toccati: A38, A104, A114, A115, A117 e i punti per il legale.

## 5.K  Code e attesa · task 039 · D-060 · estende D-042

**Coda e attesa.** Si aspetta un DEN pieno («In coda»: che si liberi un posto) o un DEN vuoto («In attesa»: che arrivi qualcuno), e su più DEN insieme: una attesa non esclude le altre. Resta un solo DEN attivo (D-042): gli altri generano solo avvisi. «Mettiti in attesa» sta accanto alla posizione di «Mettiti in coda»: nel DEN vuoto la barra ha «Sali sul palco» e, come secondaria, «Mettiti in attesa». La fascia «In attesa» dice la parola e la frase; l'uscita è «Esci dall'attesa». Una superficie, «Le tue code e attese», le elenca con l'uscita (nessuna posizione, nessun conteggio di posti, nessun timer). Il tetto resta ma non si mostra: il messaggio dice «Hai molte code aperte» e cosa fare; il valore è un parametro fra 10 e 20 (di partenza 15), BaCodaTokens.codeContemporaneeMin / Max / Partenza.

**L'avviso.** Due superfici di sistema, isola dinamica espansa su iOS e notifica espansa su Android (anche a schermo bloccato), con la struttura dell'allegato di Andrea: icona, titolo, frase, due pulsanti. Coda «Si è liberato un posto in {DEN}», attesa «C'è qualcuno in {DEN}»; azioni «Entra» (chiara, piena e luminosa: 046; dal 047 un caso di 5.S) e «Esci dalla coda» (o «Esci dall'attesa»), di servizio. Non nomina nessuno (D-059) e non mostra posizione né conteggio. «Entra» è un tap: si lascia l'altro DEN, si entra sul palco a microfono spento (D-007) e una frase lo dice; dal telefono il microfono non si accende mai (D-025). Toccare il corpo della notifica apre il foglio «Vuoi passare di qua?» (015 K6). **Chi non risponde:** dopo 30 secondi, o con l'avviso chiuso, si esce dalla coda e il turno va al prossimo (sostituisce 015 K4 bis, dove si restava in coda); alla riapertura un foglio lo dice come fatto fermo. Per l'attesa su un DEN vuoto, ipotesi: l'avviso va a tutti quelli in attesa, senza finestra né turno.

**Nomi di Andrea (proposte).** *Sul palco* è già il palco. *Spalla a spalla* = il sotto-DEN d'attesa (così «attesa» indica solo lo stato). *Sali / scendi* = «Sali sul palco» / «Scendi dal palco». *Entra / esci* = l'azione dell'avviso e «Esci». *Parla / ascolta* = «Accendi il microfono» e lo stato «in ascolto». *«Dovevi esserci!»* = solo la pagina web d'arrivo di un invito, mai negli avvisi (dice «ti sei perso qualcosa»: pressione). Tutti provvisori. Testi: design/handoff/039/testi.md. Schermate: design/handoff/039/.

## 5.J  Consolidamento 3 · task 038

**Nomi di chi parla.** Un nome non esce dalla stanza senza il consenso di chi lo porta. Nell'**elenco**, in «Aperti ora» e in «Proposti per te» la riga dice solo i numeri («2 sul palco»), mai «Marta sta parlando». Valgono i nomi solo (a) **dentro la stanza**, dove chi parla sa di essere ascoltato da chi c'è; (b) nel **richiamo** («In Famiglia c'è Ciccio»), perché Ciccio lo ha scelto persona per persona; (c) nell'**invito** («Invito di Marta»), perché è un gesto di Marta. Gli avvisi sui DEN (tema, lingua, apertura da una stanza) dicono il nome del DEN, mai una persona.

**Riga di stato.** Titolo di una o due parole, la frase nel sottotitolo: «● Disponibile» e non «Sei disponibile a chiacchierare». Altezza minima del punto di aggancio: 56 (il minimo di una riga di lista). Zona abituale e temi valgono subito, senza «Salva» e «Non ora». La scelta delle lingue si chiama «Lingue dei DEN», perché «Lingua» è quella dell'app. Testi confermati: «Per invitare Marta serve un DEN. Creane uno e Marta sarà nell'invito.»; avviso per lingua «Si è aperto un DEN in italiano.»; da una stanza «Si è aperto \<DEN\>» e «Vuoi passare di qua? Entri ad ascoltare.», senza finestra di secondi (D-042 la prevede solo per il posto liberato); riepilogo «Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.» e «Revoca» a filetto.

## 5.I  Autorizzazione a parlare · task 037 · D-056, D-057, D-058 · sostituisce D-040

**Vale questo, dove diverge da 5.A, 5.B e 5.D.** Chi ascolta può parlare al volo (D-056). Il consenso dà l'**autorizzazione a parlare**: non cambia il tipo di account e non richiede un nuovo accesso. Il flusso (avviso, numero, codice, consenso) si apre sopra il DEN, è sempre uguale e non si ridisegna (013 P1–P4, 014 R1–R2): cambiano i testi. Si aggiunge «Se ascolti soltanto, non registriamo niente.» e cade «Con il consenso il tuo account passa da ascoltatore a partecipante». Il tracciamento esiste solo quando si parla.

**Autorizzazioni e revoca.** Una pagina in Impostazioni → Privacy → Autorizzazioni (ipotesi: il profilo non esiste ancora) con il riepilogo (data e numero in parte nascosto) e «Revoca» a filetto, non luminosa: la revoca non si agevola. Senza autorizzazione, una frase e nessun tasto. La revoca sostituisce «Torna all'ascolto» (013 T1–T4) e ha **un solo passo di conferma** (ipotesi, da validare con il legale: GDPR art. 7 comma 3). La frase dice cosa succede e **nessun testo promette la cancellazione dei dati**: la revoca non cancella (D-058), il testo sui dati è provvisorio. Dopo una revoca si rifà il flusso completo. **Da dentro un DEN:** A «resta dentro in ascolto» (proposta principale; pro: nessuna espulsione, contro: serve fermare la voce) e B «esce» (pro: come nella mail di Andrea e più semplice; contro: uscita brusca). Decide Andrea con lo sviluppo.

**Registrazione (D-057) e nomi.** Veloce, con un passo facoltativo a fine registrazione: «Vuoi poter parlare?» con «Verifica il numero ora» e «Non ora» alla pari (dal 047 la prima è chiara); «Non ora» porta all'elenco in ascolto. Lo stato si dice in modo descrittivo: «PUOI PARLARE» e «IN ASCOLTO» nell'elenco e una frase nelle impostazioni, senza «ascoltatore» né «partecipante». Nessun nome nuovo: Andrea farà una lista. Schermate: design/handoff/037/. Token: BaAutorizzazioniTokens.

## 5.H  Scoperta (proposta) · task 031 · D-038, D-042, D-055

**Principi.** Nessuna persona è classificata. Nessuna schermata mostra o lascia dedurre che una persona è online o in un DEN senza il suo consenso: «Disponibile» è uno stato dichiarato da chi lo accende, mai rilevato, e porta sempre una parola. Nessun segno del pagante. Il tempo è solo «adesso»: nessun timer, nessuna serie.

**Home di chi ascolta (G01).** L'elenco del 013 diventa «Proposti per te» (con il motivo in una frase: tema o lingua) e «Aperti ora», con le stesse righe di DEN. Una sola azione in fondo, «Crea un DEN» con il filetto. Entrare in un DEN quando si è già in un altro apre «Vuoi passare di qua?» (015 K6). **Punti di aggancio:** G14, G07 e G13 sono sezioni in più sopra «Aperti ora», un titolo e righe di DEN o una riga di impostazione: la home non si ridisegna.

**«Disponibile a chiacchierare» (G02, D-038).** Un interruttore nelle impostazioni, spento di partenza, con la parola «Acceso» o «Spento». Acceso, il nickname e l'alias compaiono fra le persone che si possono invitare, solo per chi ti può trovare («Chi può trovarmi» non si allarga da sola: con «Nessuno» nessuno ti trova). Si spegne in un tocco e da solo quando si entra in un DEN: nessun timer, nessun conto alla rovescia. Chi ha più proposte non porta segni. L'invito è quello del 030 («Invito di Marta»). Le persone disponibili stanno in una sezione di «Aggiungi persone», in ordine alfabetico: nessun conteggio, nessuna classifica.

**Avvisi sui DEN (G09) e posizione (G15).** Gli avvisi sono per DEN su temi o lingue scelti, mai per persone (per quelle c'è il richiamo, spento). Entrambi i permessi hanno un foglio con rifiuto alla pari, uno stato dopo il rifiuto e uno stato «spento dal telefono». La posizione abituale è una zona, mai un indirizzo; senza GPS si usa la zona abituale e lo si dice; mai distanze da persone. **Ipotesi:** cosa vuol dire «trovabile e invitabile»; che «disponibile» si spenga da sola all'ingresso; dove si vedono le persone disponibili; la lista dei temi (di prova); la zona e il raggio fisso (G05, solo annotato); il numero di proposte e di avvisi; tema, lingua e zona abituale come memorie in più da dichiarare nell'informativa. Schermate: design/handoff/031/. Token: BaScopertaTokens.

## 5.G  Consolidamento 2 · task 036

**Regole nate dal codice** (T11 bis): le righe di una lista hanno la stessa disposizione da testo 1,3; i campi di una riga non vanno a capo e non spezzano una parola; la barra si ripiega appena una secondaria non sta su una riga, misurando. **Titoli:** 28 per una schermata che sostituisce tutto, 22 per una di un flusso o di impostazioni. **Nomi di ruolo:** «partecipante» è già neutro; «ascoltatore» e «co-amministratore» restano come termini di tipo di account, dichiarati come eccezione nel glossario, e non compaiono come predicato di una persona («sei ascoltatore» diventa «in ascolto», «Torna ascoltatore» diventa «Torna all’ascolto»). **Movimento:** il ripiego statico passa da BaMovimentoTokens.statico, anche con lo screen reader (T8).

## 5.F  Consolidamento del design · task 032

**Dove design e codice divergono, vale la decisione scritta nel changelog del task 032** (colonna «cambia il codice?»). Titolo di una schermata intera a 28 (titoloSchermata); azione dell'account chiuso larga come la colonna; azione di una riga di persona a raggio 24; secondarie della barra a 14 e larghe quanto il testo; curva del foglio senza rimbalzo (curvaFoglio); «Rimuovi», «Termina il DEN» e «Entra» con il filetto.

**Genere grammaticale.** L'interfaccia italiana non usa participi o aggettivi che dipendano dal genere di una persona nominata o di chi usa l'app. Si scrive «Invito di Marta», «In Famiglia c'è Ciccio · vuoi passare?», «✓ In lista», «Persona bloccata», «Sei dentro», «Sei sul palco», «Hai lasciato la coda». Gli accordi con un sostantivo (posto passato, persona aggiunta) sono ammessi, ma non accanto al nome di una persona. I nomi di ruolo (ascoltatore, partecipante, co-amministratore) sono termini del glossario: la forma neutra è una questione aperta.

## 7.1  Come si rappresenta una persona

La persona è rappresentata dall'**immagine che ha scelto**, usata come riempimento della sagoma assegnata dalla stanza. Le **iniziali su tinta assegnata** sono il ripiego. In alpha il ripiego è il caso dominante: è progettato come principale, e ogni stato deve leggersi identico nelle due varianti. Nessun nome visibile accanto alle presenze.

## 7.2  Colore e forma li assegna la stanza

Entrando in un DEN si riceve una tinta libera e una sagoma libera, valide finché si è dentro. Palette e repertorio di sagome sono **chiusi e disegnati**: nessun valore generato da hash dell'ID. Assegnare per stanza garantisce l'unicità dove serve e rende tinta e forma effimere come tutto il resto. Corollario: la forma non identifica una persona fra sessioni diverse, e non deve diventarlo.

## 7.3  Luminanza: il tetto vale anche per le immagini

Le presenze stanno nella metà bassa della scala di luminanza; la parte alta resta allo stato. Sui dischi il tetto è **luminanza relativa ≤ 0,18**, che garantisce iniziali bianche a 4,5:1 senza eccezioni. Con le sfumature il vincolo vale sullo *stop più chiaro*. Sulle immagini il tetto è un velo piatto rgba(8,7,6,.34) dentro la sagoma — un ColorFiltered, non un blur: qualunque foto smette di abbagliare al buio.

| Presenza   | stop chiaro | stop scuro | L (stop chiaro) |
|------------|-------------|------------|-----------------|
| indaco     | \#5257AC    | \#33367A   | 0,118           |
| terracotta | \#A83E2E    | \#6E251C   | 0,120           |
| verde      | \#23735A    | \#14473A   | 0,134           |
| ocra       | \#96621A    | \#5F3C0B   | 0,154           |
| blu        | \#2A6894    | \#1B4463   | 0,131           |
| magenta    | \#AC3765    | \#72203F   | 0,124           |
| oliva      | \#557426    | \#374A18   | 0,151           |
| prugna     | \#7A3080    | \#4E1F52   | 0,092           |

Otto tinte disegnate su dodici previste: le quattro mancanti vanno disegnate in Fase 2 nella stessa banda (L 0,09–0,16), non oltre. I valori di L sono calcolati, non stimati; vanno riverificati sul dispositivo con profilo colore reale.

## 7.4  Sagome irregolari

Raggi asimmetrici entro **±8% dal cerchio** (nessun raggio oltre 58% né sotto 42%): abbastanza per non leggersi come geometria, poco per non leggersi come illustrazione. Cinque sagome in repertorio, assegnate per posto. La sagoma è anche la maschera dell'immagine e il tracciato dell'anello. *Da verificare con volti reali*: se la sagoma più asimmetrica taglia mento o fronte, l'escursione scende a ±5% e la regola diventa "nessun raggio sotto il 46%".

## 7.5  Disposizione: la scala è del gruppo

Le presenze si impacchettano in posizioni irregolari, senza griglia e senza posti vuoti disegnati: **il palco non ha sedie, solo persone**. La dimensione dice quante sono, e appartiene al gruppo: dimensioni diverse fra persone sarebbero rango.

| Sul palco | Diametro  | Iniziali | Luce minima fra sagome          |
|-----------|-----------|----------|---------------------------------|
| 1         | 208 dp    | 61 dp    | —                               |
| 2         | 156 dp    | 46 dp    | 17 dp · *in diagonale a 360 dp* |
| 3–4       | 130 dp    | 38 dp    | 17 dp                           |
| 5–6       | 112 dp    | 33 dp    | 17 dp                           |
| 7–8       | **88 dp** | 26 dp    | 17 dp                           |

**Sul tablet, da 600 dp di larghezza, la scala cresce di una mezza volta**: 312, 234, 195, 168, 132, iniziali 92, 69, 58, 50, 39 (BaPresenzaTokens.scalaTablet). Rapporti, luce di 17 e fondo dei 32 restano quelli. Alla misura del telefono, a 744 dp il gruppo occuperebbe un terzo della larghezza: un tablet si guarda da più lontano, spesso appoggiato, e il palco deve leggersi a colpo d'occhio. Il palco prende la larghezza meno 2 × 32 e accetta fino a quattro presenze per riga (perRigaMax); a testo grande cede con la stessa catena del telefono.

## 7.6  Distanza minima: è un token, non un layout

Distanza fra i centri ≥ diametro + banda anello (5) + crescita al picco (4) + respiro (8) = **17 pt di luce fra le sagome**. È il vincolo che tiene l'anello di chi parla fuori dal vicino anche al massimo dell'escursione. Se l'algoritmo di impacchettamento scende sotto questa soglia, il segnale si degrada: la soglia va imposta al packing, non corretta a valle.

**Ricontrollato sulla baseline vera, che è 360 dp e non 375 pt.** Con 320 dp di larghezza utile, una fila di tre a 92 chiedeva 328 dp — otto di troppo, e a pagarli sarebbe stato l'anello del bordo esterno. **Il fondo della scala scende quindi a 88** (tre in fila: 316 dp, quattro di margine). Conseguenza sull'impacchettamento: la coppia a 156 non sta affiancata a questa larghezza e va in diagonale — è un vincolo del packing, non una scala nuova. Il conto per riga, la tabella dei casi e la formula stanno in *BA · Token*, T6 bis.

## 7.7  "Sta parlando": anello a doppio tratto

Chi parla porta un anello che segue la propria sagoma, reattivo al livello audio, distinto per **luminanza e movimento, mai per tinta** — la tinta è occupata dall'identità, e la luminanza è il canale che sopravvive a schermo piccolo, luce scarsa e daltonismo. L'anello porta con sé il proprio sfondo: keyline scura adiacente alla sagoma e tratto chiaro sopra, così il segnale non dipende dall'immagine sotto né da quella del vicino. Non è un tracciato d'onda.

**L'anello sta su due canali, non uno**, e la divisione viene dall'SDK (LiveKit). **Canale veloce**: comparsa e scomparsa, guidate da ActiveSpeakersChanged — un fatto booleano, che arriva presto e regge da solo tutto il significato. **Canale lento**: il respiro, guidato dall'ampiezza campionata a 500 ms — decorazione informata, non informazione. La conseguenza è un vincolo, non una preferenza: **il rilascio del respiro non può essere più corto dell'intervallo di campionamento**, o l'anello si sgonfia fra un campione e l'altro e si rigonfia al successivo, disegnando un dente di sega alla frequenza di campionamento che non ha più niente a che vedere con la voce. Se un giorno il canale lento non arrivasse, resta il veloce: ed è esattamente il ripiego statico del 7.16, non un caso in più da progettare.

**Il proprio livello va degradato al ritmo degli altri.** Il microfono locale è leggibile a qualunque frequenza, e sarebbe gratis far respirare la propria bolla più fluida di tutte: non si fa. La stessa forma avrebbe due comportamenti, e chi lo nota per primo è chi guarda se stesso parlare. Il livello locale si ricampiona a 500 ms come quello di chiunque altro.

|                 |                                                                  |
|-----------------|------------------------------------------------------------------|
| keyline interna | 3 pt · rgba(8,7,6,.92) · adiacente alla sagoma                   |
| tratto chiaro   | 2 pt · \#F5F1EC · esterno alla keyline                           |
| banda totale    | 5 pt · crescita al picco +4 pt                                   |
| inviluppo       | comparsa 70 ms, solo canale veloce · rilascio del respiro 600 ms |
| escursione      | scala 1,00 → 1,075 · opacità 0,28 → 0,95                         |
| implementazione | un ticker per schermata · CustomPainter con repaint: Listenable  |

## 7.8  Più voci insieme: un limiter sulla grafica

Con più voci contemporanee l'escursione di ciascun anello si comprime, così l'energia visiva totale resta costante: a due voci il massimo per anello scende a 1,042 di scala e 0,66 di opacità. **Oltre le due**, ciascun anello riceve l'escursione a una voce moltiplicata per 1,12/n, dove n è il numero di voci: l'energia visiva totale resta quella a due voci, e a otto voci ogni anello respira appena (BaPresenzaTokens.quotaEscursione). L'albero di Natale diventa impossibile per costruzione, non sconsigliato per buon gusto.

## 7.9  Voce mutata da me — vale per la sessione

La presenza **perde saturazione ma tiene una traccia della propria tinta** (esempio dichiarato, non un token: la prugna con mutataSaturazione e mutataOpacita si legge circa \#4A3F4A→#332B33; con immagine, velo al 66%), le iniziali restano all'80% e l'identità resta leggibile. Occupa comunque un posto sul palco. **Non ha anello, nemmeno ridotto**: l'anello significa "questa voce ti sta arrivando", e su una voce mutata direbbe il falso. La sua attività passa su un canale separato — un altoparlante barrato che si accende quando quella persona parla, per sola opacità (0,45 → 1 in 140 ms lineari), senza seguire il livello audio. Il glifo usa la stessa logica a doppio tratto dell'anello: casing scuro sotto la barra chiara. Vive solo sul palco: nelle bolle da 22 pt del pubblico sarebbe sotto la soglia di leggibilità, e lì resta la sola desaturazione. Si legge come "mutata", non come "punita".

## 7.10  Bloccata — permanente, ovunque, dichiarata

La presenza è **neutra piena** (#3D3B39→#2A2927, iniziali al 70%: la tinta scompare, l'identità no), porta un glifo diverso — cerchio barrato — e **nessun segnale di attività**. Entrando in un DEN dove c'è una persona bloccata la vedo *marcata, non nascosta*: il posto resta occupato e il palco resta contato correttamente.

Il blocco è **l'unica cosa che l'app ricorda di una persona per tua scelta, finché non la togli**: il testo trascritto resta per un periodo e poi va, il blocco resta. È un'eccezione dichiarata al principio dell'effimero: va scritta all'utente nel momento in cui blocca, non nascosta in un'informativa, e non protetta da un dialogo di conferma (un dialogo si chiude senza leggerlo). Ne segue un requisito: **l'elenco dei bloccati vive nelle impostazioni (§5.5), con sblocco**. Un'azione permanente senza un posto dove vederla e annullarla non è una preferenza, è una trappola.

## 7.11  Il pubblico

**Chi entra in un DEN sta nel pubblico**, e sale sul palco se c'è posto. Il pubblico è **un numero**, più al massimo tre bolle da 22 pt come campione stabile — non "ultimi connessi", che sarebbe una classifica e produrrebbe rimescolio in periferia. L'arrivo di qualcuno è un evento transitorio, non uno slot permanente. **Con poche persone il pubblico si legge allo stesso modo**: da una a tre il campione le mostra tutte e il numero coincide con le bolle ("1 in ascolto", una bolla); da quattro in su il campione resta di tre e il numero porta il resto. A quota zero la riga non si disegna, e costa zero. Nessun marcatore di stato a questa scala.

## 7.12  I nomi esistono, non si vedono

Nessun nome accanto alle presenze: il legame voce→persona lo fa l'anello, e si muta una voce solo mentre parla, quindi il flusso si chiude senza etichette. Il nome per esteso vive nella scheda al tocco e nel **livello di accessibilità**, che non è una modalità separata né un TTS proprietario: ogni presenza è un elemento semantico con etichetta completa ("Lucia C., voce mutata da te, sta parlando"), e i cambi di stato del palco sono annunci — sale, scende, entra, esce, voce mutata, bloccata. L'anello è decorativo per lo screen reader; il suo significato vive nell'etichetta. È anche l'unico posto dove lo stato è testo, e quindi va tenuto aggiornato come codice di prodotto, non come metadato.

È anche la ragione per cui **i sottotitoli, quando esisteranno, non porteranno etichette**: l'attribuzione la fanno tinta e anello, non un nome davanti alla battuta. A differenza della televisione, qui un indicatore dal vivo di chi parla esiste già. Nella prima versione non esistono; quello che si tiene aperto è solo la fascia nell'ordine di cessione e l'unicità della tinta sul palco (Fase 2, 5i).

## 7.12 bis  La fascia testo ha due sorgenti, non una

Quando la fascia esisterà, il testo che ci compare avrà **due origini e un solo componente**: il riconoscimento della voce di chi parla, oppure il **testo digitato da un partecipante che non può o non vuole usare la propria voce**. Attribuzione, permanenza e regole sono identiche nei due casi — un blocco alla volta, tinta e anello di chi lo produce, permanenza ricavata dalla velocità di lettura, nessuna etichetta. Non si costruisce niente ora: serve solo che **l'ingresso testuale non diventi impossibile dopo**, come per i sotto-DEN.

La distinzione che salva il §3, ed è precisa: il divieto riguarda **un canale testuale parallelo alla voce**, che competerebbe con essa — si scriverebbe mentre un altro parla, si leggerebbe invece di ascoltare, e resterebbe una cronologia. Il testo usato *al posto della propria voce*, da chi occupa un posto sul palco, non è un canale parallelo: **occupa lo stesso turno che occuperebbe parlando**, non scorre, non si risale, non lascia cronologia. Non aggiunge un canale, usa quello che c'è in un'altra forma.

Le condizioni perché resti vero sono tre, e sono le stesse che tengono in piedi i sottotitoli. **Il posto sul palco è la condizione d'accesso**: chi è nel pubblico non scrive, come non parla. **La fascia è unica e sequenziale**: scrivere non consente di sovrapporsi a chi sta parlando, perché due blocchi insieme non esistono. E **non esiste un campo di scrittura permanente a schermo**: si scrive quando è il proprio turno, non si tiene una tastiera aperta accanto alla conversazione — una casella sempre presente *sarebbe* il canale parallelo, come che la chiamiamo.

## 7.13  Il tocco su una presenza

Apre una **scheda breve, non una schermata profilo**: nome per esteso, stato, e tre azioni — *muta questa voce*, *blocca* (con la sua conseguenza scritta accanto), *segnala*. Nessun preferito, nessuna azione utente-utente, nessuna storia. La scheda esiste per dire chi è e per regolare cosa sento, poi si chiude. Fuori perimetro alpha: automoderazione, amministratore del DEN, follow, sottogruppi.

## 7.14  Intestazione della stanza

Nome del DEN e, nelle stanze pubbliche, il marcatore entra chiunque: è una previsione sociale — *chi può arrivare* — perché regola cosa dico, non un lucchetto. **Le stanze private non portano alcun marcatore**: l'assenza è l'informazione. La riga di stato del palco separa due livelli: il fatto della stanza ("5 sul palco") sopra, le mie preferenze ("per te: 1 mutata, 1 bloccata") sotto e più deboli. Non si mescolano mai su una riga sola.

I marcatori restano due in elenco — entra chiunque e su invito — più, in beta, rimosso sulla riga spenta. **Nessun marcatore nomina il trattamento della voce**: è una questione tecnica accettata alla registrazione e, come il trattamento dei dati, non si ridichiara a ogni conversazione. Una stanza non decide nessuna impostazione di chi entra.

## 7.15  Movimento: perché è così poco, e dove sta la specifica

**La specifica del movimento sta in un punto solo: *BA · Token*, T8.** Cosa si muove, per quanti millisecondi, con quale curva, cosa deve restare fermo, e cosa non può muoversi insieme a cos'altro. Le due tabelle che stavano qui e nel 7.15 bis sono state fuse là e questo paragrafo tiene solo le ragioni: due copie di una durata divergono al primo ritocco, e la copia sbagliata è sempre quella che qualcuno legge.

**Perché è poco.** Il rischio da evitare non è la batteria ma il throttling termico: quando il telefono scalda, la prima cosa che degrada è l'audio — l'unica non negoziabile. L'anello resta l'unico movimento continuo ammesso, perché è l'unico che porta un'informazione che cambia da sola.

**Perché l'arrivo di una persona non si celebra.** Nessun suono, nessun annuncio, nessuna animazione d'ingresso: le presenze compaiono e spariscono. Il solo effetto ammesso è il re-incastro, che è la conseguenza geometrica dell'arrivo, non la sua celebrazione.

**Perché la scala cambia per tutti insieme, chi parla compreso.** Una presenza più piccola delle altre, anche solo per qualche secondo, si legge come rango. Le soglie non si toccano: si governa la *frequenza* con cui si assesta, con l'attesa a conteggio fermo — il viavai produce un assestamento solo. Le alternative scartate (animare ogni ingresso, o cambiare scala a scatto) sono disegnate al §5g del documento di fase 2, con il motivo dello scarto.

Il ripiego senza movimento non è una versione ridotta di questo: è il 7.16, e comunica gli stessi stati.

## 7.16  Fallback statico di prima classe

Con movimento ridotto, screen reader attivo o degrado termico, gli stessi stati si comunicano senza alcun movimento: l'anello resta fermo sul valore alto (chi parla è l'unica presenza cerchiata), il glifo di una voce mutata resta acceso mentre parla, il re-incastro diventa istantaneo. Nessuno stato dipende dall'animazione per esistere: l'animazione ne è la resa continua, non la definizione.

## 7.17  Sul palco, microfono spento: un disco, non un colore · task 002

Si sale sempre a microfono spento (D-007), quindi è lo stato più comune sul palco. Si segna con un disco da 28 dp o più all'angolo in basso a destra della sagoma, con un microfono barrato; le tinte e le iniziali restano al 100%. Si distingue dalla voce mutata (§7.9: desaturata, altoparlante barrato) e dalla bloccata (§7.10: neutra, cerchio barrato) anche in scala di grigi, perché cambiano forma e glifo, non solo colore. La mia sagoma ha il disco chiaro (azione chiara) e le altre scuro: fra più dischi trovo il mio. Per me l'azione «Accendi il microfono» è piena e sta nella metà bassa; a microfono acceso il segno scompare e l'azione diventa «Spegni». Chi è nel pubblico vede «Sali sul palco» come azione piena e, se il palco è pieno, «Mettiti in coda» (beta). Un ascoltatore che vuole salire rivede l'avviso su voce e testo, dà il consenso e sale a microfono spento (D-024); se rifiuta torna com'era, senza messaggi. Il palco vuoto dice «Il palco è libero. Puoi salire quando vuoi.»: nessun conto, nessuna sedia vuota. Suono e vibrazione: design/handoff/002/suono-e-vibrazione.md.

## 7.18  Chi mi sente adesso, la parola · task 002

Nel sotto-DEN una fascia sta sempre fra il palco e le azioni e dice a chi parlo: *a filo* (bordo sottile, nessun riempimento, il palco in una cornice) se parlo al mio gruppo di otto; *piena* (azione chiara) e senza cornice se ho la parola e parlo a tutto il DEN. La fascia non è un avviso che sparisce: se dopo trenta secondi una persona può dimenticarsene, il design non ha funzionato. Chi ha la parola porta una tacca sotto la sagoma; il segnale della parola ricevuta arriva a tutti e otto nello stesso istante, programmato dal server e non sul tempo di arrivo, con la forza del microfono acceso. Con «Parla solo al gruppo» la parola resta (tacca e frase lo dicono) ma fascia e cornice tornano a filo. La cornice sta fuori dalla scatola che il layout passa al palco, nel margine dello schermo (sporge di 8 dp): non riduce la larghezza disponibile. A 360 dp otto presenze a 88 chiedono 316 su 320 e non c'è niente da cedere. La parola revocata è una frase di fatto, senza colore. Sono funzioni, non status: la tacca è l'unico segno e non porta titolo.

## 7.19  Barra e scheda accolgono funzioni nuove · task 002

Barra delle azioni: tre posti, un primario e due secondari; dalla quarta azione compare «Altro», che apre un foglio con le rimanenti. «Esci» e «Scendi dal palco» hanno un posto fisso, e il controllo del microfono sta sempre in uno dei tre posti: non finisce mai in un menu. Scheda di una persona: tre fisse (muta questa voce, blocca, segnala) e un gruppo sotto un filetto per le nuove, che cresce verso il basso e scorre. Valgono a 360 e a 744 dp senza cambiare numero di posti. Con testo grande scorre ciò che sta sopra le azioni (T11).

## Beta — da non precludere

Quello che segue **non si costruisce in alpha**: nei DEN pubblici non ci sono amministratori, quindi nessuno può rimuovere nessuno. Esisterà con i DEN privati, e niente di ciò che si costruisce ora deve impedirlo.

## 7.10 bis  Rimosso da un DEN — la memoria è della stanza, non mia · beta · da Fase 2, 5j

In un DEN privato, chi lo ha aperto potrà rimuovermi. Nel momento in cui succede la stanza si chiude e resta una frase ferma — *“Non sei più in Fra due turni. Non puoi rientrare.”* — senza motivo inventato, senza dialogo di conferma, senza appello: **il motivo non lo abbiamo e non lo chiediamo**, e un appello in alpha sarebbe una promessa che nessuno può mantenere. L'uscita è hairline, non azione chiara: qui l'app potrebbe riportarmi in elenco da sola, quindi non le serve un colore per chiedermelo (regola 1).

In elenco la riga **resta, spenta e inerte**, con il marcatore rimosso: una porta chiusa si vede, altrimenti sembra un guasto e si ritenta. **Non è un blocco e non si somma al blocco:** il blocco è mio verso una persona e vale in ogni DEN, la rimozione è di una stanza verso di me e vale in quella stanza — chi mi ha rimosso non entra fra le persone che non sento, perché non l'ho deciso io. Le impostazioni tengono le due cose nella stessa schermata (§5.5), in due gruppi: *dati da te*, con **Sblocca**, e *ricevuti*, **senza nessuna azione**. In alpha quella schermata si chiama **Persone bloccate** e ha un gruppo solo, con Sblocca: il gruppo *ricevuti* si aggiunge sotto, in beta, senza rifarla. È l'asimmetria a dire la differenza; un pulsante inattivo suggerirebbe che da qualche parte c'è un modo. Stesso tempo sfocato del blocco (“in aprile”, “stasera”).

## Cosa resta aperto — e va deciso su un telefono vero

1.  **Il ritaglio delle sagome su volti reali.** Se taglia mento o fronte: asimmetria a ±5%, nessun raggio sotto 46%.
2.  **Il glifo della voce mutata che parla a 375 pt e 20% di luminosità.** Se sparisce, si ingrandisce da 28 a 32 pt — non si colora: la tinta è occupata.
3.  **Il tetto di luminanza sulle immagini** provato su una foto molto chiara e una molto scura. Se una foto scura diventa illeggibile, il velo va calcolato sulla luminanza media dell'immagine: più codice, da sapere prima.
4.  **Otto persone su un 360 dp reale.** Tre a 88 in fila lasciano 4 dp di margine: se sul telefono l'anello del bordo esterno tocca comunque il vuoto laterale, il fondo scende a 86 — non si stringe la distanza fra i centri, che è ciò che protegge il segnale.
5.  **Il respiro dell'anello con campioni veri a 500 ms.** Un rilascio di 600 ms è calcolato, non visto: su rete instabile i campioni arrivano in ritardo e il respiro può risultare a scatti. Se accade, il rilascio sale (non scende), o il canale lento si spegne — il veloce resta e dice la stessa cosa.
6.  **Il DEN vuoto a 208 pt.** Una presenza sola molto grande può leggersi come generosa o come pomposa. È la schermata che vedrà quasi ogni tester.
7.  **Che lavoro resta al colore** (§8.5) quando le immagini diventano dominanti: sul palco la tinta perde il suo compito e sopravvive solo nel ripiego. Il candidato è la stanza, non la persona.
8.  **In v1 chi ha bisogno di leggere non ha niente.** Rinviare i sottotitoli è un costo, non un pareggio: va detto agli invitati dell'alpha, non scoperto dai loro silenzi. Da verificare che la fascia riservata (Fase 2, 5i) basti davvero ad accoglierli poi senza rifare la stanza.
9.  **L'effimero si dice in tre punti, non in stanza.** L'avviso su voce e testo sta nell'onboarding, nel consenso a parlare e in fondo alle impostazioni; la stanza non porta marcatori. Da verificare con i tester che basti averlo letto lì.
