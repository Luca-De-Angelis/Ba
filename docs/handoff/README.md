# Handoff: la porta d'ingresso

Se arrivi da fuori e non sai da dove cominciare, parti da qui. Questa cartella spiega che cosa è la repository, che cosa è il prototipo che contiene e che cosa **non** è, e dove si innesta il resto (il server, l'audio in tempo reale). Ogni affermazione è verificata nel codice o nei documenti; dove non si poteva, c'è scritto «da verificare».

Scritta il 18 novembre 2026 (task 025) e riletta per intero il 2 dicembre 2026 (task 026), con `main` al task 037c. La lingua del progetto è l'italiano: se serve l'inglese per il team, si chiede dopo.

## Che cos'è BA, in dieci righe

1. **Un social vocale basato sulla presenza.** Le persone stanno nei **DEN**: spazi vocali con un **palco di massimo 8 persone che parlano** e un pubblico che ascolta (`CLAUDE.md`, brief v2.1 §1).
2. **Si entra sempre nel pubblico** e si sale sul palco se c'è posto, sempre a microfono spento (D-006, D-007); chi ascolta può mettersi in coda.
3. **Dentro un DEN possono esistere sotto-DEN:** gruppi fino a 8 persone che ascoltano il DEN e parlano fra loro; chi riceve la parola è sentito da tutti.
4. **Tutto è effimero per scelta:** nessuna conversazione si può riascoltare, niente archivi né cronologie (D-004).
5. **L'app è per lo più non guardata:** si usa in tasca, al buio, a schermo spento. Gli stati critici (microfono acceso o spento, chi ti sente) non si affidano mai alla sola vista o al solo colore.
6. **L'ingresso è morbido:** si arriva senza essere annunciati, né con suoni né con animazioni (D-034). Non esiste una chat testuale nelle stanze.
7. **Il pubblico è il contenuto:** nessuna star al centro; un abbonato non deve apparire superiore, solo attrezzato meglio.
8. **Si comincia in ascolto**, con un codice via email e un nickname; **non esiste un tipo di account**: il numero di telefono e l'autorizzazione a parlare si chiedono al volo, quando si vuole salire sul palco, o con un passo facoltativo a fine registrazione, e si revocano in un solo passo (D-031, D-056, D-057, D-058).
9. **Un'app Flutter, iOS e Android,** una sola base di codice; tema unico scuro; telefono da 360 dp e tablet dalla beta 1, per ora solo in verticale (D-019, D-020, D-022).
10. **Cinque lingue** (italiano, inglese, francese, spagnolo, tedesco); il claim è «La Live sei tu».

## Che cosa contiene la repository

```
ba/
├── CLAUDE.md           le istruzioni per chi lavora al codice con Claude Code
├── README.md           lo scheletro della repo e il ciclo di un task
├── .github/            la CI (ci.yml) e il template della pull request
├── .claude/commands/   il comando /verify (la verifica prima della pull request)
├── docs/               decisioni, glossario, funzionalità, brief, task, report, ricerca, ADR, e questa cartella
├── design/             le consegne di Claude Design: token, inventario dei componenti, prototipi
└── app/                il progetto Flutter: design system, galleria, traduzioni, test
```

Le **fonti di verità, in ordine** (`CLAUDE.md`): [`docs/DECISIONS.md`](../DECISIONS.md) (le decisioni prese: non si cambiano senza chiedere), i brief in [`docs/brief/`](../brief/README.md) (dove divergono, vale l'ultimo), [`app/lib/design_system/tokens.dart`](../../app/lib/design_system/tokens.dart) (ogni valore visivo), i documenti di design in [`design/system/md/`](../../design/system/md/inventario-componenti.md) (sono copie di lettura: se divergono vale `tokens.dart`), i task in [`docs/tasks/`](../tasks/README.md) e le consegne in [`design/handoff/`](../../design/handoff/README.md). Il lessico è quello di [`docs/GLOSSARY.md`](../GLOSSARY.md), il registro delle funzionalità è [`docs/FEATURES.md`](../FEATURES.md).

## Che cos'è il prototipo, e che cosa non è

**È:** un **design system in Flutter** (i token e 60 componenti `Ba…` più `showBaFoglio`, ciascuno con i suoi test), una **galleria** per vederli in Chrome e un **prototipo navigabile** in Chrome (task 024, 037c): parte dal login, collega le pagine e i fogli già costruiti con dati finti, e permette di provare l'accesso, l'elenco, la stanza, la coda, creare e gestire un DEN, le persone e gli inviti, la scoperta, gli avvisi e la posizione, e l'autorizzazione a parlare con la sua revoca. Più la documentazione di progetto. Il lavoro è stato fatto con Claude Code, un task alla volta ([`docs/tasks/`](../tasks/README.md), con un report per ciascuno in [`docs/reports/`](../reports/)).

**Non è:**

- **un'app che funziona:** `main.dart` è uno schermo vuoto. Il prototipo ha schermate, navigazione e accesso, ma **finti**: nessun server, nessuna voce, nessuna autenticazione, nessuna persistenza (lo stato è in memoria e ricaricare riparte dal login), nessuna notifica di sistema, nessun timer. **Il web è uno strumento di sviluppo e di dimostrazione, non una piattaforma di prodotto (D-030)**: il prototipo non è un'app e non si porta in produzione così com'è;
- **un server:** nessun codice del server, della connessione, della trascrizione;
- **audio:** nessuna integrazione con LiveKit o con altro; nessun suono, nessuna vibrazione (esistono solo i valori e la specifica);
- **dati veri:** persone, nomi, conteggi, il numero di telefono (`+39 ••• ••• 0000`), la data («12 novembre 2026») e il codice (`123456`) della galleria e del prototipo sono di prova; nessun servizio esterno è collegato.

Il team di sviluppo ha il suo server e il suo audio: **non stanno in questa repo** (`CLAUDE.md`). I punti dove il codice si innesta con il resto sono in [produzione](produzione.md).

## I file di questa cartella

| File | Che cosa trovi |
| --- | --- |
| [avvio.md](avvio.md) | Come farlo girare: la versione di Flutter, le dipendenze, la galleria in Chrome, analisi e test |
| [prototipo.md](prototipo.md) | Il prototipo navigabile in Chrome: come si lancia e si naviga, il pannello di prova, i percorsi 1–46 da provare, che cosa è finto, quali schermate sono collegate |
| [architettura.md](architettura.md) | Come è fatto: la struttura di `app/lib/`, i principi, il modello della stanza, come si aggiunge un componente o un token |
| [componenti.md](componenti.md) | La tabella dei componenti, ricavata dal codice: stati, token, test, fonte di design, note per la produzione; e quelli non ancora costruiti |
| [schermate.md](schermate.md) | Dalle schermate dei prototipi ai componenti: quali esistono e quali no |
| [schermate-ingresso-e-profilo.md](schermate-ingresso-e-profilo.md) | L'elenco vero delle schermate dal login alla pagina prima della home (A) e della sezione «Io» (B), con stati, file, percorsi, cosa hanno di Sipario e documento di Design (059r); in fondo ciò che è finto o da disegnare da zero |
| [regole.md](regole.md) | Le regole di prodotto che toccano il codice, in forma operativa, con la decisione di ciascuna |
| [coppie-fogli.md](coppie-fogli.md) | Le 54 coppie di azioni dei fogli (041): per ognuna dove vive nel codice, le varianti oggi e quelle attese, e l'esito (ok, cambiata, diverge) |
| [aperte.md](aperte.md) | **Una sola lista** di ipotesi e voci aperte: la domanda agli stakeholder, dove sta, che cosa cambia se la risposta è diversa e lo stato (risposta ricevuta, aperta, per il legale, senza domanda); il debito dei test |
| [produzione.md](produzione.md) | Dal prototipo alla produzione: che cosa è finto, i punti d'innesto con server e audio, suono e vibrazione, accessibilità, traduzioni, CI |

## Da dove cominciare

**Se sviluppi in Flutter.** [avvio](avvio.md) per farlo girare e provare la galleria e il prototipo; [prototipo](prototipo.md) per vedere come si compongono le pagine con i componenti (e che cosa è finto); poi [architettura](architettura.md) e [componenti](componenti.md); poi [regole](regole.md) (le regole che il codice deve rispettare) e [schermate](schermate.md) (che cosa resta da costruire). Quando aggiungi un componente, aggiungi la sua riga in [componenti](componenti.md): il test lo controlla.

**Se sviluppi il server o l'audio.** Parti da [produzione](produzione.md): che cosa si aspettano i componenti in ingresso (`BaPersonaPalco`, `parla`, `ampiezza`, `BaPayloadStanza`), che cosa non esiste, e il suono e la vibrazione. Poi [regole](regole.md) (D-025 il microfono si spegne solo da fuori, D-029 lo stato del microfono appartiene alla connessione, D-034 gli annunci) e le voci A57 (Live Activity e controlli a schermo bloccato) e A59 (podcast e microfono) in [aperte](aperte.md). Del prototipo ti serve sapere che cosa è finto e dove si sostituisce: [prototipo](prototipo.md) e [produzione](produzione.md). La tabella degli eventi di suono e vibrazione è in [`design/handoff/015/suono-e-vibrazione.md`](../../design/handoff/015/suono-e-vibrazione.md).

**Se gestisci il prodotto.** Parti da [prototipo](prototipo.md): i percorsi 1–46 si provano in Chrome senza installare altro che Flutter e Chrome ([avvio](avvio.md)); poi [aperte](aperte.md) (una sola lista, con lo stato di ogni voce: quali domande hanno avuto risposta, quali sono aperte, quali sono per il legale), [schermate](schermate.md) e [regole](regole.md); per le funzionalità il registro [`docs/FEATURES.md`](../FEATURES.md) e per le decisioni [`docs/DECISIONS.md`](../DECISIONS.md).

## Come si tiene aggiornata

- **Quando si aggiunge un componente**, si aggiunge una riga in [componenti](componenti.md): il test [`app/test/documentazione_test.dart`](../../app/test/documentazione_test.dart) fallisce se manca, se un link relativo di questa cartella è rotto, se questo indice non elenca un file, se manca uno dei file attesi o se i percorsi numerati di [prototipo](prototipo.md) non sono consecutivi. Lo dice anche `CLAUDE.md`.
- **Quando cambia una decisione o una regola**, si aggiornano [regole](regole.md) e, se serve, [aperte](aperte.md). Una decisione non si cambia in silenzio: se ne aggiunge una nuova in `DECISIONS.md`.
- **Ogni report di task** ha una riga «Impatto sull'handoff» (che cosa cambia qui; «nessuno» se niente) e il template della pull request ha la stessa voce. L'ultima rilettura completa è il task 026 (2 dicembre 2026, `main` al 037c); il consolidamento 3 di Claude Design (038) è stato portato dal task 038c, e le sue note hanno la risposta in [aperte](aperte.md), sezione D. Dopo ogni giro di design o di codice che cambia le schermate, i percorsi o i numeri qui scritti, si rilegge la parte toccata.
- **Le affermazioni «da verificare»** sono elencate nel report del task 025 ([`docs/reports/025.md`](../reports/025.md)): chi può verificarle le chiude qui.
