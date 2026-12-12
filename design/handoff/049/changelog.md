# Task 049 — Due correzioni al 048 (changelog)

11 dicembre 2026. Cambiano due cose, come da brief. `tokens.dart` non modificato, T9 ter non modificata (si riscrive solo la nota 048 sotto T9 ter), testi dell'app invariati, revoca invertita (037 R1, D1, D3) invariata, 046/047/048 non toccati. Screenshot rigenerati solo per i frame che cambiano aspetto, in `screenshots/` di questa cartella.

## 1. «Sali sul palco» nella stanza è sempre chiara

**Regola:** nella barra della stanza da ascoltatore «Sali sul palco» è la pillola chiara. Nessun frame lo vuole a filetto per una ragione vera.

| Sigla | Frame | Prima | Dopo | File toccati |
| --- | --- | --- | --- | --- |
| 030 I6 | ingresso diretto come ascoltatore | «Sali sul palco» attiva (filetto) · «Esci» spenta | «Sali sul palco» **chiara** · «Esci» spenta | `030/Persone e inviti 030.dc.html`: tolto `bdLine`; nota riscritta: «“Sali sul palco” è chiara, come in ogni stanza (il pulsante primario, 037 D2)» al posto di «a filetto, perché si può restare in ascolto» |
| 031 N7 | apertura alla stanza a microfono spento | «Sali sul palco» attiva · «Esci» spenta | «Sali sul palco» **chiara** · «Esci» spenta | `031/Scoperta 031.dc.html`: tolto `bdLine`. La nota non parlava di filetto: invariata |
| 039 A3 | DEN vuoto, «In attesa» | «Sali sul palco» attiva · «Esci dall'attesa», «Esci» spente | «Sali sul palco» **chiara** · secondarie invariate | `039/Code e attesa 039.dc.html`: tolto `bdLine` |
| 039 A4 | DEN vuoto, uscita dall'attesa | «Sali sul palco» attiva · «Mettiti in attesa», «Esci» spente | «Sali sul palco» **chiara** · secondarie invariate | idem |
| 039 N1 | avviso iOS, isola, in coda (barra sullo sfondo) | «Sali sul palco» attiva | **chiara** · «Entra» chiara e uscita attiva dell'isola invariate | idem (`surf`) |
| 039 N2 | avviso iOS, isola, in attesa (barra sullo sfondo) | «Sali sul palco» attiva | **chiara** · isola invariata | idem (`surf`) |

A3, A4, N1 e N2 non erano nel brief: li ho trovati con la ricerca che chiedeva. 039 A1 (DEN vuoto, barra) era già chiara, quindi dentro il 039 le barre erano incoerenti. Se Luca li vuole come prima, si annulla togliendo `bdLine` → rimettendolo a quei quattro frame.

**Per il codice, coppie cambiate (BaPillola, barra della stanza da ascoltatore):** in tutte «Sali sul palco» passa da `attiva` a `chiara`; le altre pillole della barra (spente) e il controllo «Altro» non cambiano. Elenco: 030 I6, 031 N7, 039 A3, 039 A4, 039 N1, 039 N2. Nessun'altra coppia cambia.

**Sfondi dei fogli, controllati e lasciati:** 037 R3 (`pbAsc`, «Vuoi salire sul palco?»), 015 K6 (`passa-di-qua`), 039 A2 (foglio DEN vuoto) e 039 «turno scaduto» hanno ancora `bdLine` nello sfondo, ma la barra non si vede (coperta dal foglio, anche a 744 e con testo grande): nessun cambio visibile, quindi non toccati. 037 D1/D3 usano `pbDen`, che è «Accendi il microfono», non «Sali sul palco».

Altre stanze già conformi: 002, 013, 036, 037 D2, 039 A1.

## 2. «Riprova adesso» in «La linea è caduta» è chiara

| Sigla | Prima | Dopo |
| --- | --- | --- |
| Fase 2, 5f «linea persa · errore» | «Riprova adesso» attiva (filetto marcato, fondo azione/attiva-fondo) · «Esci dalla stanza» spenta | «Riprova adesso» **chiara** (`#D9CFA8` pieno, testo `#100F0E`, 600, uguale a «Apri le impostazioni») · «Esci dalla stanza» spenta |

Resta una sola chiara per schermata. «Microfono negato» invariato.

| Documento | Cosa cambia |
| --- | --- |
| `BA - Fase 2 schermate` (html e md) | frame; nota sotto i due blocchi riscritta |
| `BA - Token` (html e md) | nota 048 sotto T9 ter (punto 2); T3: `azione/attiva-bordo` e `azione/attiva-fondo` non citano più «Riprova adesso» |
| `BA - Inventario componenti` (html e md) | riga BaPillola |
| `BA - decisioni consolidate` (html e md) | 5.S bis, A143 rivista |
| `handoff/049/GLOSSARY.md` | «Blocco in pagina» |

**Per il codice:** coppia «La linea è caduta» (Fase 2, 5f): `Riprova adesso` `attiva` → `chiara`; `Esci dalla stanza` `spenta` → `spenta`. Nessun'altra coppia.

## Screenshot rigenerati
`030-I6`, `031-N7`, `039-A3`, `039-A4`, `039-N1`, `039-N2` a 360 (×2) e 744 (×1); `de-testo-2/039-N1` (tedesco, testo 2); `fase-2-la-linea-e-caduta-375.png`. I vecchi screenshot nelle cartelle 030, 031, 039 restano com'erano il giorno del loro task.

## Punti da sapere
1. **Il brief diceva «pbAsc è lo sfondo di D1 e D3»:** non è così. `pbAsc` è lo sfondo di 037 R3; D1 e D3 usano `pbDen` («Accendi il microfono»). Nessuno dei due è visibile.
2. **Il changelog 047 (punto 3) dice «`bdLine` tolto da `pbAsc`»:** non era vero; D2 è chiara perché il suo frame non ha `bdLine`. `pbAsc` lo ha ancora (sfondo nascosto, vedi sopra).
3. **«Riprova adesso» e BaRegole 1.** Ora il gesto chiaro non è necessario per proseguire (BA riprova da sola): è una scelta di Luca, scritta come tale nella nota di T9 ter. Come per «Entra», la chiara non dipende più solo dal gesto necessario.
4. **Dove stava la riga:** i token `azione/attiva-*` sono in T3, non in T6 ter.
5. **Tonalità della chiara in Fase 2:** ho copiato il fondo piatto `#D9CFA8` di «Apri le impostazioni» (token `azione/chiara`); il «pieno» a sfumatura delle barre dei prototipi è un'alternativa a una riga.
