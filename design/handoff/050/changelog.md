# Task 050 — Personalità dell'interfaccia: tre direzioni (changelog)

27 dicembre 2026. Proposte, non decisione. **`tokens.dart` non modificato** — sha256 `cb48c0d981ff0d3a4889463f6a72c8982c93be735ccc34e1876805e66c9fd32a` (identico al 048/049). Nessun codice Flutter, nessun flusso, nessuna schermata, nessuna decisione cambiata.

## Cosa c'è
`Personalita 050.dc.html`: tre direzioni, ognuna applicata a quattro schermate (home 031 H1, stanza da ascoltatore, palco, avviso espanso con «Entra» in forma isola 039 N1 e Android 039 N3) a 375 e a 744 dp. Per direzione: nome, tre aggettivi, riga distintiva, cosa cambia per leva, costo sui token, movimento (durata, curva, versione ridotta), cinque frasi di tono. In fondo la raccomandazione.

| Direzione | Aggettivi | Principio | Colore d'azione |
| --- | --- | --- | --- |
| A · Sipario | acceso · sicuro · in primo piano | il colore del DEN è l'identità; lo stato «in corso» è protagonista | ambra `#FFC247` (11,9:1 con testo scuro) |
| B · Serata | elettrica · diretta · notturna | titoli condensati in maiuscolo, un solo colore saturo, bordi netti | violetto `#9A86FF` (6,6:1) |
| C · Focolare | calda · accogliente · morbida | superfici terra, forme grandi, serif, frasi che accolgono | albicocca `#F6B27A` (10,0:1) |

## Raccomandazione (in breve)
Parti da **A**, con il **tono di C**, e per «salire sul palco» la durata più calma di C. A usa ciò che BA ha già (le presenze colorate), costa pochi token e nessun font nuovo; B costa un font e regge meglio un evento che una stanza da ascolto; C ha il tono più vicino a «nessuna colpa» ma costa serif e illustrazioni. Versione a costo minimo: solo tono e movimento a token zero, colore dopo.

## Cosa resta fermo (rispettato)
D-061/062/063: una sola chiara per foglio; «Sali sul palco» sempre chiara nella barra (in tutte e tre); «Entra» chiara con uscita attiva nell'avviso; i testi dei pulsanti non cambiano. Lo stato è portato da parola e segno (parola «in corso»/«adesso», punto, segno del microfono sulla presenza), mai dal solo colore. Contrasti di testo ≥ 4,5:1 (calcolati: testo secondario 7,6–8,5:1, pillole 6,6–11,9:1). Frasi senza colpa.

## Lettura dei riferimenti
Confermo le letture del brief (Spotify: colore come identità e stato in corso; Dice: tono da serata, contrasti, frasi dirette; Airbnb: calore, forme morbide, testi amichevoli). Nessun loghi, asset, nomi o layout dei prodotti.

## Punti da sapere
1. **Token nuovi proposti, non creati:** `den/lavaggio`, `azione/chiara-ombra` (A); `font/titolo-condensato`, `azione/attiva-bordo-forte` (B); `font/titolo-serif` e un set di illustrazioni (C). I costi in KB dei font sono stime.
2. **Cosa è nuovo oltre il brief:** nessuna schermata né elemento nuovo. Nella stanza A compare un punto «in corso» che pulsa (con la parola); in B e C è lo stesso marcatore, con «adesso» in B. Se non vuoi nemmeno questo marcatore, si toglie senza toccare altro.
3. **Avvisi urgenti e tono di C:** frasi tenere stonano su turno scaduto e linea persa; per questo la raccomandazione prende il tono di C solo con frasi brevi.
4. **Movimento:** durate e curve sono proposte e non provate su dispositivo; il solo movimento realmente attivo nella pagina è il punto che pulsa, spento con «riduci animazioni».
5. **Font:** nella pagina Bricolage Grotesque, Barlow Condensed e Fraunces vengono da Google Fonts, come nelle consegne precedenti; i miei controlli a vista sono con le stesse famiglie caricate in locale.
6. **Il capitolo «orizzonte 744»:** la colonna è centrata a 520 dp, come nelle consegne precedenti; non ho disegnato disposizioni a due colonne per il tablet.

## Revisione 1 (27 dicembre 2026) — richiesta di Luca
Direzione scelta per le correzioni: A «Sipario». Nella stanza (da ascoltatore e palco) tutte le informazioni sotto al titolo hanno ora un'icona: persone per «N sul palco», cuffie per la frase d'ascolto, microfono barrato per «Tu · microfono spento». Le parole restano accanto alle icone, perché lo stato non sia portato dal solo segno. Applicato in tutte e tre le direzioni per coerenza (tratto e terminali dell'icona seguono la direzione). Nessun token toccato; `tokens.dart` invariato.

## Revisione 2 (27 dicembre 2026) — logo nella home di A
Il logo di BA (file «BA versioni cromatiche», settembre 2026) è nella home di A «Sipario», a 375 e 744, a sinistra del titolo «DEN». Versione scelta: **C22** (fondo quasi nero, segno giallo banana `#FCD34D`, versione a raggi), senza riquadro, 48 dp a 375 e 60 dp a 744. Il segno è ricostruito dal PDF in vettoriale (`ba-c22.svg`, tratti dal PDF e lettere «ba» ridisegnate con DM Serif Display, il font indicato nel file); controllato a vista contro la tavola, non sovrapposto pixel per pixel. B e C non hanno il logo (per scelta di Luca si lavora solo su A). Nessun token toccato; `tokens.dart` invariato.
