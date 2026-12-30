# changelog 055 · chiudere le voci aperte

> **Superato in parte dal 058:** i «126 dp» e i «54 dp non scomposti» non esistono (erano tarati sulla galleria); la fascia vera misura 92 dp. Le frasi della fascia sono del 058.


**`tokens.dart` non è stato toccato.** sha256 nel file dello zip: `cd0f9217500dce8e39b3fe4a483095572e350bae3ec8957a0d3ce53eb6cded4a` (uguale a quello della 056). Dove una risposta chiedeva un token diverso, è una proposta nella tabella «da chiarire».

Le decisioni non hanno numero: li assegna il registro del codice. Voce nelle decisioni consolidate: 5.X.

## Voce → decisione → note

| Voce | Decisione | Note |
|---|---|---|
| **A167** · il modello non coincide con il font vero | **Ricalibrato.** Senza fascia sbagliavo di 1–2 dp; con la fascia di **22 dp di diametro** | Vedi la tabella sotto. La fascia costa **126 dp di altezza**, non 63: 72 di fascia e 54 che il disegno non aveva. I 54 non sono scomposti (margini e cornice? da chiarire). Tabelle rifatte in `Palco 054.html`, decisioni (D-068), Inventario, GLOSSARY 054 e nota in `changelog_054.md` |
| **A168** · frase della fascia | **Definita in cinque lingue** | `Fascia lingue 055.html` e `screenshots/fascia-lingue-2.0.png`. Tedesco e francese vanno su due righe a 2,0 (fascia 91 dp) e reggono senza tagliarsi; a 1,6 e sotto una riga. Forma decisa qui; en, es, fr e de vanno ai madrelingua |
| **A171** · righe tolte alla vista a 2,0 | **Confermo la mia lista, con riserva** | Non ho `aperte.md`: confronto la mia lista con la tua riga per riga. Tolte o fuse a 2,0 (stanza compatta): riga di stato su due righe (fusa nella riga delle informazioni, 60 dp), «N in ascolto» (fusa, 44 dp), le tre bolle del pubblico (cedono), il microfono come riga a parte (sta solo nel testo del pulsante), la seconda riga della fascia (cede al nome per lo screen reader), i margini verticali del palco (16 dp, cedono per primi). **Restano:** «In corso», titolo, lucchetto, palco, azioni, «Altro» |
| **A172** · palco che scatta con un foglio aperto | **Confermato** | Il palco sta dietro lo scrim: un movimento non guardato e un secondo movimento (assestamento 320 ms) in contemporanea al foglio (240 ms). Con «riduci animazioni» è già così. **Condizione:** vale finché il foglio copre il palco; se sul tablet il palco resta visibile e non coperto, si anima come sempre |
| **A174** · microfono 260 o 140 | **140 ms.** La tabella 050 è allineata | 260 era una stima del 050, mai provata. Corretti `Personalita 050.html` e `.dc.html` (riga §9 e tabella del movimento). Nessun token nuovo |
| **A175** · le curve | **Barra: `curvaFoglio`, confermata. Microfono: lineare, confermato** | La barra di azioni non deve rimbalzare: `curvaScheda` ha il rimbalzo (1,2), `curvaFoglio` è la stessa senza. Il microfono cambia segno in 140 ms senza spostarsi: la curva non si vede e quella lineare non fa overshoot. Le altre due confermate: righe della home (200 ms) e blob del palco (320 ms) con `curvaAssestamento`. **Correzione al mio 056:** avevo messo `curvaScheda` per la barra e `curvaAssestamento` per il microfono: erano supposizioni, e sono sbagliate. Proposta di token nella tabella sotto |
| **A163** · «Cinema» | **Nessuna occorrenza** | Cercato in tutti i documenti (html, md, dart): «Cinema» non c'è. Restano gli otto temi di D-067. Nessuna icona nuova |
| **Documenti vecchi 001…047** | **Fatto nei testi; gli schermi non si ridisegnano** | Nel testo, «sabbia» come colore dell'interfaccia compare in due punti, corretti: Token (nome dei token) e Inventario («Disponibile»). Nei 18 documenti che disegnano la chiara in sabbia (001, 002, 004, 013, 014, 015, 027, 030, 031, 036, 037, 039, 040–044, 047) ho messo un avviso in testa: «la chiara di oggi è il giallo #FCD34D; fa fede tokens.dart». Non ho cambiato colori dentro i disegni: la sabbia vive ancora nei token dell'azione attiva (`sabbia300/900/950`), quindi un cambio di colore a tappeto sarebbe sbagliato |

## A167 · modello contro misura (8 persone, 2,0, compatta)

| Schermo | | Modello 054 | Misura (font vero) | Modello ricalibrato |
|---|---|---|---|---|
| 360 × 640 | senza fascia | 75 | 73 | 74 |
| 360 × 640 | con fascia | 54 | 32 (sfora) | 32 (31 grezzo, sfora) |
| 375 × 667 | senza fascia | 84 | 83 | 83 |
| 375 × 667 | con fascia | 63 | 41 | 40 |

Errore del modello: **1–2 dp senza fascia, 22 dp con la fascia** (modello 054). Il «sfora» di 360 × 640 è il valore calcolato (31) schiacciato sul minimo di 32; lo dico come deduzione dalle due misure, perché 73 − 42 = 31 e a 667 la perdita è esattamente 42.

Tabella ricalibrata, 360 × 640, 8 persone, diametro in dp (solo 2,0 è misurato; le altre righe sono stime del modello):

| Testo | Com'è, senza fascia | Com'è, con fascia | Compatta, senza fascia | Compatta, con fascia |
|---|---|---|---|---|
| 1,0 | 88 | 46 | 88 | 75 |
| 1,3 | 76 | 34 | 88 | 65 |
| 1,5 | 37 | no | 69 | no (27) |
| 1,6 | 50 | no | 83 | 41 |
| 1,8 | 45 | no | 79 | 36 |
| 2,0 | 40 | no | 74 | no (31) |

Altezza minima (360, 2,0, 8 persone, compatta; sagoma a 32 · a 50): senza fascia **514 · 568** (titolo a una riga), 554 · 608 (due), 596 · 650 (tre); con fascia **642 · 696**, 682 · 736, 722 · oltre 740. Prima: 510 · 564 e 574 · 628.

## Da chiarire

| Voce | Domanda o proposta | Perché |
|---|---|---|
| **A169** · 640 con la fascia | 640 non regge la fascia: mancano circa 3 dp con la frase su una riga e circa 21 con due righe (tedesco, francese). **Proposte, nessuna sul file:** (a) con la fascia visibile, sotto i 700 dp e da scala 1,8, il titolo del DEN su una riga con i puntini e il nome intero per lo screen reader; (b) un tetto ai caratteri del nome (014); (c) il minimo delle sagome a 28 solo con la fascia (**valore nuovo, è un token**). Consiglio (a), che non tocca i token e basta da solo per la frase a una riga | Il 32 è il minimo di tocco delle sagome: scendere sotto cambia una regola |
| **Costo della fascia** | I 54 dp oltre i 72 non sono scomposti. Se Code può dire dove stanno (margini, cornice che sporge di 8, spaziatura), il modello diventa esatto | Oggi è una taratura sulle due misure, non una spiegazione |
| **Stime** | Mancano le misure con il font vero a 1,3 · 1,5 · 1,6 · 1,8, a 744 e con 2 persone | Le tabelle fuori dal 2,0 e fuori da 360 × 640 / 375 × 667 sono del modello |
| **Proposta di token (A175)** | `BaMovimentoTokens.curvaBarraAzioniStanza = curvaFoglio` (oggi `curvaScheda`) e `curvaMicrofonoCambio = Curves.linear` (oggi `curvaAssestamento`) | Sono i due alias del 056 che erano supposizioni. `tokens.dart` non si tocca finché Luca non autorizza un altro intervento |
| **A171** | Confronto riga per riga con l'elenco di `aperte.md` | Non ho il file |
| **Testi della fascia** | en, es, fr, de ai madrelingua | Qui è deciso solo il senso e la forma |
| **Disegni vecchi** | Se si vuole la chiara gialla anche dentro i 18 documenti, è un giro a parte: non solo il colore, ma contrasti e stati da rivedere | Fuori da questo giro, e gli schermi sono storia |
| **Schermate del 054** | Le immagini in `handoff/054/screenshots/` mostrano ancora i numeri vecchi con la fascia; la pagina e le tabelle no | Per il brief le schermate di questo giro sono solo quelle della fascia nelle lingue |

## File cambiati

- `design/handoff/054/Palco 054.html` (ricalibrata), `GLOSSARY.md` e `changelog_054.md` (nota del 055)
- `design/handoff/055/` (nuova): `changelog_055.md`, `Fascia lingue 055.html`, `screenshots/fascia-lingue-2.0.png`
- `design/handoff/050/Personalita 050.html` e `.dc.html` (microfono 140 ms, lineare)
- `design/handoff/001…047` (18 `.dc.html`): avviso in testa
- `design/system/BA - decisioni consolidate.dc.html` (D-068 corretta, voce 5.X), `BA - Inventario componenti.dc.html`, `BA - Token.dc.html`
- `tokens.dart`: **non toccato**
