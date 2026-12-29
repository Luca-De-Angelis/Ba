# Avvio: farlo girare

Come far partire il progetto sul tuo computer, lanciare analisi e test, e aprire la **galleria** (la pagina di sviluppo che mostra i componenti in Chrome). Tutti i comandi si lanciano da `app/`, salvo dove è scritto.

Torna all'[indice](README.md). Dopo questo file: [architettura](architettura.md).

## Che cosa serve

| Cosa | Valore | Dove è scritto |
| --- | --- | --- |
| Flutter | **3.47.9**, canale `stable`, fissato di proposito | [`.github/workflows/ci.yml`](../../.github/workflows/ci.yml) (`flutter-version`) e la riga di [`CLAUDE.md`](../../CLAUDE.md) sulla CI |
| Dart | `^3.13.7` (arriva con Flutter) | [`app/pubspec.yaml`](../../app/pubspec.yaml) (`environment`) |
| Chrome | per la galleria (il web serve solo a questo, D-030) | — |
| Xcode, Android SDK, emulatori | per costruire l'app su iOS e Android | **da verificare**: in questa fase non sono stati provati (il lavoro è fatto con la galleria e i test) |

La versione di Flutter si aggiorna in un task a parte, e quando si aggiorna in locale si aggiorna anche in `ci.yml`: lo dice `CLAUDE.md`. La voce «Aggiornamento di Flutter» di [`DECISIONS.md`](../DECISIONS.md) (sezione «Aperte») elenca che cosa controllare quando lo si fa: i delegati Material e Cupertino del file di traduzioni generato e i test sensibili ai tempi.

Installare Flutter sul tuo computer non è descritto qui: segui la guida ufficiale di Flutter (**da verificare**: non provato, perché dipende dal sistema operativo). Per controllare di avere la versione giusta: `flutter --version` deve dire 3.47.9.

## I comandi

Provati il 2 dicembre 2026 su Windows 11, con Flutter 3.47.9 (la versione fissata), da `main` al task 037c.

| Comando | A che cosa serve | Provato |
| --- | --- | --- |
| `flutter pub get` | installa le dipendenze: solo Flutter, `flutter_localizations` e `intl` (e `flutter_lints` per l'analisi) | sì: risolve e termina |
| `flutter analyze` | l'analisi statica, la stessa della CI | sì: nessun avviso |
| `flutter test` | tutti i test, la stessa cosa che fa la CI. Non ci sono test golden (immagini di riferimento) | sì (29 dicembre, task 056c): **1303 test verdi e 1 saltato** (storia: 1254 alla 050c; la 051c e le sue correzioni arrivano a 1263; la 053c a 1269; la 052c ne aggiunge otto (il logo animato, la splash, il prototipo che parte dalla splash, la galleria) e arriva a 1277; la 054c ne aggiunge 19, quasi tutti nel gruppo con il font vero, `moduli/misure_font_vero.dart` (14 casi della tabella con `PaginaStanza` intera) e arriva a 1296; la 055c ne aggiunge sette e arriva a 1303: tre del palco in `moduli/palco.dart` e quattro casi della galleria in `moduli/misure_font_vero.dart`; sempre in file esistenti, nessun nuovo `_test.dart`, sempre 66 moduli; la 056c non ne aggiunge: sostituisce costanti con token). Misure sulla macchina di Luca: **047c, 10 dicembre**, 44,0 e 46,3 s; **049c, 12 dicembre**, 50,3 e 49,3 s con `Measure-Command` e 47 s alla terza corsa; **050c, 28 dicembre**, 51,9, 48,9 e 50,2 s; **051c, 28 dicembre** (1257 test più 1 saltato), 43,5, 46,4 e 45,2 s; **051c correzioni, 28 dicembre** (1261 test più 1 saltato), **62,9 s** alla prima corsa (**include la risoluzione delle dipendenze**), 48,4 e 50,7 s; **051c seconda correzione, 28 dicembre** (1263 test più 1 saltato), 43,0, 44,2 e 45,6 s in tre corse; **053c, 28 dicembre, dopo la correzione del lucchetto aperto** (1269 test più 1 saltato), 47,1, 45,4 e 46,0 s in tre corse, 0 «would not hit test»; **052c, 28 dicembre** (1277 test più 1 saltato), **54,6 s** alla prima corsa (**con `pub get`**), 48,7 e 48,1 s, 0 «would not hit test». **054c, 29 dicembre** (1296 test più 1 saltato), **69,3 s** alla prima corsa (a freddo: `pub get` era già stato fatto da `analyze`), 55,3 e 59,4 s, 0 «would not hit test», `tokens.dart` invariato. **Margine della 054c:** il tetto di 65 s reggeva ma il margine era scivolato (55–59 s); se un task futuro supera i 65 s va riguardato il gruppo `misure_font_vero.dart` (per esempio meno casi della tabella o la stanza meno completa). **055c, 29 dicembre** (1303 test più 1 saltato), **47,9** s alla prima corsa (senza `pub get`, già fatto da `analyze`), 50,9 e 51,0 s, 0 «would not hit test», `tokens.dart` allora invariato (il vecchio sha256 `371b17c5…` non vale più, vedi la 056c): ora siamo a 48–51 s, sotto la 054c, e il margine rispetto ai 65 s è di nuovo comodo. **056c, 29 dicembre** (1303 test più 1 saltato, nessun test nuovo), **53,2**, 55,4 e 56,9 s in tre corse, 0 «would not hit test», `flutter analyze` pulito, `FFC247` 0: sono 4–6 s sopra la 055c (47,9 · 50,9 · 51,0) senza un file né un test in più, quindi non li spiega il codice ma probabilmente la macchina; da riguardare al prossimo task; il margine sui 65 s resta di 8–10 s. **Il `tokens.dart` che vale** (toccato una sola volta, 056c, D-071) ha sha256 `cd0f9217500dce8e39b3fe4a483095572e350bae3ec8957a0d3ce53eb6cded4a`. **L'ultima misura sulla macchina di Luca è quella della 056c e sostituisce le precedenti, che restano nello storico qui sopra; base dei test: 1303 + 1 saltato.** La macchina di Claude Code ha fatto 39, 44 e 44 s (non confrontabile). Un solo file: `flutter test test/gruppo_righe_test.dart`; un test dei file piccoli: lo stesso comando e `--plain-name` con il nome del file (per esempio `riga_den_test`), perché ogni gruppo porta il nome del vecchio file |
| `flutter run -d chrome -t lib/galleria/main_galleria.dart` | apre la **galleria** in Chrome | sì il 18 novembre (non rifatto il 2 dicembre: apre una finestra di Chrome): compila, apre Chrome, avvia l'applicazione («Starting application from main method») e mostra i comandi interattivi (`r` hot reload, `R` hot restart, `q` esci). L'aspetto delle pagine non è verificabile da un comando: va guardato |
| `flutter run -d chrome -t lib/prototipo/main_prototipo.dart` | apre il **prototipo navigabile** in Chrome (parte dalla splash, 052c; dati finti; dal 054c ha l'interruttore «Telefono basso 360 × 640»: [prototipo](prototipo.md)) | sì, **verificato da Luca in Chrome (28–29 dicembre)**, e il 29 dicembre anche il palco che si assesta in 320 ms (055c) e, dopo il consolidamento dei token (056c), splash, barra in basso, home, stanza e avviso, con «riduci movimento»; l'aspetto e la tastiera vera non si provano da un comando; la compilazione per il web è provata con il comando sotto |
| `flutter build web -t lib/prototipo/main_prototipo.dart` | compila il prototipo per il web senza aprirlo | sì (2 dicembre): compila in circa 22 secondi e scrive dove si indica con `--output`; stesso avviso sui font delle icone di Cupertino, che non è un errore |
| `flutter build web -t lib/galleria/main_galleria.dart` | compila la galleria per il web senza aprirla; scrive in `app/build/web` (cartella ignorata da git) | sì: compila in circa 30 secondi il 2 dicembre (il 18 novembre, senza cache, circa 110). Stampa un avviso sui font delle icone Material e Cupertino, che non ci sono (`uses-material-design: false` in `pubspec.yaml`): l'avviso non è un errore e la build riesce |

Note:

- **Le traduzioni si generano da sole.** `flutter pub get`, `flutter analyze` e `flutter test` rigenerano i file `lib/l10n/app_localizations*.dart` dai file `.arb` (`generate: true` in `pubspec.yaml`, configurazione in [`app/l10n.yaml`](../../app/l10n.yaml)). I file generati **non sono nella repo** (li esclude `app/.gitignore`) e l'analisi li ignora (`analysis_options.yaml`). Se cambi un `.arb` e un test vede il testo vecchio, lancia `flutter gen-l10n`.
- **Il prezzo del primo test e di ogni file.** Il primo `flutter test` compila tutto e ci mette di più. Poi **il tempo dipende dal numero di file `_test.dart`, non dai test**: ognuno costa circa 1 s di avvio e compilazione, in serie. Per questo i file piccoli stanno in `app/test/moduli/` e girano in cinque gruppi (`gruppo_*_test.dart`); l'intera suite (1303 test) è misurata sulla macchina di Luca a ogni task, vedi la riga di `flutter test` qui sopra; tetto 65 s: la regola è in [regole](regole.md).
- **`main.dart` oggi è uno schermo vuoto** del colore di fondo, senza Material ([`app/lib/main.dart`](../../app/lib/main.dart)): l'app vera non esiste ancora. Per vedere qualcosa si usano la galleria (i componenti) e il prototipo (le pagine, con dati finti).
- **La CI** lancia lo stesso: dipendenze, `flutter analyze`, `flutter test` e un controllo che nel design system non si importi Material né Cupertino. Vedi [produzione](produzione.md).

## La galleria

Sta in [`app/lib/galleria/`](../../app/lib/galleria/): una pagina per componente (o gruppo di componenti), con un menu in cima per scegliere. I suoi testi sono fissi (non passa dalle traduzioni, D-030) e usa solo i token. **Non fa parte dell'app.**

| Pagina | Che cosa mostra | Controlli (i nomi dei pulsanti) |
| --- | --- | --- |
| **BaTouchable** | le aree toccabili e il feedback di tocco | «Mostra le aree toccabili», «Riduci movimento», «Larghezza 360/744» |
| **BaPresenza** | le presenze ai cinque diametri, le 12 tinte, le 5 sagome, i glifi | «Parla», «Ampiezza», «Voci», «Linea instabile», «Persa», «Scheletro», «Mutata», «Bloccata», «Microfono spento: altri / io», «Ha la parola», «Immagine caricata / fallita», «Riduci movimento», «Simula voce» |
| **BaPalco** | una **stanza finta**: intestazione, palco, pubblico e barra delle azioni veri; toccando una presenza si apre la scheda, «Altro» apre le azioni oltre la terza | «Persone −/+», «Parlano», «Persa», «Scheletro», «Congelato», «Larghezza», «Altezza», «Testo 1,0/2,0», «Riduci movimento», «Prima persona» (cicla gli stati con glifo), «Lingua» (IT, EN, FR, ES, DE) |
| **Controlli** | le quattro varianti di pillola, la coppia, la barra con 1–6 azioni, il pubblico con 0, 1, 2, 3 e 14 | «Larghezza», «Testo», «Riduci movimento», «Azioni −/+» |
| **Fogli e messaggi** | una schermata finta con un pulsante per ogni foglio (richiesta, invito, scheda), e i due messaggi | «Larghezza», «Testo», «Riduci movimento», «Messaggio» (nessuno, neutro, errore) |
| **Accesso, creazione e coda** | i nove componenti dei task 013–015 nei loro stati: campi di testo, codice (si scrive davvero), scelta del tipo, chip, punti di aggancio, interruttori, righe di coda, fascia d'attesa e banda del posto | «Larghezza», «Testo», «Riduci movimento», «Codice» (cambia stato: scrittura, sbagliato, scaduto, nuovo invio con attesa), «Svuota il codice» |
| **Fogli di contenuto** | i contenuti dei fogli (task 023a): il foglio a più passi «Sali sul palco» e «Crea un DEN» (avviso, numero, codice, consenso) e i fogli della coda («Mettiti in coda» con e senza «Aspetta con altri», «Aspetta con altri», «Le tue code», «Coda piena», «Vuoi passare di qua?») | «Larghezza», «Testo», «Riduci movimento», «Codice» (scrittura, sbagliato, scaduto, attesa: vale al prossimo apri); dentro il foglio «Continua» e «Indietro (di prova)», che esistono solo qui |
| **Fogli di creazione e gestione** | i contenuti dei fogli del 014 (task 023b): «Crea un DEN» (tipo, nome con il «Quando» spento, descrizione, tema e lingua, invitati solo per il privato, riepilogo, creazione non riuscita), il nuovo sotto-DEN e «Gestisci» (menu, descrizione, co-amministratori con un posto libero e al limite, persone, conferme di rimozione e di termine) | «Larghezza», «Testo», «Riduci movimento», «Creazione» (riesce o non riesce) e «Nome» (libero o già usato): valgono al prossimo apri; dentro il foglio «Continua» e «Indietro (di prova)», che esistono solo qui |
| **Stanza ed elenco** | i componenti delle pagine di partenza (task 029): l'intestazione della stanza nei cinque stati, la riga di stato, l'alone acceso e spento, le righe dell'elenco dei DEN (viva, spenta, su invito), le impostazioni (valore, interruttore, azione con la conseguenza scritta, permesso negato con «Apri»), le persone bloccate (con «Sblocca») e l'account chiuso che copre la schermata finta (B1, B1 bis, B2) | «Larghezza», «Testo», «Riduci movimento» e «Account chiuso» (nessuno, B1, B1 bis, B2); «Sblocca» passa a «Sblocco…» e «Richiedi revisione» a «Richiesta inviata», solo qui |
| **Persone e inviti** | la ricerca (vuota, due Sara con l'alias, nessun risultato, errore di rete), le righe di persona (da aggiungere, aggiunta, nell'invito, scegli), il selettore (nessuno, scelti, limite), il richiamo con la conferma e «Sei stato invitato» (foglio, scaduto, annullato); due pulsanti mostrano il posto riempito dei passi «Invita» e «Co-amministratori» | «Larghezza», «Testo» e «Riduci movimento»; «Aggiungi», «Invita» e il richiamo passano agli stati successivi solo qui |
| **Scoperta** | le righe e i fogli del 031 (task 034): un DEN con il motivo e con «zona abituale», le persone disponibili con «● Disponibile», i punti di aggancio, «Disponibile a chiacchierare» (conferma e riga di stato con «Spegni») e il permesso per gli avvisi e per la posizione, con lo stato dopo il rifiuto | «Larghezza», «Testo 1,0 / 1,4 / 2,0», «Riduci movimento» |
| **Code e attese** | le code e le attese del 039c (D-060): la fascia «In coda» / «In attesa» con la frase, le righe «Le tue code e attese» (con l'uscita giusta), e **l'avviso** `BaAvvisoTurno` nei due casi, coda e attesa. **L'isola iOS, la notifica Android e l'attività iOS bloccata sono superfici di sistema: qui si vede solo la struttura**; nessun nome, posizione, conteggio né conto alla rovescia | «Larghezza 360/744», «Testo 1,0 / 1,4 / 2,0», «Riduci movimento»; il tocco su «Entra» e sull'uscita scrive «Ultimo tocco» |

Che cosa fanno i controlli di sempre:

- **Testo 1,0 / 2,0**: il testo di sistema, normale o al massimo (2,0 è il tetto che l'app rispetta). A 2,0 nessun testo si deve tagliare e ciò che sta sopra le azioni scorre.
- **Larghezza 360 / 744**: il telefono più stretto di riferimento (D-022) e il tablet verticale. Il tablet si decide sulla **larghezza** dello schermo, da 600 dp, mai sull'orientamento (D-027).
- **Riduci movimento**: simula l'impostazione di sistema; le animazioni diventano immediate.
- **Lingua** (solo nella pagina del palco, che usa le chiavi di traduzione): cambia lingua alla stanza finta.
- **Altezza** (palco): fa cedere il palco senza ridimensionare la finestra, per vedere il diametro scendere.

Sui due fogli e sulla scheda: aprendoli nella stanza finta le presenze dietro si attenuano (`dietro` di `BaPalco`) finché il foglio è aperto.

Il dettaglio di ogni pagina è anche in [`app/README.md`](../../app/README.md). Per la mappa dei componenti vedi [componenti](componenti.md).

## Il prototipo navigabile

Una pagina web in Chrome che parte dalla splash (052c) e si naviga come un'app, con dati finti (task 024 e 037c, D-030: strumento di sviluppo e di dimostrazione). Da `app/`:

```
flutter run -d chrome -t lib/prototipo/main_prototipo.dart
```

Una cornice da telefono al centro e, fuori, un pannello dello strumento (testo 1,0, 1,4 e 2,0, riduci movimento, larghezza 360 e 744, «Torna all'inizio», i codici di prova e una trentina di tasti che simulano gli eventi: l'elenco è in [prototipo](prototipo.md), «Il pannello di prova»). **Ricaricare la pagina riparte dalla splash (052c)**: lo stato è in memoria. Come si naviga, i percorsi da provare e che cosa è finto sono in [prototipo](prototipo.md).
