
# Task 047 — La principale chiara nei fogli (changelog)

10 dicembre 2026. Si applica la strada C scelta da Luca; seconda consegna dopo la revisione di Luca. `tokens.dart` non modificato (nessun valore nuovo: «chiara» esiste già). `tokens.diff.md` non rigenerato. Prova a tre varianti: `Gerarchia pulsanti 047.dc.html`; screenshot in `screenshots/`.

**Numerazione.** Il 046 e il 047 sono due lavori distinti, con due cartelle e due changelog. **046** (`design/handoff/046/`): l'avviso di turno come nell'allegato di Andrea, «Entra» chiara (A114). **047** (questa cartella): la gerarchia dei pulsanti nei fogli a due azioni. Il glossario del 047 contiene anche la sezione del 046 perché è cumulativo; dal 047 quella sezione è riscritta (l'avviso non è più «una sola eccezione»).

## Cosa cambia

| N. | Documento · sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| 1 | Token T9 ter (nuova), T6 ter `pulsanti/principale-del-foglio`; decisioni 5.S; GLOSSARY; Fase 2 (rimando) | BaRegole 1: la chiara solo dove la pagina non si supera senza il gesto; nei fogli la principale era a filetto e «Non ora» le stava accanto quasi uguale | **In un foglio con due azioni la principale è chiara**; la seconda resta spenta (servizio) o attiva (alla pari). Voci di riga, azioni sole e azioni inattive non cambiano. **Eccezioni:** revoca (037 R1, D1, D3: gerarchia invertita, «Non ora» chiara e «Revoca l'autorizzazione» **spenta**, perché non si agevola, D-056); gesti distruttivi (014 G3 bis, G4). **Caso coperto:** l'avviso di turno (046), già chiara | la gerarchia di colore c'era solo nella barra (A1) | Sì: la variante delle principali dei fogli, e BaRegole 1 |
| 2 | Prototipi 014, 015, 030, 031, 037, 039 | principale a filetto nei fogli con due azioni | principale chiara in **26 fogli**: 014 ×1, 015 ×5, 030 ×7, 031 ×8, 037 ×1, 039 ×4. 013 non cambia (le principali erano già chiare). Esenti: 014 «Rimuovi» e «Termina il DEN». 037 R1, D1, D3: «Non ora» chiara, «Revoca l'autorizzazione» spenta. Non toccata la principale inattiva di 014 G2 bis | applicazione di T9 ter | — |
| 3 | 037 D2 (stanza dopo la revoca) | «Sali sul palco» a filetto | chiara, per scelta di Luca; è un'azione sola, non rientra in T9 ter (`bdLine` tolto da `pbAsc`). Screenshot `screenshots/037-D2-sali-sul-palco-primaria-360.png` | il pulsante primario di sempre della stanza | — |
| 4 | 037 R1, nota del prototipo | «“Revoca l’autorizzazione” ha il filetto e “Non ora” ha lo stesso peso» | «“Non ora” è chiara e “Revoca l’autorizzazione” è spenta» | una sola variante per la revoca, uguale a quella che il prototipo disegna | — |
| 5 | Token T6 ter `pulsanti/alla-pari`, T9 bis, «Quali coppie» | «alla pari» = stessa variante e stesso aspetto, attiva e attiva (K6, R1, W1) | **«Alla pari» = principale chiara e seconda attiva** (K6, W1, un invito, i consensi). R1 non è alla pari. T6 ter `avviso/pulsante-entra`: «Entra» non è più «unica eccezione», è un caso di T9 ter | T9 ter ha cambiato il significato: la coppia non ha più due varianti uguali | — |
| 6 | Inventario: BaPillola, BaConfermaRevoca, BaAvvisoTurno, BaFoglioInvito | BaPillola «chiara solo dove l'app non prosegue»; revoca «a filetto» e «Non ora alla pari»; «Entra» come eccezione; invito «Entra» attiva | BaPillola: chiara anche come principale di un foglio a due azioni, non nella revoca né nei distruttivi; revoca: «Non ora» chiara, «Revoca» spenta; «Entra» caso di T9 ter; invito: «Entra» chiara, «Non ora» attiva | coerenza con T9 ter | — |
| 7 | Decisioni consolidate: 5.S, 5.R, 5.L e due rimandi storici | 5.R «una sola eccezione»; 5.L R1 attiva e attiva | 5.S dice anche cosa vuol dire «alla pari» e quali file sono stati controllati; 5.R: era l'unica eccezione, dal 047 è un caso di 5.S; 5.L e i rimandi storici indicano il passaggio al 047 | stessa regola scritta in un solo modo | — |
| 8 | GLOSSARY: «Alla pari», «Le coppie dei fogli, classificate», «Principale + servizio», Revoca, Avviso (di turno), «Eccezione dell'avviso di turno», «Principale chiara» | «Alla pari» = attiva + attiva; elenco con R1, D1, D3, K6, W1 attiva+attiva; «Una sola eccezione: Entra» | «Alla pari» ridefinita; elenco riscritto in cinque classi (alla pari, revoca, principale + servizio chiara, principale + servizio a filetto, azione sola); «Entra» non più eccezione a sé | punti 4 e 6 della revisione | — |
| 9 | Prova `Gerarchia pulsanti 047.dc.html` | in C la revoca «alla pari e non luminosa, nessuna delle due chiara» | in C la riga della revoca mostra «Non ora» chiara sopra e «Revoca l'autorizzazione» spenta sotto; testi di intestazione e note allineati | una sola variante per la revoca | — |

## Fogli controllati, nessuna modifica (estensione di T9 ter)

| Dove | Esito | Motivo |
| --- | --- | --- |
| Handoff 002, «Vuoi salire sul palco?» | già conforme | «Acconsento e salgo» è chiara, «Non ora» è spenta: è la coppia di T9 ter |
| Handoff 001 | nessun foglio a due azioni | pagine del primo accesso a un'azione sola (già chiara); l'ultima pagina («Acconsento» / «Entra come ascoltatore») ha già la chiara. «Torna all'ascolto» è superato dal 037 |
| Handoff 027 | nessun foglio a due azioni | B1/B2 sono una pagina con un'azione sola; L1–L3 sono i controlli di sistema a schermo bloccato |
| Fase 2 schermate | nessun foglio a due azioni | gli unici blocchi con due azioni sono stati della pagina («La linea è caduta»: «Riprova adesso» / «Esci dalla stanza»; «Microfono negato»: «Apri le impostazioni» / «Resto ad ascoltare»), non fogli; non toccati, vedi i punti aperti |
| Stanza DEN | nessun foglio a due azioni | le coppie sono nella barra delle azioni (primaria + secondarie), che ha già la gerarchia (A1) |

Per ogni foglio cambiato in questa estensione: nessuno. Le righe dei 26 fogli sono quelle della riga 2.

## Cosa non ho fatto

- **Le pagine 040–043**, che mostrano frame di prova con la vecchia coppia, non sono state riscritte: sono documentazione storica. Lo stesso vale per i changelog e i glossari delle cartelle 037, 040–046: descrivono lo stato di quel giorno.
- **BaRegole 1** non è nel progetto: la riga proposta è in T9 ter («la chiara vale dove la pagina non si supera senza il gesto e per la principale di un foglio con due azioni, avviso di turno compreso; nella revoca la gerarchia è invertita; i gesti distruttivi non sono chiari»).
- **Note dei prototipi.** Nei prototipi 014, 015, 030, 031, 037 (tranne R1) e 039 alcune note dicono ancora che la principale «ha il filetto» o che due azioni «hanno lo stesso peso». Non le ho riscritte: si cambiano insieme, se vuoi.
- **`tokens.dart`.** Il commento di `revocaConFiletto` dice che l'azione di revoca ha il filetto («mai la pillola chiara»). Vale per la riga di pagina (V2); nel foglio di conferma la revoca è spenta. Non l'ho toccato.

## Punti che mi hanno messo in difficoltà

1. **BaRegole 1 non è nel progetto.** Non ho potuto modificare la regola alla fonte: la riga proposta sta solo in T9 ter. Va riportata dove vive BaRegole.
2. **Revoca contro strada C.** La strada C dice «principale chiara», ma D-056 dice che la revoca non si agevola. In 037 R1, D1, D3 la gerarchia è invertita (chiara «Non ora», **spenta** la revoca); è confermata da Luca. Resta una scelta con un rischio: una revoca spenta (48, 14, testo smorzato) è meno evidente di un consenso, e la nota GDPR (art. 7, comma 3) vuole la revoca facile quanto il consenso. Da validare con il legale.
3. **Il termine «alla pari».** Con T9 ter non c'è più una coppia con due varianti uguali. Ho tenuto il nome e cambiato il significato (principale chiara, seconda attiva) per non toccare il token `pulsanti/alla-pari`, il codice e i test del 041d. Se preferisci un nome nuovo, si cambia in tutti i documenti.
4. **Cosa conta come «foglio con due azioni».** Ho escluso voci di riga, azioni sole, azioni inattive, gesti distruttivi e la barra della stanza. D2 era un caso di confine, deciso da Luca; i blocchi in pagina della Fase 2 sono un altro (punto 6).
5. **Verifica a vista parziale.** Ho riguardato solo G1, R1 e D2 su 27 fogli. Gli altri sono modificati a codice e non controllati.
6. **Blocchi in pagina con due azioni, Fase 2.** «Riprova adesso» (filetto marcato) e «Apri le impostazioni» (fondo dorato di una versione precedente) non sono fogli: le ho lasciate. Se T9 ter deve valere anche per questi blocchi, va detto.
7. **Numerazione.** Il brief dell'avviso era il 046 e quello della gerarchia il 047: ho tenuto due cartelle. Nel primo zip mancava `handoff/046/`; ora c'è.
8. **Token.** `tokens.dart` non cambia e `tokens.diff.md` non è rigenerato: se la variante delle principali dei fogli deve diventare un token, va fatto a parte.

## Dove il brief ostacola

- **I distruttivi.** Ho escluso «Rimuovi» e «Termina il DEN» perché una pillola luminosa dà luce a un gesto che toglie. Confermato da Luca.
- **Fogli con la principale già chiara nel prototipo** (013) e quelli senza seconda azione non sono cambiati.
