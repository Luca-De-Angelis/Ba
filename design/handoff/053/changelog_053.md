# Task 053 · Icone dei temi, lucchetti e metadati delle schede DEN (secondo giro: punti 6 e 7)

Data: 28/12/2026 · Direzione Sipario · Solo design, nessun codice Flutter.

## Verifica di `tokens.dart`

`design/system/tokens.dart` è quello del 051, **invariato**. Hash calcolato sul file dentro lo zip:

`sha256 371b17c58ca982ab9166d63eaa5e2af182735ce5e8a0daaf51652549da0884e3` (uguale a quello atteso). Nessun colore nuovo, nessuna animazione.

## File cambiati

| File | Che cosa |
| --- | --- |
| `design/handoff/053/Icone temi 053.html` | **Nuovo, rifatto nel secondo giro.** Sezioni: 1 le otto icone · 2 lucchetto aperto e chiuso, varianti A e B · 3 la scheda DEN a 375 e 744 dp, a testo 1,0 · 1,5 · 2,0 · 4 le icone crescono con il testo (A160) · 5 pagina Temi · 6 costo. |
| `design/handoff/053/icone/` | **Nuovo.** Un SVG per icona (`tema-chiacchiere.svg` … `tema-imparare.svg`, griglia 24, `currentColor`) e `temi.svg` con tutte, come simboli. Secondo giro: `lucchetto-aperto-A/B.svg`, `lucchetto-chiuso-A/B.svg` e `lucchetti.svg`. |
| `design/handoff/053/screenshots/` | **Nuovo.** Tavola icone, lucchetti A e B, scheda a 375/744 a testo 1,0 · 1,5 · 2,0, icone con il testo, pagina Temi, home H1 a 375/744. |
| `design/handoff/053/GLOSSARY.md` | **Nuovo** (da 052): voci «Icona del tema», «Metadati della scheda», «Lucchetto aperto / chiuso», «Icone che crescono con il testo». |
| `design/handoff/031/home-h1-375.html`, `home-h1-744.html` | Le schede (anche «In primo piano» e «Di chi segui») hanno la riga delle informazioni senza parole: lucchetto · persone con il numero · icona del tema. Secondo giro: lucchetto nuovo (variante B) e un DEN chiuso («Fra due turni») per mostrare i due stati. «Vicino a te» passa a una riga di testo. Schede di una riga di altezza uguale. L'icona dello Sport nelle tessere dei temi è quella nuova. |
| `design/handoff/031/Scoperta 031.dc.html` | Nota di H1 aggiornata; nel vecchio blocco di H5 il motivo «Perché: tema Cucina» è tolto. |
| `design/system/BA - Inventario componenti.dc.html` | Righe `BaSchedaDen` (informazioni senza parole, altezza uguale, icone a gradini 20 · 24 · 28 dp), `BaRigaDen · motivo` (solo motivi non-tema) e `BaIcona` (otto icone dei temi, lucchetto aperto e chiuso). |
| `design/system/BA - decisioni consolidate.dc.html` | Nuova sezione 5.V: **D-067** (metadati senza parola; il motivo «tema» diventa icona), **D-068** (compatto del palco a 2,0) e, secondo giro, un paragrafo su lucchetto e misura delle icone (numero «da assegnare»). |
| `copie-di-lettura-md-053/` | Copie md di Inventario e decisioni. |

Non toccato: tutto il resto (compreso `tokens.dart`, 013, 039, Fase 2, Token).

## Le otto icone (ordine della pagina «Creare un DEN», 014)

Chiacchiere · Musica · Libri · Cucina · Notte · Sport · Lavoro · Imparare. Stesso linguaggio di barra, lucchetto e persone: griglia 24, margine 2, tratto 2,25 nel disegno (nel codice `BaGlifoTokens.tratto` = 2, vince il codice), estremi e giunzioni tondi, nessun riempimento, colore dal testo accanto. Misura unica: **xl = 20 dp**.

- **Dalla home 050:** Musica, Libri, Cucina, Notte. **Ridisegnata:** Sport (due sole cuciture curve, senza equatore e meridiano, per non somigliare a un mappamondo). **Nuove:** Chiacchiere (nuvoletta), Lavoro (computer portatile), Imparare (cappello da laureato).
- **Senza colore e a 20 dp** si distinguono per sagoma: nuvoletta, nota, libro aperto, forchetta e coltello, mezzaluna, pallone, portatile, cappello. Dove due temi si somigliano cambia la forma (Libri e Imparare, Sport e un mappamondo), mai il colore.
- **Nome accessibile = nome del tema**, uno per icona: «Chiacchiere», «Musica», «Libri», «Cucina», «Notte», «Sport», «Lavoro», «Imparare».

## La scheda DEN

Riga delle informazioni: lucchetto («Aperto») · persone con il numero («N sul palco») · icona del tema, senza parole. Letta: «Cucina di notte. Aperto. 5 sul palco. Cucina.» Sparisce il «Perché: tema …»; «In italiano» e «Vicino a te» restano una riga di testo. A testo grande le icone passano a 24 e 28 dp (`sp6`, `sp7`, già nei token) e le schede si allargano; le schede di una riga hanno tutte la stessa altezza e le informazioni restano ancorate in basso.

## Numeri di decisione

D-067 è la decisione sui metadati senza parola e sul tema come icona. Il compatto del palco a testo 2,0 (task 051) diventa **D-068**. Nei documenti che consegno non c'era nessuna citazione del compatto come D-067 (nel 051 non gli avevo dato un numero): ora D-068 è scritto in 5.V.

## Da sapere

- **Il prototipo ha un tema «Viaggi»** (tessera con la valigetta nella home H1) che non è tra gli otto del 014. L'ho lasciato com'è: o lo togliamo o aggiungiamo un nono tema con la sua icona. Per questo «Lavoro» è un portatile e non una valigetta.
- **Pagina Temi:** nei documenti il foglio «Temi» del 031 mostra solo quattro temi (Cucina, Musica, Notte, Sport) come testo; l'ho lasciato. La pagina con tutti e otto con le icone è nella tavola 053 (sezione 3) e va presa come riferimento.
- **Il vecchio blocco H5** del 031 (regola dei punti di aggancio) mostra ancora le informazioni con parole: è un esempio di struttura, non una schermata.

## Secondo giro · punto 6: lucchetto aperto e chiuso

Misura: pixel che cambiano tra aperto e chiuso a 20 dp (soglia metà inchiostro).

| Variante | Aperto | Chiuso | Pixel diversi |
| --- | --- | --- | --- |
| Attuale (051) | arco con la gamba destra tolta | arco chiuso | **6** su circa 115 accesi |
| **A · arco sollevato** | arco staccato sopra il corpo, con uno spazio | arco chiuso, tutto a tratto | **40** |
| **B · arco sollevato e corpo pieno** (consigliata) | come A | corpo **pieno** | **80** (150 accesi nel chiuso, 110 nell'aperto) |

**Consiglio la B.** Il chiuso è l'eccezione e può pesare di più nella riga; due segni insieme (arco e peso del corpo) si leggono anche a colpo d'occhio, senza colore. La A è la scelta se si vuole l'icona tutta a tratto come le altre. Il corpo è un po' più basso e largo di prima (da 14×10 a 14×8) per lasciare posto all'arco sollevato. Nome per lo screen reader: «Aperto» e «Chiuso» (**«Chiuso» è mia proposta, da confermare**). Mostrati a 20 dp e a 96 dp, e nella scheda a 744 e 375. Asset: `icone/lucchetto-aperto-A.svg` … `lucchetto-chiuso-B.svg`, più `lucchetti.svg`.

## Secondo giro · punto 7: le icone crescono con il testo (A160)

**Scelta: sì, a gradini e con un tetto.** 20 dp (`xl`) sotto la scala 1,3 · 24 dp (`sp6`) da 1,3 · **28 dp (`sp7`, tetto) da 1,8**. Vale per lucchetto, persone, tema e segnaposto. Per sviluppo: `icona = scala < 1.3 ? xl : scala < 1.8 ? sp6 : sp7`.

Perché: a 2,0 il numero è 28 e l'icona da 20 sembrava piccola; crescendo, l'icona resta almeno alta quanto il numero (rapporto icona/numero 1,43 a 1,0 · 1,14 a 1,5 · 1,00 a 2,0). Il tetto evita icone da 40 dp che mangerebbero la scheda. Solo misure già nei token. Mostrato a 1,0 · 1,5 · 2,0 nella sezione 4 della tavola e nelle schede a 375 e 744 (sezione 3). Se il codice tiene l'icona a 20 dp, la scheda resta valida.

## Da sapere

- **Il prototipo ha un tema «Viaggi»** (tessera con la valigetta nella home H1) che non è tra gli otto del 014: o lo togliamo o aggiungiamo un nono tema con la sua icona. Per questo «Lavoro» è un portatile e non una valigetta.
- **Pagina Temi:** il foglio «Temi» del 031 mostra solo quattro temi in testo; l'ho lasciato. La pagina con gli otto e le icone è nella tavola 053 (sezione 5).
- **Il vecchio blocco H5** del 031 mostra ancora le informazioni con parole: è un esempio di struttura, non una schermata.
- **Il segnaposto** nella tavola è una sagoma di riferimento (non ho il disegno del codice): la regola di scala vale per quello vero.
- **Il numero** dei metadati è a 14 dp a testo 1,0 (28 a 2,0), come nel codice; nel primo giro lo avevo a 12.
