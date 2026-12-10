# Task 046 — L'avviso di turno come nell'allegato di Andrea (changelog)

10 dicembre 2026. Si decide, si scrive e si allineano i documenti. Nessuna schermata né componente nuovo; nessun valore di `tokens.dart` (non modificato). Prove: `design/handoff/039/Code e attesa 039.dc.html` aggiornata (N1–N5 con «Entra» chiara) e `screenshots/` (360 e 744 dp). Glossario aggiornato: `GLOSSARY.md`. `tokens.diff.md` non rigenerato. Non toccati: A38, A104, A115, A117, A139 (`BaRigaCoda` resta `spenta`) e i punti per il legale.

## Cosa cambia

| N. | Documento · sezione | Prima | Dopo | Motivo | Cambia il codice? |
| --- | --- | --- | --- | --- | --- |
| 1 | 039 · N1–N5 (prototipo e screenshot); 039 changelog | «Entra» a filetto, testo più forte; «nessuno è luminoso» | **«Entra» è `chiara`** (piena e luminosa) in N1, N2 (isola iOS), N3, N4 (Android), N5 (attività bloccata). **Il testo resta «Entra»** (`avviso.entra`). Nessun testo cambia | A114: dove il design si discosta da un brief di prodotto vince il brief; Luca lo segue per il pulsante | **Sì**: `BaAvvisoTurno` («Entra» da `attiva` a `chiara`), dove l'interfaccia è nostra (vedi tabella sotto) |
| 2 | Il secondo pulsante | «Esci dalla coda» / «Esci dall'attesa»: a filetto appena, testo smorzato | **Non cambiato.** Con «Entra» chiara la regola «principale + servizio» del 041 chiede per lui la variante `spenta`: è già quella che il prototipo mostra (filetto appena, testo smorzato); nel 039 i documenti lo dicevano «a filetto» senza distinguere da `attiva`. Non serve nessun cambio: **lo segnalo perché la scelta è tua** (se vuoi che l'uscita resti `attiva`, è un cambio di codice e di prototipo) | la decisione è sua | No: come oggi |
| 3 | Token T9 bis, T6 ter `avviso/superficie` e `avviso/pulsante-entra` (nuova); Inventario · BaAvvisoTurno; decisioni 5.K e 5.R (nuova); GLOSSARY «Avviso (di turno)» | T9 bis: «gli avvisi (A114), dove «Entra» a filetto o pieno lo decide Andrea»; `avviso/superficie`: «I pulsanti riusano l'azione a filetto»; 5.K: «azioni «Entra» e «Esci dalla coda»» | **Eccezione a BaRegole 1, scritta una volta, con la ragione** (Token T9 bis): «chiara solo dove la pagina non si supera senza il gesto»; l'unica eccezione è «Entra» dell'avviso di turno, perché è il gesto che il brief di Andrea mette in primo piano. Token T6 ter `avviso/pulsante-entra` (nessun valore nuovo), `avviso/superficie` («Entra» chiara, uscita com'era), Inventario, decisioni 5.K e 5.R e glossario dicono la stessa cosa | un'unica fonte | Sì, secondo il punto 1 |
| 4 | Inventario · BaAvvisoTurno (4 righe nuove); Token T6 ter; decisioni 5.R | non c'era la distinzione nostro / dell'OS | Per ogni superficie, **che cosa controlliamo e che cosa no** (tabella qui sotto) | il 046c sa dove cambiare il codice | — |
| 5 | Elenco degli altri avvisi; BaRegole 1 | — | Elenco completo qui sotto: per ogni avviso, banner o notifica con pulsanti, se la stessa regola vale o perché no. **Nessun altro avviso modificato.** Proposta di una riga per BaRegole 1 | punto 5 del brief | No |

## Punto 4 · Per ogni superficie: che cosa è nostro, che cosa è dell'OS

«Entra» chiara si può disegnare dove l'interfaccia è nostra. Su Android con azioni standard no.

| Superficie | Nostro | Dell'OS | «Entra» chiara? |
| --- | --- | --- | --- |
| **N1, N2 · isola dinamica iOS** (Live Activity espansa) | il contenuto della vista espansa (icona, titolo, frase), i due pulsanti con il loro aspetto, il testo, l'azione al tocco | la forma e il raggio dell'isola, lo sfondo nero, le dimensioni massime, quando si espande e si riduce, la durata | **sì** |
| **N5 · attività iOS a schermo bloccato** (Live Activity) | il contenuto e i pulsanti (aspetto e testo) | il contenitore, lo sfondo e il raggio, il limite di altezza; l'apertura dell'app dopo il tocco richiede lo sblocco del telefono | **sì** |
| **N3, N4 · notifica espansa Android** (anche a schermo bloccato) | il testo, l'icona, quali azioni ci sono e che cosa fanno | con le **azioni standard**, l'aspetto dei pulsanti (testo, senza pillola piena), la cornice, il raggio e i colori; su schermo bloccato anche la visibilità del contenuto, decisa dall'utente | **no** con le azioni standard; **sì solo** in una vista personalizzata dentro la cornice dell'OS. **Da verificare in 046c** (non ho il codice) |
| **Banner in-app (prototipo)** | tutto: forma, colori, pulsanti, spazi | niente | **sì** |

**N6 e N7** del 039 non sono avvisi: sono la stanza dopo il tocco su «Entra» e non mostrano pulsanti dell'avviso; non c'è nulla da cambiare e non ci sono screenshot nuovi.

## Punto 5 · Tutti gli avvisi, banner e notifiche con pulsanti

| Avviso | Dove | Pulsanti | Vale la regola? |
| --- | --- | --- | --- |
| Avviso di turno, coda | 039 N1, N3, N5 | «Entra» · «Esci dalla coda» | **Vale** (è l'avviso del brief): «Entra» chiara, uscita di servizio |
| Avviso di attesa (DEN vuoto) | 039 N2, N4 | «Entra» · «Esci dall'attesa» | **Vale** (stessa struttura): «Entra» chiara, uscita di servizio |
| Posto libero, ingresso automatico spento | 015 K3 | nessuno: toccarla porta alla stanza (K4) | **No**: non ha pulsanti. *Segnalo una possibile incoerenza:* è lo stesso evento di N1 («si è liberato un posto»), ma K3 non ha azioni e N1 ha «Entra». Se K3 resta come notifica a sé, la regola non si applica; se si allinea a N1 (due pulsanti), varrebbe. Non l'ho toccato |
| Ingresso automatico, notifica della stanza | 015 K3 bis | una sola azione, «Esci» (nessuna sul microfono, D-025) | **No**: si è già dentro, non c'è un «entra ora»; «Esci» è un'azione di servizio sola (spenta) |
| Richiamo | 015 K7 | nessuno: toccarla apre il foglio K6 («Passa» · «Resta qui», alla pari) | **No**: l'azione sta nel foglio che si apre al tocco, e lì «Passa» e «Resta qui» sono alla pari (041) |
| Invito (chi ha BA) | 030 I1, 031 D6 | nessuno: toccarla apre il foglio I2 («Entra» · «Non ora», alla pari, attiva) | **No**: non ha pulsanti; nel foglio «Entra» e «Non ora» sono alla pari |
| Avviso su tema o lingua | 031 N6, N6 bis | nessuno: toccarla apre il DEN a microfono spento (N7) | **No**: non ha pulsanti |
| Avviso da una stanza («Vuoi passare di qua?») | 031 N8, 015 K6 | «Passa» · «Resta qui» | **No**: è un foglio, non una notifica; le due azioni sono alla pari (041) |
| Controlli a schermo bloccato (sessione già aperta) | 001 5e, 027 L1–L3 | «Spegni il microfono» · «Prossimo DEN» · «Esci» | **No**: non c'è un «entra ora» (si è già dentro) e D-025 vieta di accendere il microfono; sono controlli di servizio, già di variante propria (001b, 027) |

**Dove la regola varrebbe, se si estende:** solo K3 (015), se si allinea a N1 con due pulsanti. Per tutti gli altri avvisi la regola non ha un «Entra» da mettere in primo piano: non ha pulsanti, o l'azione sta nel foglio che si apre.

**Proposta di una riga per BaRegole 1** (nessuna scelta presa; da decidere):

> «In un avviso di turno con due azioni, quella che porta dentro adesso è chiara e l'uscita è di servizio; gli avvisi senza pulsanti non cambiano.»

Se invece si vuole una riga più generale («in qualunque notifica con due azioni…»), la regola varrebbe per K3 (allineata a N1) e per nessun altro avviso oggi: per questo propongo la forma stretta, che non apre eccezioni nuove.

## Cosa ho cercato e dove (cambio testo)

Cercato per testo in `design/` (i 5 `.dc.html` di sistema, 001, 002, 013, 014, 015, 027, 030, 031, 039; i `.md` di 039, 044, 045): «a filetto» vicino a «avviso», «Entra» a filetto / «più forte», «Dove il brief ostacola», «BaAvvisoTurno», «avviso/», «A114».

| Cercato | Dove | Esito |
| --- | --- | --- |
| «I pulsanti hanno il filetto: nessuno è luminoso.» | 039 pagina, nota di N1 ×1 | **cambiato** («Entra» chiara; l'uscita com'era; nostro / dell'OS) |
| «La notifica espansa … stessa struttura, due azioni» | 039 pagina, nota di N3 ×1 | **cambiato** (aggiunta la distinzione per Android) |
| Stile del pulsante «Entra» (filetto, testo 600) | 039 pagina, isola ×1 e attività/notifica ×1 | **cambiato** in chiara (gradiente pieno, testo scuro) |
| «Entra» a filetto o pieno lo decide Andrea | Token T9 bis ×1 | **cambiato**: ora l'eccezione a BaRegole 1 |
| «I pulsanti riusano l'azione a filetto» | Token `avviso/superficie` ×1 | **cambiato** |
| «icona, titolo, frase e due pulsanti («Entra» e l'uscita)» | Inventario, BaAvvisoTurno ×1 | **cambiato** (più 4 righe per superficie) |
| «azioni «Entra» e «Esci dalla coda»» | decisioni 5.K ×1 | **cambiato**. *Il brief dice che 5.K contiene «a filetto, “Entra” più forte»: non c'è.* Il «a filetto» è nella nota di N1 e nel changelog 039, che sono cambiati |
| «Ho messo i due pulsanti a filetto, «Entra» con il testo più forte: da validare» | 039 changelog, «Dove il brief ostacola» ×1 | **annotato** («046: risolto») invece di riscritto: è storico |
| «Entra» e l'uscita | 039 changelog, riga N1–N5 ×1 | annotato («chiara dal 046») |
| «A114» | decisioni 5.K–5.Q ×6, Token ×2, 045 GLOSSARY ×1, 044 changelog ×1 | **lasciate** dove dicono «non toccato» (storico); aggiunta 5.R |
| «avviso/» | Token `avviso/superficie`, 039 changelog ×1 | `avviso/superficie` cambiato; il 039 changelog lo cita solo come rinvio |
| «BaAvvisoTurno» | Inventario ×1, 039 changelog ×1 | Inventario cambiato; changelog 039 lasciato |

## Verifiche

- **«Entra» chiara** in N1–N5 (prototipo e screenshot); il testo non è cambiato. N6 e N7 non mostrano pulsanti dell'avviso: nessun cambio.
- **Un'eccezione sola a BaRegole 1**, scritta in Token T9 bis; Token T6 ter, Inventario, 5.K, 5.R e GLOSSARY dicono la stessa cosa.
- **tokens.dart:** non modificato.

## Dove il brief ostacola

- **N6 e N7 non sono avvisi con «Entra».** Il brief li nomina: sono la stanza dopo il tocco. L'unico «banner del prototipo» è la superficie di N1–N5.
- **Il secondo pulsante è già `spenta` nel render, ma i documenti 039 lo dicevano «a filetto»** come «Entra». Il brief chiede di non cambiarlo: non l'ho cambiato; lo segnalo come scelta tua (punto 2).
- **5.K non contiene «a filetto, “Entra” più forte».** Quella frase era nel changelog 039 e nella nota di N1; ho cambiato quelle e 5.K.
- **Android con azioni standard.** Non posso garantire che «Entra» chiara si possa fare: dipende da come il codice crea la notifica. Dico che cosa è dell'OS e rimando a 046c per la verifica.
- **K3 (015) e N1 (039) descrivono lo stesso evento in due modi** (senza azioni, con «Entra»): non l'ho toccato; da decidere.
- **BaRegole 1 non è nel progetto.** Propongo la riga; non la scrivo in nessun file della repo.
- **Documenti della repo** (`aperte.md`, `regole.md`): fuori dal progetto; A114 si può chiudere con questa decisione.
