# Task 050b — Completare la direzione A «Sipario» (changelog)

27 dicembre 2026. Il pacchetto contiene **solo i file cambiati** rispetto al 049, più una copia non modificata di `tokens.dart` per il confronto. Nessun file di token è stato toccato, nessun codice Flutter, nessun asset di terzi.

## Verifica dei token

`design/system/tokens.dart` in questo pacchetto è la copia del file dell'albero 049, **non modificata**. Hash calcolato sul file:

```
sha256  cb48c0d981ff0d3a4889463f6a72c8982c93be735ccc34e1876805e66c9fd32a
```

Uguale all'hash del 048 e del 049. Le modifiche ai token qui sotto sono una **proposta, non applicata**.

## Decisioni di Luca e cosa è cambiato

| N. | Decisione | Cosa è cambiato |
| --- | --- | --- |
| 1 | Un solo giallo: quello del logo, `#FCD34D` | L'azione chiara passa da `#FFC247` a `#FCD34D`. L'ambra non esiste più. Contrasti ricalcolati (sotto). La frase «ha lo stesso tono dell'azione» è tolta: ora il giallo è lo stesso valore, e la sezione 5 del documento lo dice. Il punto aperto «quale giallo tenere» è chiuso e rimosso. |
| 2 | Barra in basso di sole icone | Registrato come decisione presa (non più come punto aperto). Nomi per screen reader e suggerimento al passaggio, come già scritto. |
| 3 | «Di chi segui» resta | Registrata come **decisione di prodotto aperta** (documento, sezione 12), non come scelta estetica, con l'elenco dei documenti che cambiano e di ciò da verificare. |

## Correzioni

| Cosa | Prima | Dopo |
| --- | --- | --- |
| Linea caduta | «Riprovo io fra 8 secondi.» | «Riprovo io.» (015 P1 bis: il tempo non promette più del reale). **Attenzione:** la schermata già decisa Fase 2 5f contiene ancora «fra 8 secondi»; non è stata toccata, va allineata se Luca conferma. |
| Turno scaduto | «Il turno è passato alla persona dopo di te. Puoi rimetterti in coda.» | Testo già deciso in 039 T1: «Il tuo turno è scaduto» · «Non è arrivata una risposta in tempo, così il posto è andato al prossimo. Sei fuori dalla coda.» · «Mettiti in coda di nuovo». Quel testo cita «il prossimo»: è quello deciso, non lo cambio. |
| Icone senza parola sulle schede della home | lucchetto, segnaposto, persone senza parola | Parola breve accanto: lucchetto «Aperto», segnaposto «Vicino», persone «N sul palco». Il nome per screen reader contiene la parola visibile («Aperto: entra chiunque»). Se non entra, la riga va a capo. |
| Icone sotto il titolo nella stanza e sul palco | — | Non cambiano: l'icona con il numero non porta uno stato (lo stato è «in corso», con parola e punto). Il nome per screen reader deve dire «N sul palco». |
| Coerenza interna sul giallo | punto 4 (logo) e punti aperti si contraddicevano | Una sola indicazione: `#FCD34D` per logo e azione. |
| Direzioni B e C | nascoste con una regola CSS | Tolte dalla pagina; resta una sezione «Direzioni scartate». Non pesano sul pacchetto. |
| Titolo «Tono» | «cinque frasi» (ma erano sette) | «frasi d'esempio» |

## Contrasti ricalcolati (formula WCAG 2.x)

| Coppia | Prima (`#FFC247`) | Ora (`#FCD34D`) |
| --- | --- | --- |
| giallo su fondo `#0D0C0B` | 12,2:1 | **13,6:1** |
| giallo su superficie `#171513` | — | **12,6:1** |
| giallo su pillola barra `#26221E` | — | **10,9:1** |
| testo scuro `#100F0E` sul giallo | 11,9:1 | **13,3:1** |
| testo `#F4EFE8` sul fondo | 17,1:1 | 17,1:1 (invariato) |
| bordo pillola `#8A837B` sulla pillola / sul fondo | 4,2 / 5,2:1 | 4,2 / 5,2:1 (invariato) |

Il testo chiaro `#F4EFE8` sul giallo fa 1,3:1: non si usa mai testo chiaro sul giallo.

## File per file

| File | Cosa cambia | Punti di diff |
| --- | --- | --- |
| `Personalita 050.html` | Rigenerata dalla pagina viva: colore 44 occorrenze (34 esadecimali + 10 rgba) nella parte di A; due frasi del tono; 8 frasi/righe di testo di A riscritte; tolte B, C, raccomandazione e le due «Home precedente» (da 217 KB a 76 KB); aggiunte «Direzioni scartate» e il documento della direzione (15 sezioni) | 1 file riscritto; ~60 punti |
| `home-a-375.html` | `#FFC247` → `#FCD34D` (3 + 1 rgba); 21 parole sulle icone delle schede (8 «Aperto», 3 «Vicino», 10 «sul palco»); 8 nomi accessibili «Aperto: entra chiunque»; riga delle informazioni che va a capo (`flex-wrap`) | 34 punti (45 righe di diff, con i tag a capo) |
| `home-a-744.html` | identico al 375 | 34 punti (45 righe) |
| `ba-c22.svg` | invariato rispetto alla pagina precedente (il colore lo dà la pagina: `currentColor` = `#FCD34D`). Segno **ricostruito** dal PDF: per la produzione serve il file originale | 0 |
| `screenshots/` | 12 immagini: home 375 e 744 (in alto e righe/«Di chi segui»), stanza, palco, avviso isola e Android a 375 e 744 | — |
| `../../system/tokens.dart` | copia **non modificata** per il confronto dell'hash | 0 |
| `copie-di-lettura-md-050/direzione-sipario.md` | copia di lettura del documento della direzione | — |
| `copie-di-lettura-md-050/proposta-token-050.md` | la proposta sui token (non applicata) | — |

Le vecchie `Personalita 050.dc.html` e `support.js` sono sostituite dalla pagina `Personalita 050.html` (si apre da sola, con le due home a fianco).

## Proposta sui token (non applicata)

Vedi `copie-di-lettura-md-050/proposta-token-050.md`. Ritoccati: `azione/chiara` e `azione/chiara-piena` (sabbia → `#FCD34D`), scala T5. Nuovi: `den/lavaggio`, `azione/chiara-ombra`.

## Documenti di design

**Cambierebbero, se la direzione fosse applicata:** 031 Scoperta · H1 (home); BA · Fase 2 schermate (stanza da ascoltatore e palco); 039 Code e attesa · N1 e N3 (aspetto; testi invariati); barra della stanza (colore della chiara in BaPillola) e nuova barra in basso nell'Inventario componenti; BA · Token (T2, T3, T5) come proposta.

**Se «Di chi segui» resta:** anche 031 H1 (riga e stato vuoto), Fase 2 (frame della home), Inventario (scheda con presenze nominate), decisioni consolidate (decisione nuova, aperta), Glossario (voce nuova). Da verificare: 030 Persone e inviti (esiste già un «seguire»?), 027 Account e controlli e 037 Autorizzazioni (chi può vedere che sei sul palco?).

**Restano com'erano:** 001, 002, 004, 013, 014, 015, 027, 030, 036, 037, 040–044, 047, 048, 049, i testi dei pulsanti, `tokens.dart`.

## Da confermare da Luca

- Titolo «DEN» tolto dalla home.
- Etichetta «Torna in stanza».
- Durate e curve del movimento: da provare su dispositivo.
- «Di chi segui» (decisione di prodotto).

## Limiti di questa consegna

- Le schermate sono HTML di studio, non i documenti `.dc.html` dell'albero: gli altri documenti di design non sono stati modificati, solo elencati.
- Le durate del movimento non sono provate su dispositivo.
- Il logo è ricostruito dal PDF; serve il file originale. La licenza di Bricolage Grotesque non è verificata.
