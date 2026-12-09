# Task 042 — Consolidamento 6 (changelog)

9 dicembre 2026. Si decide, si scrive e si allineano documenti e prototipi. Nessuna schermata o componente nuovo. Le prove sono in `Consolidamento 042.dc.html` (360 dp; «Persone bloccate» a testo 1,0, 1,4 e 2,0, italiano e tedesco) e negli screenshot in `screenshots/`. `testi.md`: le stringhe del punto 2. Glossario aggiornato: `GLOSSARY.md`. **`tokens.dart`: nessuna modifica** (nessun punto richiede un valore nuovo; l'errore usa `BaColorTokens.erroreTesto`, già presente). `tokens.diff.md` non rigenerato. Non toccati: A38, A104, A114, A115, A117, i punti per il legale.

| N. | Documento · sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| 1 | Token T9 bis e T6 ter `pulsanti/ho-capito`; GLOSSARY; decisioni 5.N; prototipi 013 A3, 014 S1; 041 (changelog e pagina) | 041: «Ho capito» è «azione sola, a filetto» ovunque; 013 A3 a filetto, 014 S1 chiara; il codice ha chiara in I3 e I3 bis e `attiva` in S1 | **Regola: «Ho capito» è a filetto se il foglio si chiude anche toccando fuori; è chiara solo dove la pagina o il passo non si supera senza il gesto** (BaRegole 1). **Elenco completo (tutti i prototipi): 013 A3** onboarding, pagina del primo accesso, non si chiude toccando fuori, l'unica uscita è «Ho capito»: **chiara** (era a filetto); **014 S1** limite di DEN attivi, foglio: **a filetto** (era chiara); **015 S1** coda piena, foglio: a filetto (già); **030 I3** invito scaduto e **I3 bis** annullato, fogli sopra l'elenco (040): **a filetto**. 001, 002, 027, 031, 037, 039 non hanno «Ho capito» da sola | un foglio che si chiude toccando fuori non ha un gesto obbligato; una pagina senza uscita sì | **Sì**: `BaFoglioInvito.scaduto`/`.annullato` da `chiara` a `attiva` (S1 già lo è); 014 S1 a `attiva` dove è un foglio; 013 A3 resta `chiara` |
| 2a | Token T6 ter `bloccate/introduzione`; testi.md; Fase 2 5d | 041: intro «Chi blocchi non ti trova e non ti invita…»; prototipo: nota «Restano finché non le sblocchi.» | **Resta una sola introduzione: quella di Fase 2 (5d)** — «Non le senti in nessun DEN, e le vedi marcate se le incontri. Restano finché non le sblocchi.» («Du hörst sie in keinem DEN und siehst sie markiert, wenn du ihnen begegnest. Sie bleiben, bis du sie entsperrst.»). Cade la frase del 041: prometteva un effetto («non ti trova e non ti invita») che nessun documento ha deciso | l'unica fonte normativa è Fase 2; la nota D-004 sulla memoria resta | **Sì**: il prototipo aggiunge la prima frase alla nota (043: sotto il titolo); `bloccate.intro` si sostituisce |
| 2b | Token T6 ter `bloccate/stati`; Inventario · BaRigaBloccata · stati | «Sblocco in corso» solo nel componente, senza regola | **Compare dal tocco su «Sblocca» finché il server risponde.** Nessuno spinner, nessun conto, la voce non è toccabile; non si finge una durata. Il prototipo, senza rete, può andare subito a «✓ Sblocco fatto» (come oggi) | uno stato che dura quanto la richiesta, non un tempo | No: il componente ha già lo stato; il chiamante lo mostra durante la richiesta |
| 2c | Token T6 ter `bloccate/stati`; testi.md; Inventario; handoff/042 (screenshot 360 dp, 1,0/1,4/2,0, it e de) | l'errore non era disegnato | **«! Sblocco non riuscito»** («! Entsperren misslungen») al posto della data, in `erroreTesto`; segno «!» e parole; la voce diventa **«Riprova»** («Wiederholen»), a filetto come «Sblocca»; la persona **resta bloccata**; un nuovo tocco rimette «Sblocco in corso». Nessuna colpa; «non riuscito» e «fehlgeschlagen» si riferiscono allo sblocco, non alla persona; nessun participio che segua il genere. Stato della riga che c'è già: nessun componente nuovo, nessun valore | la persona deve poter ripetere un gesto che non è andato; il rosso non basta, per questo il segno e le parole | **Sì**: stato di errore di `BaRigaBloccata` (stringhe it e de, «Riprova» a `attiva`) |
| 3 | Fase 2 schermate (2 mock); Stanza DEN | 2 righe «P. Morandi · bloccato in giugno» in mono 12; Stanza DEN: aria-label «Dario V., sul palco, bloccato da te» | **«in giugno»** in sans 14 smorzato, senza «bloccato», come le altre righe. Stanza DEN: «persona bloccata da te» (il participio accanto al nome seguiva il genere) | nello zip del 041 due righe erano rimaste indietro; regola del genere (032) | No (solo documenti) |
| 4 | Token T9 bis e T6 ter `pulsanti/azione-inattiva`; GLOSSARY; 041 changelog e pagina; prototipo 014 G2 bis | 041: 014 G2 bis classificata **chiara**; codice: `attiva` | **A filetto: vale il codice.** Una chiara invita a fare; un'azione inattiva (non si può fare) non invita. Il foglio si chiude con «Chiudi». Corretta la tabella delle 54 coppie (changelog 041, GLOSSARY, pagina 041): G2 bis esce dall'elenco «con azione chiara» (da 22 a 21) ed entra in quello «a filetto» | BaRegole 1: la chiara solo dove l'app non può proseguire senza quel gesto | No: il codice è già `attiva`; il prototipo 014 passa a filetto |

## Cosa ho cercato e dove (cambio stringa)

Cercato per testo in **tutti i 19 `.dc.html`** (design/system, handoff 001–042): `bloccato in`, `bloccata in`, `bloccato da te`, `bloccata da te`, `bloccato il`, `bloccato dal` e le righe di persona con una data.

| Stringa trovata | Dove | Esito |
| --- | --- | --- |
| «bloccato in giugno» | Fase 2 schermate, 2 occorrenze (mock di «Persone bloccate») | cambiata in «in giugno», sans 14 smorzato |
| «bloccato da te» (aria-label) | Stanza DEN, 1 occorrenza | cambiata in «persona bloccata da te» |
| «bloccate da te · 3» | Fase 2, 001 (titolo di sezione) | **lasciata**: «bloccate» concorda con «persone» (un sostantivo), non con una persona nominata |
| «bloccato il microfono…» | 001, 027, Inventario | **lasciata**: «dal telefono bloccato» è lo schermo, non una persona |
| «bloccata il cerchio barrato» | 002 | **lasciata**: descrive il glifo della presenza bloccata (un sostantivo) |
| «in aprile», «stasera» | 001, 041, 042 | già corrette |

## Verifiche

- **Parole spezzate:** nessuna nei 6 frame di «Persone bloccate» (controllo del DOM, `scrollWidth ≤ clientWidth`); la riga in errore sta a ogni taglia; da 1,3 la voce («Riprova», «Wiederholen») va sotto, come in ogni riga di una lista.
- **Genere:** «Sblocco non riuscito», «Entsperren misslungen» sono nomi con il loro aggettivo; nessun participio accanto al nome di una persona.
- **tokens.dart:** non modificato (identico all'allegato).

## Dove il brief ostacola

- **La riga in errore perde la data.** Con tre righe (nome, data, errore) la voce non starebbe a 360 dp; l'errore sostituisce la data finché dura. Se la data deve restare, serve una terza riga e una verifica a 2,0.
- **«Sblocco in corso» senza durata massima.** Il brief chiede cosa lo fa finire: la risposta del server; quando il server non risponde mai, è il timeout tecnico della richiesta a produrre l'errore. Il valore del timeout è del codice, non del design.
- **014 S1 come foglio.** Il prototipo lo mostra come pagina senza velo. L'ho trattato come foglio sopra il percorso; se il codice lo apre come pagina, resta chiara.
- **Documenti della repo** (`aperte.md`, `coppie-fogli.md`, `componenti.md`, `regole.md`): fuori dal progetto; A126, A127, A129 e A130 si possono chiudere con queste decisioni, e `coppie-fogli.md` va corretta in due righe (G2 bis, «Ho capito» di 013 A3).
