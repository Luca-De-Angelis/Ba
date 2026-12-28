# Report 051c · correzioni (schede DEN della home)

Branch `task/051c-allinea-sipario`; `tokens.dart` invariato (sha256 `371b17c5…84e3`); nessun componente nuovo, nessun colore nuovo.

- **1 · Stessa altezza.** Le righe di lato (Temi, Vicino a te, Di chi segui) sono una `Row` in `IntrinsicHeight` (liste costruite subito, non `builder`); `BaSchedaDen` riempie l'altezza che riceve. Nessuna altezza fissa: a testo 2,0 la più alta cresce e le altre la seguono. Test: scheda con otto presenze e «Perché» + scheda breve, a 1,0 e a 2,0, stessa altezza e nessun overflow; e tutte le righe di lato della home vera. «Aperti ora» (colonna, o due colonne a 744) non è una riga di lato: non cambia.
- **2 · Lucchetto senza parola.** `BaInfoScheda` ha `nome` (accessibile) e `parola` facoltativa; «Aperto» e «Su invito» non si vedono, restano i nomi «Aperto: entra chiunque» e «Su invito». **Misura onesta:** a 20 dp aperto e chiuso differiscono solo per la gamba destra dell'arco, 6 pixel su ~93 accesi (test sulla forma, stesso colore): si riconoscono, ma poco. In A158: Design valuti due lucchetti più diversi.
- **3 · Persone.** Icona e numero, senza «sul palco»; nome accessibile «N sul palco». Tengono la parola «Vicino»/«Zona abituale» e «sul palco adesso» di «Di chi segui» (non erano nel punto).
- **4 · Tema: fermo.** Nel codice e nei documenti **non esiste nessuna icona di tema**: «Perché: tema …» resta. A159 elenca le 8 icone da avere (brief 053) e l'aggancio 053c.
- **Decisioni:** **D-067** (metadati senza parola, righe di lato alla stessa altezza); il compatto a 2,0 è ora **D-068** (corretto in A157 e in `docs/reports/051c.md`).
- **Test:** `analyze` pulito; **1261 + 1 saltato** (1257 + 4 nuovi, nessun nuovo `_test.dart`); 0 «would not hit test»; 3 corse su questa macchina 39, 44, 44 s. `expect`: `galleria_test` 292→304, `prototipo_d` 144→148, `moduli/barra_azioni` 112→122; gli altri non scendono.
- **Commit:** i punti 1, 2 e 3 sono in **un solo commit** (toccano gli stessi file: `BaInfoScheda`, `pagina_elenco`, galleria, test); li ho tenuti insieme invece di forzare una divisione fittizia.
- **Impatto sull'handoff:** `DECISIONS.md` (D-067), `aperte.md` (A157 corretta, A158, A159), `componenti.md`, `prototipo.md`; Design: 031 H1, Inventario, glossario (A158).
