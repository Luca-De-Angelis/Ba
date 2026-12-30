# changelog 057 · due alias nei token e il caso 640 con la fascia

> **Superato in parte dal 058:** il margine di 4 dp è tolto, il «secondo passo» cade, i numeri 33 e 42 sono 39,4 e 49,3 (misure della stanza); le frasi di tedesco e francese sono sostituite da una forma sola in cinque lingue.


Secondo intervento autorizzato su `tokens.dart`: **due righe**, nient'altro. Nessun altro valore, nessun altro nome, nessun token nuovo. Il codice usa già queste curve: nulla di visibile cambia.

**sha256 di `tokens.dart` (prima, 056):** `cd0f9217500dce8e39b3fe4a483095572e350bae3ec8957a0d3ce53eb6cded4a`  
**sha256 di `tokens.dart` (dopo):** `5f1643da306b6782e33f5167fe670e3e11dffb1c907d5d7a64b2f8e85a0dbfee`

## Diff delle due righe

```diff
@@ BaMovimentoTokens @@
-  static const Cubic curvaBarraAzioniStanza = curvaScheda;
+  static const Cubic curvaBarraAzioniStanza = curvaFoglio;
-  static const Cubic curvaMicrofonoCambio = curvaAssestamento;
+  static const Curve curvaMicrofonoCambio = Curves.linear; // lineare: il tipo passa da Cubic a Curve, Curves.linear non è un Cubic
```

**Attenzione al tipo:** `Curves.linear` è una `Curve`, non un `Cubic`: la riga non compila con `Cubic`, quindi il tipo cambia sulla stessa riga (stessa riga, stesso nome, nessun altro token). Non l'ho compilato (nessun Dart SDK qui): se il codice leggeva `curvaMicrofonoCambio` come `Cubic`, è l'unico punto da guardare; il brief dice che il codice usa già la curva lineare. Il commento sopra le due righe («Solo le prime due vengono dalla tabella 050; le altre prendono la curva del token con la stessa durata») resta com'era: non è una riga del brief e la barra e il microfono ora fanno eccezione. Se si vuole correggere, è un terzo intervento.

## Voce → cosa è cambiato

| Voce | Cosa è cambiato |
|---|---|
| 1 · `tokens.dart` | Le due righe sopra. Controllato a mano parentesi e graffe; diff contro il file del 056: solo quelle due righe |
| 2 · documenti che nominano gli alias | `BA - Token.dc.html` (T12, due righe: `curvaFoglio`, `Curves.linear`). Nelle decisioni consolidate **non c'era** una riga che nominasse gli alias (la D-071 qui non li cita): ho aggiunto la voce 5.Y, che li scrive. `changelog_056` non è riscritto: è la storia |
| 3 · A169, strada (a) | Decisione scritta in 5.Y e qui sotto. Corretti D-068, `Palco 054.html`, 5.X |
| 4 · tedesco e francese a 2,0 | Frasi della fascia più corte, una riga in ogni lingua. Senza token e senza puntini nella fascia. Vedi sotto |
| 5 · copie di lettura | Una sola cartella, `copie-di-lettura-md-057` (decisioni, Inventario, Token). Nessuna altra |

## A169 · la decisione

- **Condizione:** la fascia «chi mi sente» è visibile **e** l'altezza dell'area dell'app è **sotto i 700 dp** **e** il testo è **da 1,8 in su**.
- **Cosa cambia nella stanza:** il titolo del DEN va su **una riga, con i puntini in fondo**, con lo stesso corpo. Nient'altro nel titolo.
- **Screen reader:** legge il **nome intero** del DEN.
- **A 360 × 640:** con la regola le sagome stanno a **33 dp** (con il titolo lungo, 8 persone, 2,0). **A 375 × 667:** **42 dp**. Senza la regola, con il titolo a due righe a 640 servirebbero 682 dp.
- **Non è un valore nei token.** Il 1,8 coincide con `BaScalaTokens.iconaInfoGrandeDa` ma è un'altra decisione; se il codice vuole una costante, ha bisogno di un nome: proposta in «da chiarire».
- Sopra i 700 dp, sotto 1,8 o senza fascia nulla cambia.

**Correzione a quanto scrissi nel 055:** dicevo che (a) bastava da sola per la frase a una riga. **Non basta:** a 640, con il titolo già su una riga, servono 642 dp e ne ho 640. Mancano ancora circa 3 dp. Per questo la decisione include un secondo pezzo, con valori che esistono già: **sotto le stesse condizioni il margine fra la fascia e le azioni passa da `s` (8 dp) a `xxs` (4 dp)** (`BaSpazioTokens`). Il modello dà così 33 dp a 640 e 42 a 667.

## Tedesco e francese a 2,0 (il buco)

A 2,0 le frasi del 055 («Du sprichst zur Gruppe», «Tu parles à ton groupe») andavano su due righe: fascia a 91 dp e a 640 il palco restava a 25 dp (sfora di circa 21). Senza token e senza puntini:

- **Regola:** a 2,0 e a 360 dp la frase della fascia sta su **una riga in ogni lingua**. Una traduzione che non ci sta torna al traduttore: non si taglia, non si riduce.
- **Frasi nuove** (dicono chi ti sente, come il nome della fascia): de **«Gruppe hört dich»** · **«Alle hören dich»**; fr **«Ton groupe t’entend»** · **«Tous t’entendent»**. Verificate: una riga a 2,0 su 288 dp, fascia a 72. it, en ed es non cambiano. Etichette per lo screen reader aggiornate in `Fascia lingue 057.html`.
- Risultato a 640: 33 dp (come l'italiano). Con le vecchie frasi e il margine a 4 dp, il tedesco a 640 darebbe 26 dp e non basterebbe.

## Da chiarire

| Voce | Domanda o proposta | Perché |
|---|---|---|
| **33 dp a 640** | È a **1 dp** dal minimo di 32, e il modello sbaglia di 1–2 dp. Se la misura vera dà 31, **secondo passo:** margine sotto le azioni da `l` (16) a `m` (12), modello 34 dp. Entrambi con valori esistenti | Vorrei la misura di Code a 360 × 640 con la regola attiva |
| **Il 1,8 della regola** | Se il codice la vuole come costante: **proposta** `BaScalaTokens.titoloUnaRigaConFasciaDa = 1.8` e un'altezza `... = 700`. **Valori nuovi: non nel file** | Oggi sono due numeri nel testo di una decisione |
| **Testi** | de e fr nuovi ai madrelingua (en, es come nel 055) | Qui è deciso il senso e la lunghezza, non la lingua |
| **Commento sopra gli alias** | Resta com'era; si corregge solo con un terzo intervento | Il brief permette due righe |
| **Tipo `Curve`** | Vedi sopra: l'unico rischio di compilazione dell'intervento | Non ho il Dart SDK |

## File

- `design/system/tokens.dart` (due righe)
- `design/system/BA - Token.dc.html`, `BA - decisioni consolidate.dc.html` (5.Y, D-068, 5.X)
- `design/handoff/054/Palco 054.html`
- `design/handoff/055/Fascia lingue 055.html` (avviso: superata per de e fr)
- `design/handoff/057/`: `changelog_057.md`, `Fascia lingue 057.html`, `Stanza 640 fascia 057.html`, `screenshots/` (fascia nelle lingue, stanza a 640 e 667)
- `copie-di-lettura-md-057/`
