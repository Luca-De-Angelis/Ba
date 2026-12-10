# Task 039 — Code e attesa (changelog)

3 dicembre 2026. Schermate in `design/handoff/039/Code e attesa 039.dc.html` (17 schermate, 360 e 744 dp, italiano e tedesco, testo fino a 2,0). Screenshot in `screenshots/` e, per tedesco a testo 2,0, in `screenshots/de-testo-2/`. Tabella dei testi: `testi.md` (e in fondo alla pagina). Glossario aggiornato: `GLOSSARY.md`. `tokens.dart`: solo righe aggiunte in `BaCodaTokens`. `tokens.diff.md` non rigenerato. Non toccati: palco, stanza, stati 002, 011, 012, 013, la revoca da dentro un DEN (A/B), i punti per il legale, i DEN di sistema dei trend.

| Documento | Sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| handoff/039 | A1–A4 | solo «In coda» per il DEN pieno | **«In attesa» per il DEN vuoto**: barra con «Sali sul palco» e, come secondaria, «Mettiti in attesa» (stessa posizione di «Mettiti in coda»); foglio; fascia «In attesa» con parola e frase; uscita «Esci dall'attesa» | punto 1; D-060 | Sì: stato e azione nuovi |
| handoff/039 | K1, K1 bis, K1 ter | 015 K1 «Le tue code», «in alpha e beta non c'è un limite» | **«Le tue code e attese»**: righe con «In coda» o «In attesa» e l'uscita; nessuna esclusione fra code; **tetto** con il messaggio «Hai molte code aperte», senza numero | punto 2; D-060 | Sì: la superficie e il tetto |
| handoff/039 | N1–N5 | solo una notifica a schermo bloccato (015 K3) | **Avviso: due superfici di sistema** (isola dinamica iOS, notifica espansa Android, anche a schermo bloccato; attività iOS bloccata): icona, titolo, frase, due pulsanti. «Si è liberato un posto in {DEN}» / «C'è qualcuno in {DEN}»; «Entra» (chiara dal 046) e l'uscita. Nessun nome, posizione o conteggio; nessuna azione sul microfono | punto 3; D-059, D-025 | Sì: le due superfici |
| handoff/039 | N6, N7 | — | **Un tap**: chi era in un altro DEN lo lascia, entra sul palco a microfono spento e una frase lo dice («Hai lasciato {DEN}. Sei sul palco, il microfono è spento.»). Nessun foglio di conferma; il corpo della notifica apre ancora il foglio K6 | punto 3; D-042, D-007 | Sì |
| handoff/039 | T1 | 015 K4 bis: alla scadenza **si restava in coda** | **Dopo 30 secondi, o con l'avviso chiuso, si esce dalla coda** e il turno va al prossimo; alla riapertura un foglio lo dice come fatto fermo («Il tuo turno in {DEN} è scaduto»), senza colpa e senza conto alla rovescia | punto 4; D-060 sostituisce l'ipotesi del 015 | Sì: la regola |
| 015 | K4 bis (nota) | «ipotesi · alla scadenza dei 30 secondi si resta in coda» | «superata dal 039 (D-060): alla scadenza si esce dalla coda» | evitare due regole opposte | No |
| handoff/039 | M1, M2; testi.md; GLOSSARY.md | nomi di Andrea senza corrispondenza | Proposte (tutte «proposta»): **Sul palco** = il palco; **Spalla a spalla** = il sotto-DEN d'attesa; **Sali / scendi** = «Sali sul palco» / «Scendi dal palco»; **entra / esci** = «Entra» / «Esci»; **parla / ascolta** = «Accendi il microfono» e lo stato «in ascolto»; **«Dovevi esserci!»** = solo la pagina web d'arrivo di un invito. Tabella di 35 testi (chiave, italiano, tedesco, dove) | punto 5 | Sì: le chiavi |
| tokens.dart · BaCodaTokens · T6 ter | `codeContemporaneeMin = 10`, `Max = 20`, `Partenza = 15`; `alScadereLaFinestraSiEsceDallaCoda`; `attesaVuotoAvvisaTutti` | tetto «numero non deciso» | 5 eccezioni dichiarate (D-060, ipotesi), nessun valore esistente cambia; 4 righe in T6 ter | punto 6 | Sì: costanti da leggere |
| decisioni consolidate | 5.K (nuova) | — | code e attesa, avviso, chi non risponde, nomi | punto 6 | No |
| Inventario | dopo BaConfermaRevoca | — | BaFasciaCoda · stato, BaRigaCoda, BaAvvisoTurno | punto 6 | Sì |
| Fase 2 schermate | in testa | — | rimando al 039 | punto 6 | No |
| GLOSSARY.md | «Code e attesa» (nuova) | — | Coda, Attesa, Avviso, Finestra, Tetto, Spalla a spalla (proposta); da non usare: «Gruppi», «Amici», «2°», «8/11», «è entrato qualcuno» | punto 5 | No |

## Ipotesi segnate

Avviso dell'attesa a tutti quelli in attesa, senza finestra né turno (da riconfermare con Andrea); «ignorare» = nessuna risposta in 30 secondi o avviso chiuso; coda e attesa solo per chi è invitato nei DEN privati (D-041); tetto di partenza 15; nessun ingresso automatico per l'attesa; nomi di Andrea provvisori.

## Dove il brief ostacola

- **I pulsanti degli avvisi.** L'allegato di Andrea ha «Entra subito» pieno e luminoso. BaRegole 1 vuole la pillola chiara solo dove l'app non può proseguire senza il gesto: in un avviso si può ignorare. Ho messo i due pulsanti a filetto, «Entra» con il testo più forte: da validare. **(046: risolto: «Entra» è chiara, come nell'allegato; eccezione a BaRegole 1.)**
- **Dove sta «Mettiti in attesa».** Nel DEN vuoto la barra dell'ascoltatore ha una sola secondaria («Esci»): ne aggiungo una seconda. A 360 dp sta in riga fino a 1,5 in italiano; con testo grande si ripiega come da 036. Alternativa: dentro «Altro»: meno scopribile.
- **«Dovevi esserci!»** dice «ti sei perso qualcosa»: pressione, contraria al «tempo solo adesso» e alla regola 5.J. L'ho proposto solo nella pagina web d'arrivo; da decidere con Andrea.
- **Nessun glossario del sotto-DEN d'attesa in repo:** «Spalla a spalla» come nome è una mia proposta per non confonderlo con «In attesa».
- **Sistema iOS a schermo bloccato.** Dynamic Island non esiste da bloccato: ho disegnato l'attività in primo piano (N5). Dove i raggi delle superfici sono dell'OS, non hanno token (riga `avviso/superficie` in T6 ter).
- **Tedesco a testo 2,0:** le superfici di sistema (N1–N5) non scalano con il testo dell'app (le scala l'OS); i fogli sì. Il prototipo non scorre: i fogli lunghi mostrano l'inizio.
- **Documenti della repo** (`aperte.md`, `schermate.md`, `componenti.md`): fuori dal progetto, non aggiornati.
