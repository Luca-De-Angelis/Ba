# changelog 058 · le misure vere della stanza e le voci che restano

`tokens.dart` non è toccato. sha256 nel file dello zip: `5f1643da306b6782e33f5167fe670e3e11dffb1c907d5d7a64b2f8e85a0dbfee` (uguale a quello della 057).

I numeri D-0xx li assegna il registro del codice: la voce nelle decisioni è 5.Z (e 5.X, 5.Y, D-068 corrette).

## Voce → decisione → note

| Voce | Decisione | Note |
|---|---|---|
| **A167** · ricalibra sulla stanza | **Fatto.** Vale la misura della stanza intera | Avevo preso come «font vero» i numeri della galleria (che ha l'indicatore, 36 dp in più). Il modello ora dà **76 · 40** a 360 × 640 e **85 · 49** a 375 × 667 contro le misure **76,0 · 39,4** e **85,9 · 49,3**: scarto sotto 1 dp. Il mio 057 prevedeva 33 e 42 dove il codice ha misurato 40,8 e 50,7 (circa 8 dp di scarto: il modello era tarato su un'altra schermata). **I «126 dp» e i «54 non scomposti» sono spariti:** la fascia misurata è 92 dp perché la frase del codice, a 2,0, va su due righe (73 di testo + 16 di margine interno + 2 di bordo), più 8 di margine sopra = 100 dp, cioè −36,6 dp di diametro. Corretti: `Palco 054.html`, D-068, 5.X, 5.Y, Inventario, GLOSSARY 054, nota in `changelog_054` (e un avviso in 055 e 057) |
| **A169** · il margine di 4 dp | **Tolto.** Nessun motivo per tenerlo | Il motivo era del mio modello: dava 33 dp e il margine serviva a passare i 32. Con la misura vera, 39,4 senza margine. Il margine ne aggiungeva 1,4 e rompeva il ritmo. Cade anche il «secondo passo» del 057 (il margine sotto le azioni da 16 a 12 dp). **La regola del titolo su una riga resta** (condizione: fascia visibile, area sotto i 700 dp, testo da 1,8) |
| **A171** · tre differenze | **(a) Corretto: tolgo i margini verticali dalla mia lista. (b) Confermato: il marcatore. (c) Confermato: «Salirai a microfono spento.»** | (a) I margini del palco (16 dp) non sono una riga: stanno nella catena di cessione di `tokens.dart` («i margini verticali del palco» cedono per primi) e non vanno nell'elenco «righe tolte alla vista». (b) Il marcatore («entra chiunque», «su invito») era una riga che il mio modello non aveva: confermo che si toglie dalla vista, ma l'informazione non si perde: **passa al nome del lucchetto**, «Aperto: entra chiunque» / «Chiuso: su invito». (c) «Salirai a microfono spento.» si toglie dalla vista **purché il fatto resti dove serve**: il foglio «Sali sul palco» lo dice prima di entrare (050: «Entri a microfono spento. Nessun nome, nessuna posizione.»; il testo del foglio è quello del codice), e lo screen reader lo legge nel nome del pulsante. **Elenco finale, a 2,0 compatta:** il marcatore, la riga di stato a parole, le tre sagome di «N in ascolto», «Salirai a microfono spento.», la seconda frase della fascia. Restano: «In corso», titolo, lucchetto, persone e cuffie con il numero, palco, fascia, azioni, «Altro» |
| **A168** · la forma delle frasi | **Una forma sola in tutte e cinque le lingue: dice chi ti sente** | Perché questa e non «tu parli al gruppo»: a 2,0 su 288 dp il tedesco «Du sprichst zur Gruppe» non sta su una riga, mentre «Gruppe hört dich» sì; con la forma di chi ascolta le dieci frasi stanno tutte su una riga e la fascia resta a 72 dp (con la frase del codice è 92). È anche il nome della fascia, «chi mi sente». **Tabella sotto.** `Fascia lingue 058.html` e una schermata |
| **A177** · «copre» | **Definito in misure** | Sotto. Valori dal modello ricalibrato: il codice calcola con le misure vere, la formula è quella che conta |

## A168 · le frasi e gli stati della stanza

| Stato | Fascia | Italiano | English | Deutsch | Français | Español |
|---|---|---|---|---|---|---|
| **gruppo** (parlo alla sala d'attesa; il palco non mi sente) | a filo | Ti sente il gruppo | Your group hears you | Gruppe hört dich | Ton groupe t'entend | Tu grupo te oye |
| **parola a tutti** (ho la parola e parlo a tutto il DEN; mi sente anche il palco) | piena gialla | Ti sentono tutti | Everyone hears you | Alle hören dich | Tous t'entendent | Todos te oyen |
| **gruppo con la parola** | a filo + tacca | come «gruppo» | come «gruppo» | come «gruppo» | come «gruppo» | come «gruppo» |

Le mie due frasi (a filo, piena) sono i due stati della tabella e **sostituiscono** quelle del codice: «Parli al gruppo di chi aspetta.» (due righe, 92 dp) e «Il palco non ti sente.» diventano rispettivamente la frase a filo e la seconda frase, che cede al nome per lo screen reader (frasi complete in `Fascia lingue 058.html`; it: «Ti sente il gruppo di chi aspetta. Il palco non ti sente.» / «Ti sentono tutti. Ti sente anche il palco.»). Lo stato «parola a tutti» non ha frase nel codice: è nuovo. **Regola:** una traduzione che a 2,0 su 288 dp non sta su una riga torna al traduttore; non si taglia e non si abbrevia. en, es, fr e de vanno ai madrelingua.

Con la frase a una riga (fascia 72, costo 80 invece di 100) le sagome a 2,0 salgono da 39,4 a circa **46** su 360 × 640 e da 49,3 a circa **55** su 375 × 667 (stime del modello, da misurare).

## A177 · che cosa vuol dire «copre»

**Definizione.** Il foglio *copre* il palco quando il bordo alto del foglio sta all'altezza della **metà del palco o sopra**: il foglio nasconde almeno metà dell'altezza del palco. Se ne nasconde meno, resta visibile più di metà del palco (dietro lo scrim, ma visibile) e il movimento si vede: il palco si anima come sempre.

Misure, tutte in dp dall'alto dello schermo, con `H` l'altezza dell'area dell'app:

- `h_foglio = min(altezza del contenuto, frazione · H)`, con la frazione di `BaAccessoTokens`: **0,8 sul telefono, 0,62 dal tablet** (larghezza ≥ 600).
- `y_foglio = H − h_foglio` (il bordo alto del foglio).
- Il palco è il **rettangolo che contiene le sagome** (non la scatola del palco): `y_palco` il bordo alto, `a_palco` l'altezza.
- **Coperto ⇔ `y_foglio ≤ y_palco + a_palco / 2`**, cioè `h_foglio ≥ H − y_palco − a_palco / 2`.
- Si valuta **nell'istante in cui il palco dovrebbe cambiare**, con l'altezza che il foglio ha o avrà (finale se sta salendo). Il foglio a più passi si rivaluta a ogni passo.

| Schermo · testo · stanza | palco (alto – basso) | metà | foglio minimo per coprire | foglio massimo (frazione · H) |
|---|---|---|---|---|
| 360 × 640 · 2,0 · compatta, fascia a una riga | 123 – 295 | 209 | **431** (67 % di H) | 512 (0,8) |
| 375 × 667 · 2,0 · compatta, fascia a una riga | 123 – 322 | 222 | **445** (67 %) | 534 (0,8) |
| 360 × 640 · 1,0 · com'è | 195 – 493 | 344 | **296** (46 %) | 512 (0,8) |
| 744 × 1133 · 2,0 · compatta | 261 – 691 | 476 | **657** (58 %) | 702 (0,62) |
| 744 × 1133 · 1,0 · com'è | 379 – 809 | 594 | **539** (48 %) | 702 (0,62) |

Lettura: **sul telefono** un foglio di altezza intera (fino a 0,8) copre sempre il palco; un foglio corto (sotto i due terzi a 2,0, sotto la metà a 1,0) **non** lo copre e il palco si anima. **Sul tablet 744** il foglio massimo (0,62) copre il palco solo se è quasi pieno (da 657 su 702 a 2,0): di solito **non** lo copre, quindi il palco si anima. Le posizioni del palco sono del modello (scarto sotto 2 dp sul palco misurato a 640 e a 667, non misurate sul tablet): il codice usa le sue.

## Da chiarire

| Voce | Domanda o proposta | Perché |
|---|---|---|
| **Frase a una riga** | Confermare che il codice cambi «Parli al gruppo di chi aspetta.» in «Ti sente il gruppo» (it) e che aggiunga lo stato «parola a tutti», che nel codice non c'è | La stima di +6,6 dp di diametro (46 contro 39,4 a 640) è del modello |
| **Misure con la frase a una riga** | Servono a 640, 667 e 744; e le scale 1,0 e 1,3 della stanza | Le stime fuori dai punti misurati portano la parola «stima» nella pagina |
| **Posizione del palco** | Le y della tabella di A177 vanno confermate con le misure del codice, soprattutto sul tablet | Il codice calcola con le sue; la definizione non dipende dai numeri |
| **Titolo a due righe a 640 con la frase a una riga** | Il modello dà 33 dp: regge, ma a un dp dal minimo; con la regola del 057 si sale a circa 46 | Per questo la regola resta anche se, con la frase a una riga, servirebbe solo con titoli a tre righe |
| **Schermate 054** | Le immagini in `handoff/054/screenshots/` mostrano ancora i numeri vecchi | Rifarle non era in questo giro |

## File cambiati

- `design/handoff/054/Palco 054.html` (ricalibrata sulla stanza), `GLOSSARY.md`, `changelog_054.md` (nota del 058)
- `design/handoff/055/changelog_055.md`, `design/handoff/057/changelog_057.md` (avviso), `Fascia lingue 055.html`, `Fascia lingue 057.html`, `Stanza 640 fascia 057.html` (avviso di pagina superata)
- `design/handoff/058/` (nuova): `changelog_058.md`, `Fascia lingue 058.html`, `Stanza 640 fascia 058.html`, `screenshots/`
- `design/system/BA - decisioni consolidate.dc.html` (D-068, 5.X, 5.Y corrette, nuova 5.Z), `BA - Inventario componenti.dc.html`
- `copie-di-lettura-md-058/` (decisioni consolidate e Inventario). `tokens.dart`: non toccato
