# changelog 056 · dare un nome nei token ai valori provvisori

Un solo intervento su `design/system/tokens.dart`. Solo aggiunte: nessun valore cambia, nessun token è tolto o rinominato, le sei voci di D-064 non sono toccate. L'unica riga modificata del file è `BaPresenzaTokens.glifo`, che passa da `_S.sp7` a `BaSpazioTokens.xxl28`: stesso 28.

**sha256 di `tokens.dart` (prima):** `371b17c58ca982ab9166d63eaa5e2af182735ce5e8a0daaf51652549da0884e3`  
**sha256 di `tokens.dart` (dopo):** `cd0f9217500dce8e39b3fe4a483095572e350bae3ec8957a0d3ce53eb6cded4a`  
Il file che sta nello zip è l'unico in `design/system` per i token; la copia del codice sarà identica.

## Risposte alle domande del brief

- **28 dp:** nome pubblico `BaSpazioTokens.xxl28` (il numero nel nome dice che è un'eccezione alla serie, come `text22`). **Sì, `glifo` lo usa:** `BaPresenzaTokens.glifo = BaSpazioTokens.xxl28`, stesso valore. Lo usa anche `BaScalaTokens.iconaInfoGrande`.
- **Le due soglie 1,3:** **due soglie con due nomi**, `iconaInfoMediaDa` (D-069) e `stanzaCompattaDa` (D-068). Oggi valgono uguale ma nascono da due decisioni provate separatamente: se una si sposta, l'altra non deve seguirla in silenzio. Esiste già una terza, `BaPersoneTokens.azioneSottoDa = 1.3` (task 032c, lista persone): resta dov'è.
- **Classe nuova:** una, `BaSplashTokens` (nessuna classe esistente è dello splash). Il resto sta in `BaSpazioTokens`, `BaScalaTokens`, `BaMovimentoTokens`.
- **Alias:** dove un tempo coincide con uno già esistente è un alias (`pillolaBarra = foglio`, `arrivoAvviso = assestamento`, `barraAzioniStanza = scheda`, `righeHome = ricompattamento`, `microfonoCambio = glifo`, `blobPalco = assestamento`), come `badgeMicrofono = glifo`. Il punto «in corso» (1800 ms) ha un valore suo: è uguale a `skeleton` ma non è lo stesso movimento.
- **Curve nuove:** due, `curvaPillolaBarra` e `curvaArrivoAvviso`, con i valori della tabella 050 §9. Non coincidono con le tre già nel file (vedi «da chiarire»).
- **Non ho potuto compilare:** nel mio ambiente non c'è il Dart SDK. Ho controllato a mano parentesi e graffe, i nomi duplicati nelle classi e che ogni riferimento punti a una costante `const` esistente. Il file va compilato dal codice: se `dart analyze` trova qualcosa, è un mio errore di battitura e non di valore.

## Costante di oggi → token nuovo → valore

### 28 dp con un nome pubblico (A162)

| costante di oggi | token nuovo | valore | da provare su dispositivo |
|---|---|---|---|
| sp7 privato (BaPrimitiveTokens), raggiungibile solo come _S.sp7 | `BaSpazioTokens.xxl28` | 28 dp | no |
| BaPresenzaTokens.glifo = _S.sp7 | `BaPresenzaTokens.glifo = BaSpazioTokens.xxl28 (stesso valore)` | 28 dp | no |

### Splash (052, A164)

| costante di oggi | token nuovo | valore | da provare su dispositivo |
|---|---|---|---|
| picco della pulsazione, 106 % | `BaSplashTokens.pulsazionePicco` | 1,06 | sì |
| due cicli da 590 ms | `BaSplashTokens.pulsazioneCiclo · pulsazioneCicli` | 590 ms · 2 | sì |
| durata tipica | `BaSplashTokens.durataTipica` | 1500 ms | sì |
| durata massima | `BaSplashTokens.durataMax` | 3000 ms | sì |
| durata minima | `BaSplashTokens.durataMin` | 600 ms | sì |
| logo, telefono · tablet | `BaSplashTokens.logoLato · logoLatoTablet` | 128 · 168 dp | no |
| barra, telefono · tablet | `BaSplashTokens.barraLarghezza · barraLarghezzaTablet` | 160 · 200 dp | no |
| altezza della barra | `BaSplashTokens.barraAltezza = BaSpazioTokens.xxs` | 4 dp | no |
| curva della barra simulata | `BaSplashTokens.barraCurvaProva` | (0;0) (220;0,2) (620;0,5) (980;0,82) (1180;1), ms e avanzamento | sì |
| primo raggio | `BaSplashTokens.raggioPrimo` | 120 ms | sì |
| passo fra i raggi | `BaSplashTokens.raggioPasso` | 27,4 ms | sì |
| durata di un raggio | `BaSplashTokens.raggioDurata = BaMovimentoTokens.assestamento` | 320 ms | sì |
| spostamento del raggio acceso | `BaSplashTokens.raggioSpostamento` | 5 (unità del disegno) | no |
| opacità del raggio spento | `BaSplashTokens.raggioSpentoOpacita` | 0,3 | no |
| comparsa di «ba» | `BaSplashTokens.baComparsa = BaMovimentoTokens.scheda` | 180 ms | sì |
| frasi per lo screen reader, «A metà» e «Quasi pronto» | `BaSplashTokens.letturaAMeta · letturaQuasiPronto` | 50 % · 90 % | no |

### Movimento di Sipario (050 §9, A153)

| costante di oggi | token nuovo | valore | da provare su dispositivo |
|---|---|---|---|
| pillola della barra in basso, 240 ms | `BaMovimentoTokens.pillolaBarra (= foglio) · curvaPillolaBarra` | 240 ms · cubic-bezier(0,2; 0,8; 0,2; 1) | sì |
| arrivo dell'avviso, 320 ms | `BaMovimentoTokens.arrivoAvviso (= assestamento) · curvaArrivoAvviso` | 320 ms · cubic-bezier(0,2; 0,9; 0,3; 1) | sì |
| punto «in corso», 1,8 s | `BaMovimentoTokens.puntoInCorso` | 1800 ms · senza curva nella tabella | sì |
| barra di azioni della stanza, 180 ms | `BaMovimentoTokens.barraAzioniStanza (= scheda) · curvaBarraAzioniStanza (= curvaScheda)` | 180 ms | sì |
| righe della home che si ricompattano, 200 ms | `BaMovimentoTokens.righeHome (= ricompattamento) · curvaRigheHome (= curvaAssestamento)` | 200 ms | sì |
| microfono, 140 ms (già glifo in BaMovimentoTokens) | `BaMovimentoTokens.microfonoCambio (= glifo) · curvaMicrofonoCambio (= curvaAssestamento)` | 140 ms | sì |
| blob del palco che si assesta, 320 ms (A151) | `BaMovimentoTokens.blobPalco (= assestamento) · curvaBlobPalco (= curvaAssestamento)` | 320 ms | sì |

### Soglie della scala del testo (D-068, D-069)

| costante di oggi | token nuovo | valore | da provare su dispositivo |
|---|---|---|---|
| icone informative: da 20 a 24 dp | `BaScalaTokens.iconaInfoMediaDa` | 1,3 | no |
| icone informative: da 24 a 28 dp | `BaScalaTokens.iconaInfoGrandeDa` | 1,8 | no |
| stanza compatta | `BaScalaTokens.stanzaCompattaDa` | 1,3 | no |
| le tre misure delle icone | `BaScalaTokens.iconaInfo · iconaInfoMedia · iconaInfoGrande` | 20 · 24 · 28 dp (xl · xxl · xxl28) | no |

«Sì» sui tempi di Sipario è quello che chiede il brief; sulla splash lo è perché i tempi sono quelli del prototipo simulato. Le misure e le soglie non hanno bisogno di prova su telefono: sono già state misurate (054, Code).

## Token aggiunti

- `BaSpazioTokens`: `xxl28`
- `BaScalaTokens`: `iconaInfoMediaDa`, `iconaInfoGrandeDa`, `stanzaCompattaDa`, `iconaInfo`, `iconaInfoMedia`, `iconaInfoGrande`
- `BaMovimentoTokens`: `curvaPillolaBarra`, `curvaArrivoAvviso`, `pillolaBarra`, `arrivoAvviso`, `puntoInCorso`, `barraAzioniStanza`, `righeHome`, `microfonoCambio`, `blobPalco`, `curvaBarraAzioniStanza`, `curvaRigheHome`, `curvaMicrofonoCambio`, `curvaBlobPalco`
- `BaSplashTokens` (classe nuova): `durataTipica`, `durataMax`, `durataMin`, `pulsazionePicco`, `pulsazioneCiclo`, `pulsazioneCicli`, `raggioPrimo`, `raggioPasso`, `raggioDurata`, `raggioSpostamento`, `raggioSpentoOpacita`, `baComparsa`, `logoLato`, `logoLatoTablet`, `barraLarghezza`, `barraLarghezzaTablet`, `barraAltezza`, `barraCurvaProva`, `letturaAMeta`, `letturaQuasiPronto`
- Modificato senza cambiare valore: `BaPresenzaTokens.glifo`.

## Da chiarire

Quando un valore dei miei documenti non coincide con il brief, ho usato quello del brief e non ho scelto.

| tema | nei miei documenti | nel brief | cosa ho messo |
|---|---|---|---|
| Microfono: 140 ms | Tabella 050 §9: «Cambio del microfono» 260 ms · cubic-bezier(0,4; 0; 0,2; 1) | Il brief dice 140 ms (è già `glifo`). | 140 ms. Il 260 ms resta solo nella tabella 050. |
| Barra di azioni della stanza, 180 ms · blob del palco, 320 ms · righe della home, 200 ms | La tabella 050 §9 non ha queste righe. Ha «Cambio di filtro» 200 ms con curva (0,4; 0; 0,2; 1), che non è lo stesso movimento. | Il brief dà le durate e dice «con curva, come nella tabella 050»: per queste tre la tabella non ha una curva. | Durate del brief. Curva del token esistente con la stessa durata (scheda, assestamento, ricompattamento: curvaScheda, curvaAssestamento, curvaAssestamento). Da confermare. |
| Punto «in corso», 1,8 s | La tabella 050 §9 dà la durata e dice «pulsa piano», senza curva. | Il brief chiede una curva per ogni momento. | Solo la durata. Nessuna curva inventata. |
| Curve di pillola e avviso | 050 §9: cubic-bezier(0,2; 0,8; 0,2; 1) e (0,2; 0,9; 0,3; 1). Le curve già nei token sono (0,22; 0,9; 0,25; 1), (0,34; 1,2; 0,64; 1), (0,34; 1; 0,64; 1). | Il file dice «due curve più la lineare». | Curve della 050, in due nomi nuovi, senza toccare le esistenti. Se la prova su dispositivo le trova indistinguibili, si fondono. |
| Raggio spento 0,3 e «ba» 180 ms | changelog_052: il raggio va «da 30 % a 100 %»; «ba» compare con `scheda` (180 ms). | Coincidono con il brief. | Nessuna divergenza. Elencati qui solo per dire che sono stati confrontati. |

Confrontati e coincidenti con il brief: picco 106 %, 1500 · 3000 · 600 ms, logo 128 · 168, barra 160 · 200 × 4, i cinque punti della curva, 120 ms · 27,4 ms · 320 ms, due cicli da 590 ms, 50 % e 90 %, spostamento 5, 240 ms della pillola, 320 ms dell'avviso, 1,8 s del punto.

## Altri valori provvisori trovati (NON entrati nei token)

| valore | dove sta | fonte |
|---|---|---|
| Salire sul palco | 420 ms · cubic-bezier(0,2; 0,8; 0,2; 1) | 050 §9 |
| Cambio del microfono | 260 ms · cubic-bezier(0,4; 0; 0,2; 1) | 050 §9 (vedi «da chiarire») |
| Scorrimento di una riga (home, aggancio) | 280 ms · cubic-bezier(0,2; 0,8; 0,2; 1) | 050 §9 |
| Cambio di filtro | 200 ms · cubic-bezier(0,4; 0; 0,2; 1) | 050 §9 |
| Versione con «riduci animazioni»: dissolvenza | 120 ms | 050 §9 |
| Splash: avanzamento · uscita | 1180 ms · 320 ms (la splash svanisce in 180 ms, il login sale di 8 dp e compare in 320 ms) | 052 |
| Splash: fondo | #0D0C0B, non è tra i primitivi di tokens.dart | 052 |
| Splash: contrasti della barra | 3,8:1 · 3,6:1 · 13,6:1 (derivati da pietra600 e giallo300, non sono valori) | 052 |
| Splash, onda: numero di raggi | 28, è l'asset del logo; con un file originale diverso il passo si ricalcola | 052 |
| Stanza compatta: altezze minime (palco, 8 persone) | 510 · 550 · 592 senza fascia, 574 · 614 · 656 con fascia (titolo a 1, 2, 3 righe); 640 = area dell'app | 054 secondo giro |
| Stanza: righe misurate da Code | 486 dp fuori dal palco a 360 × 640; stato su due righe 60, «N in ascolto» 44, azioni 230 | 054 secondo giro |
| Fascia «chi mi sente» su 72 dp | è già BaAscoltoTokens.altezzaMinima | 054 |
| Distanza fra raggi e icone del lucchetto, disegno 24 × 24 | tratto 2,25 · aperto «M8 13V9a4 4 0 0 1 7.8-1» · corpo x5 y13 w14 h8 rx2 | 053 (asset, non token) |
| Cap sul nome del DEN | numero di caratteri non deciso (014) | 054, decisione aperta |

## Documenti toccati

- `design/system/tokens.dart`
- `design/system/BA - Token.dc.html`: nuova sezione T12
- `design/system/BA - decisioni consolidate.dc.html`: voce 5.W «Consolidamento dei token provvisori», senza numero
- `design/handoff/056/changelog_056.md`
