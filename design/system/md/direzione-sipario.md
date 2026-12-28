*Documento · 27 dicembre 2026 · 050b*

# BA · Direzione Sipario

Tutto ciò che è deciso per la direzione A, aggiornato con le decisioni di Luca del 27 dicembre. Cambiano aspetto e tono; flussi, schermate e decisioni di prodotto restano. Nessun file di token è stato modificato.

### 1. Sintesi

Sipario dà a BA un carattere **acceso, sicuro, in primo piano**. Il colore è l’identità di ciò che si ascolta (ogni DEN accende la schermata con le tinte delle sue presenze) e lo stato «in corso» è il protagonista, con parola e segno. Il colore d’azione è **uno solo: il giallo del logo, \#FCD34D**.

### 2. Decisioni di Luca (27 dicembre)

- **Un solo giallo.** L’azione chiara passa da \#FFC247 a \#FCD34D, lo stesso del logo. L’ambra \#FFC247 non esiste più: non compare in nessuna schermata né in nessuna tabella.
- **Barra in basso di sole icone.** Nomi per screen reader e suggerimento al passaggio.
- **La riga «Di chi segui» resta.** È una novità di prodotto, non una scelta estetica: vedi la sezione 12, dove è registrata come decisione aperta.

### 3. Colore e superfici

| Elemento               | Valore    | Uso e contrasto                                                                                                                                 |
|------------------------|-----------|-------------------------------------------------------------------------------------------------------------------------------------------------|
| Fondo                  | `#0D0C0B` | Sfondo delle schermate; le stanze ricevono un lavaggio con le tinte delle presenze (opacità .06–.34).                                           |
| Superficie             | `#171513` | Schede e barre.                                                                                                                                 |
| Testo                  | `#F4EFE8` | 17,1:1 sul fondo.                                                                                                                               |
| Testo secondario       | `#A8A098` | 7,6:1 sul fondo.                                                                                                                                |
| Azione chiara e logo   | `#FCD34D` | Una sola chiara per schermata. 13,6:1 sul fondo, 12,6:1 sulla superficie, 10,9:1 sulla pillola della barra; testo scuro `#100F0E` sopra 13,3:1. |
| Pillola attiva (barra) | `#26221E` | Bordo `#8A837B`: 4,2:1 sulla pillola, 5,2:1 sul fondo.                                                                                          |
| Errore                 | `#E4705B` | Invariato: solo testo e filetto di un errore, mai come accento.                                                                                 |

Anello di focus: 2 px `#F4EFE8`, 17,1:1 sul fondo. Il giallo del logo e quello dell’azione sono lo stesso valore: nella home resta un solo accento.

### 4. Tipografia

- **Titoli:** Bricolage Grotesque 700, interlinea stretta. 40 dp nella home (senza titolo «DEN», c’è il logo), 36 nella stanza, 34 nell’hero, 24–22 nelle schede.
- **Corpo:** Instrument Sans, come oggi.
- **Marcatori:** IBM Plex Mono, maiuscolo spaziato, per stato e sezioni.

### 5. Logo

Versione **C22** del file «BA versioni cromatiche»: raggi e «ba» in `#FCD34D`, senza riquadro, a sinistra dell’intestazione della home (48 dp a 375, 60 dp a 744). Il segno nella pagina è ricostruito dal PDF: per la produzione serve il file originale. Il logo è un asset, non un token.

### 6. Home

- **Intestazione:** logo a sinistra, «in ascolto» con cuffie a destra.
- **Filtri a pillole** (Tutti, Vicino a te, In italiano, temi…): il filtro scelto ha bordo marcato e spunta.
- **In primo piano:** un DEN grande con «in corso» (parola e punto), le presenze e le informazioni con icona.
- **Righe che scorrono di lato:** Temi, Vicino a te, Di chi segui (decisione di prodotto aperta, sezione 12), con la scheda successiva che si intravede.
- **Aperti ora:** colonna a 375, due colonne a 744.
- **Icone sulle schede, ognuna con la sua parola:** lucchetto aperto + «Aperto» (entra chiunque), segnaposto + «Vicino», persone + «3 sul palco». La parola è visibile e fa parte del nome letto dallo screen reader («Aperto: entra chiunque»). Su due righe se non entra.
- **Barra in basso, solo icone:** Home, Cerca, «Crea un DEN» al centro (bottone giallo 56 dp, unica chiara), Persone, Io. La voce attiva ha una pillola 64 × 44 dp centrata sull’icona, con bordo e icona più marcati. Nomi come testo per screen reader e suggerimento.

### 7. Stanza da ascoltatore e palco

Titolo grande, marcatore «in corso», informazioni sotto il titolo, tutte con icona: persone + numero dei presenti sul palco, cuffie + «Ascolti.», microfono barrato + «TU» sul palco. Qui l’icona con il numero non porta uno stato (lo stato è «in corso», con parola e punto), quindi basta il segno; il nome per screen reader deve dire «N sul palco». Sulle schede della home, dove l’icona porta un’informazione che si sceglie (aperto, vicino), la parola c’è sempre. «Sali sul palco» è sempre chiara nella barra; sul palco la chiara è «Accendi il microfono». Le presenze mostrano il segno del microfono spento.

### 8. Avviso espanso con «Entra»

Forma isola (039 N1) e Android a schermo bloccato (039 N3). «Entra» è chiara, «Esci dalla coda» a filetto. Testo: «Si è liberato un posto. Hai pochi secondi per entrare.» e, sotto, «Entri a microfono spento. Nessun nome, nessuna posizione.»

### 9. Movimento

| Momento                 | Durata e curva                            | Versione ridotta                   |
|-------------------------|-------------------------------------------|------------------------------------|
| Salire sul palco        | 420 ms · `cubic-bezier(0.2, 0.8, 0.2, 1)` | Dissolvenza 120 ms, senza crescita |
| Arrivo dell’avviso      | 320 ms · `cubic-bezier(0.2, 0.9, 0.3, 1)` | Dissolvenza 120 ms, senza pulsare  |
| Cambio del microfono    | 260 ms · `cubic-bezier(0.4, 0, 0.2, 1)`   | Il segno cambia subito             |
| Scorrimento di una riga | 280 ms · `cubic-bezier(0.2, 0.8, 0.2, 1)` | La riga salta alla scheda          |
| Cambio di filtro        | 200 ms · `cubic-bezier(0.4, 0, 0.2, 1)`   | Cambio immediato                   |
| Pillola della barra     | 240 ms · `cubic-bezier(0.2, 0.8, 0.2, 1)` | La pillola compare subito          |

Il punto «in corso» pulsa piano (1,8 s) e si ferma con «riduci animazioni». Nessun lampeggio. Le durate non sono provate su dispositivo.

### 10. Tono dei testi

Le frasi sono d’esempio; le etichette dei pulsanti no (decise).

- Il DEN è vuoto: «Nessuno sul palco, per ora. Il palco è libero: sali tu, o mettiti in attesa.»
- Sei in coda: «Sei in coda. Quando si libera un posto, ti avvisiamo subito.»
- La linea è caduta: «La linea è caduta. Non ti sentono e non li senti. Riprovo io.» *(senza numero: il tempo non promette mai più del reale, 015 P1 bis)*
- Microfono negato: «Il microfono è chiuso nelle impostazioni del telefono. Resti in ascolto quanto vuoi.»
- Turno scaduto, il testo già deciso (039 T1): «Il tuo turno è scaduto» · «Non è arrivata una risposta in tempo, così il posto è andato al prossimo. Sei fuori dalla coda.» · «Mettiti in coda di nuovo».
- Vicino a te, vuoto: «Nessun DEN qui vicino, per ora. Intanto guarda i temi.»
- Di chi segui, vuoto: «Nessuno di chi segui è sul palco adesso. Quando sale qualcuno, lo trovi qui.» *(dipende dalla decisione aperta, sezione 12)*

**Attenzione:** la schermata «linea persa» già decisa (Fase 2, 5f) contiene ancora «Riprovo io fra 8 secondi». Questa pagina non la tocca: se Luca è d’accordo con il numero tolto, va allineata anche lì.

### 11. Costo sui token (proposta, non applicata)

**Ritoccati** (stesso nome, valore nuovo): `azione/chiara` e `azione/chiara-piena` (sabbia → \#FCD34D) e la scala dei titoli in T5. **Nuovi:** `den/lavaggio` (tinta del DEN, opacità .06–.34) e `azione/chiara-ombra`. A costo zero: titoli dentro la scala esistente, punto che pulsa, frasi, presenze che entrano, barra e righe orizzontali (raggi e spazi già in T7). Il logo è un asset.

**Nessun file di token è stato modificato.** L’hash sha256 di `tokens.dart`, calcolato sul file nell’albero 049, è `cb48c0d981ff0d3a4889463f6a72c8982c93be735ccc34e1876805e66c9fd32a`; è lo stesso del 048. Una copia non modificata è nel pacchetto per il confronto.

### 12. Decisione di prodotto aperta · «Di chi segui»

La riga «Di chi segui» mostra **per nome** chi è sul palco tra le persone seguite. Non c’è nei brief e non è una scelta estetica: presuppone che esista il «seguire» e che la presenza sul palco sia visibile a chi segue. Luca la tiene nel disegno; resta una **decisione di prodotto aperta**, da non codificare finché non è chiusa.

| Se la riga resta, cambiano | Cosa                                                       |
|----------------------------|------------------------------------------------------------|
| 031 Scoperta · H1          | La home ha una riga in più (e il suo stato vuoto).         |
| BA · Fase 2 schermate      | Il frame della home.                                       |
| BA · Inventario componenti | Scheda con presenze nominate (nuovo uso della scheda DEN). |
| BA · decisioni consolidate | Una decisione nuova, aperta.                               |
| Glossario                  | Voce «Di chi segui».                                       |

**Da verificare prima di chiuderla** (non controllato qui): se esiste già un «seguire» in 030 Persone e inviti, e se serve un controllo su chi può vedere che sei sul palco (027 Account e controlli, 037 Autorizzazioni). Se la riga cade, si tolgono la riga e la sua frase vuota; il resto non cambia.

### 13. Documenti di design

| Cambiano (se la direzione è applicata) | Cosa                                                                             |
|----------------------------------------|----------------------------------------------------------------------------------|
| 031 Scoperta · H1                      | Home: filtri, «In primo piano», righe orizzontali, barra in basso, logo.         |
| BA · Fase 2 schermate                  | Stanza da ascoltatore e palco: titolo, informazioni con icona, lavaggio del DEN. |
| 039 Code e attesa · N1 e N3            | Avviso espanso: aspetto (giallo, titoli); i testi restano.                       |
| Barra della stanza                     | Colore della chiara (BaPillola) e barra in basso nuova nell’Inventario.          |
| BA · Token (T2, T3, T5)                | Proposta della sezione 11, non applicata.                                        |

**Restano com’erano:** 001, 002, 004, 013, 014, 015, 027, 030, 036, 037, 040–044, 047, 048, 049, i testi dei pulsanti e `tokens.dart`.

### 14. Accessibilità

- Stato dato da parola e segno, mai dal solo colore: «in corso» con punto, spunta sul filtro, pillola sulla voce attiva, microfono barrato sulla presenza, «Aperto» / «Vicino» / «sul palco» accanto alle icone delle schede.
- Testo ≥ 4,5:1, icone e indicatori ≥ 3:1 (valori nella sezione 3).
- Bersagli di almeno 48 dp; barra con `nav` «Principale» e `aria-current` sulla voce attiva.
- Testo ingrandito fino al 200% senza tagli; «riduci animazioni» spegne il movimento.
- Barra di sole icone: scelta di Luca. Chi non conosce le icone deve provarle; mitigazione già presente: nome al passaggio e per screen reader.

### 15. Da confermare da Luca

- Titolo «DEN» tolto dalla home.
- Etichetta «Torna in stanza» della barra della stanza.
- Durate e curve del movimento: da provare su dispositivo.
- «Di chi segui» (decisione di prodotto, sezione 12).
- Fuori dalla decisione di Luca: serve il file originale del logo; la licenza di Bricolage Grotesque da verificare.
