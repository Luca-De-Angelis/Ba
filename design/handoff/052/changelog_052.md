# Task 052 · Splash page all'avvio (passo A0 del 013)

Data: 28/12/2026 · Direzione Sipario · Solo design, nessun codice Flutter.

**Decisione di Luca: A · Onda con pulsazione.** Le direzioni B «Battito» e C «Voce» sono scartate e non sono più nel pacchetto.

## Verifica di `tokens.dart`

`design/system/tokens.dart` è quello del 051 (branch `task/050c-sipario`), **non modificato**. Hash calcolato sul file dentro lo zip:

`sha256 371b17c58ca982ab9166d63eaa5e2af182735ce5e8a0daaf51652549da0884e3` (uguale a quello atteso).

## Che cosa c'è

| File | Contenuto |
| --- | --- |
| `design/handoff/052/splash-a-onda-pulsazione.html` | Pagina animata a 375 e 744 dp, con «Riduci movimento», rallentatore, picco regolabile (104 · 106 · 108%), tempi, curve, costo sui token. |
| `design/handoff/052/Splash 052.html` | Sintesi: tempi, versione ridotta, frasi per lo screen reader, valori da proporre. |
| `design/handoff/052/a0-onda-375.html`, `a0-onda-744.html` | Il solo telefono, senza comandi, che si ripete: incorporati nel 013. |
| `design/handoff/052/screenshots/` | Sequenza a 375 dp. |
| `design/handoff/052/GLOSSARY.md` | Glossario con la voce «Splash». |
| `design/handoff/013/Accesso 013.dc.html` | **Passo A0** prima di A1, con l'animazione scelta. Modificati solo: A0, la riga dell'intestazione e l'incorporamento. **A1 e i passi successivi non sono toccati.** |
| `design/system/BA - decisioni consolidate.dc.html` | Nuova sezione 5.U con la decisione (numero da assegnare). |

## L'animazione

- **Onda:** i 28 raggi si accendono uno dopo l'altro dall'alto in senso orario, da 30% a 100%, spostandosi in fuori di 5 unità del disegno e rientrando (320 ms, assestamento). Parte a 120 ms; il passo è 27,4 ms, così l'ultimo raggio finisce a 1180 ms, con la barra.
- **Pulsazione:** il logo cresce al 106% e torna a 100%, due volte da 590 ms (1180 ÷ 2), con curvaAssestamento in salita e in discesa.
- **Segno «ba»:** compare in 180 ms (scheda).
- **Barra:** sottile sotto il logo, 160 × 4 dp (tablet 200 × 4), traccia pietra600 e riempimento giallo300. Contrasto riempimento/traccia 3,8:1, traccia/fondo 3,6:1, riempimento/fondo 13,6:1.
- **Uscita (da 1180 a 1500 ms):** splash e barra svaniscono in 180 ms (scheda); il login sale di 8 dp e compare in 320 ms (assestamento). Il logo non viene rifatto.

## Tempi

Circa 1,5 s (1180 ms di avanzamento e 320 ms di uscita); minimo 600 ms per evitare il lampo; massimo 3000 ms, oltre si passa comunque. Compare solo all'avvio dall'icona, mai da un avviso o da un invito. La barra del prototipo è non lineare e mai ferma, in quattro tratti (0 → 20% in 0,22 s, → 50% in 0,62 s, → 82% in 0,98 s, → 100% in 1,18 s); in app segue l'avanzamento reale.

## «Riduci movimento»

Logo fermo con i raggi accesi, nessuna onda e nessuna pulsazione. La barra avanza a quattro scatti, con lo stesso orologio. Uscita immediata.

## Accessibilità (frasi in italiano; le traduce il codice)

Un solo elemento: nome «BA», ruolo barra di avanzamento, valore «Sto aprendo BA». Il valore diventa «A metà» (da 50%) e «Quasi pronto» (da 90%), annunciati in modo cortese. Raggi e barra sono decorativi. Nessuna percentuale. All'uscita il focus va al primo elemento di A1.

## Come si realizza (nessun Timer)

Un solo controllo di animazione da 1180 ms pilota tutto. Per ogni raggio un Interval parte a 120 + i × 27,4 ms e dura 320 ms (spostamento e opacità, curvaAssestamento). La pulsazione è una scala con due tratti (1 → 1,06 → 1) ripetuta due volte sullo stesso controllo. Uscita: AnimatedOpacity di 180 ms sulla splash, AnimatedSlide con AnimatedOpacity di 320 ms sul login. La barra simulata è una Curve a quattro punti.

## Proposte a parte, non applicate (costo)

Il resto usa token già in `tokens.dart` (giallo300, pietra600, scheda 180, assestamento 320, curvaScheda, curvaAssestamento).

| Nome proposto | Valore | Costo |
| --- | --- | --- |
| `splash/pulsazione-picco` | 106% (regolabile 104–108%) | 1 costante |
| `splash/durata-tipica` | 1500 ms | 1 costante |
| `splash/durata-massima` | 3000 ms | 1 costante |
| `splash/durata-minima` | 600 ms | 1 costante |
| `splash/avanzamento-simulato` | 4 punti, vedi sopra | 1 curva a tratti, solo prototipo |
| `splash/logo` | 128 dp (tablet 168) | 1 costante |
| `splash/barra` | 160 × 4 dp (tablet 200 × 4) | 1 costante; il 4 forse coincide con uno spazio esistente |

## Da sapere

- **Fondo #0D0C0B:** non è tra i primitivi di `tokens.dart` (`fondoApp` è #0A0A09, 3 unità in meno). Ho usato #0D0C0B come chiede il brief. Se deve restare così serve un primitivo (1 riga).
- **Scala:** ho letto «solo spostamenti e opacità» come «solo trasformazioni»: la pulsazione usa la scala del solo logo.
- **Logo provvisorio:** l'onda lavora su indice e direzione dei 28 raggi, non sulla loro lunghezza. Con un file originale con più o meno raggi il passo si ricalcola: (1180 − 120 − 320) ÷ (numero di raggi − 1).
- **Se il caricamento finisce subito** (600 ms) l'onda ha fatto circa il 60% del giro e la pulsazione un solo picco: poi si dissolve, e resta leggibile.
- **Il 013** ha ancora la chiara color sabbia, come il resto del documento (vedi il changelog 051).
